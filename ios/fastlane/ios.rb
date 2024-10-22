require_relative 'notify_google_chat.rb'

@configuration = nil
@params = {}

def read_ios_params(options)
    @configuration = YAML.load_file('props.yaml')
    if(@configuration == nil)
        UI.user_error!("File ./props.yaml not found")
    end

    @params = options.transform_keys(&:to_s)
    config = read_param('config')

    if config != nil
        read_config_properties(config)
    else
        UI.user_error!("Missing config param")
    end

end

def read_param(key)
  value = ENV[key.upcase]
  if value == nil
      value = @params[key]
  end
  return value
end

def read_config_properties(flavor)
    puts "Reading config properties for env: #{ flavor }"
    @configuration = @configuration["configurations"]["#{ flavor }"]
    if(@configuration == nil)
        UI.user_error!("Environment not found for value: #{ flavor }")
    end
end

private_lane :build_adhoc_app do
    build_app(
        scheme: @configuration['export_scheme'],
        export_method: "ad-hoc",
        export_options: {
          provisioningProfiles: {
            @configuration['bundle_identifier'] => @configuration['provisioning_profile_firebase'],
          }
        }
    )
end

#https://docs.fastlane.tools/actions/build_app/
private_lane :build_appstore_app do
    build_app(
        scheme: @configuration['export_scheme'],
        export_method: "app-store",
        export_options: {
          provisioningProfiles: {
            @configuration['bundle_identifier'] => @configuration['provisioning_profile_appstore'],
          }
        }
    )
end

# https://firebase.google.com/docs/app-distribution/android/distribute-fastlane
def firebase_app_deploy()
    release_note = sh('git log -1 --format=%B')
    puts release_note
    firebase_app_id = @configuration['firebase_app_id']
    firebase_app_distribution(
        app: firebase_app_id,
        groups: "kernelequity",
        release_notes: release_note,
        ipa_path: @configuration['ipa_path'],
        service_credentials_file: "./firebase_service_account.json",
    )
end

# https://docs.fastlane.tools/actions/upload_to_app_store/
# https://docs.fastlane.tools/actions/upload_to_testflight/
def appstore_app_deploy()
    release_note = sh('git log -1 --format=%B')
    puts release_note

    api_key = app_store_connect_api_key(
        key_id: read_param("app_store_connect_api_key_id"),
        issuer_id: read_param("app_store_connect_api_issuer_id"),
        key_filepath: "./app_store_connect_api_key.p8",
        duration: 1200, # optional (maximum 1200)
        in_house: false # optional but may be required if using match/sigh
    )

    upload_to_testflight(
      api_key: api_key,
      app_identifier: @configuration['bundle_identifier'],
      ipa: @configuration['ipa_path'],
      changelog: release_note,
      skip_submission: true,
      skip_waiting_for_build_processing: true,
      submit_beta_review: false,
    )
end

def notify_google_chat
    # --- Main execution ---
    google_chat_webhook = read_param("google_chat_webhook")
    title = "Kernel Camp"
    version = sh("cd .. && xcodebuild -target Runner -scheme 'KernelCamp[PRD]' -showBuildSettings | grep -i 'MARKETING_VERSION' | sed 's/[ ]*MARKETING_VERSION = //'")
    version_name = "v#{version.split("\n").last } is released on AppStore"
    image_url = "https://drive.google.com/uc?export=download&id=1SVQ5roGi9VXc5CafTerRi4GK8M97KM8x"
    release_note = "<b>Release Note:</b><br>#{sh('git log -1 --format=%B')}"
    download_link = @configuration['app_store_link']
    notify_release(google_chat_webhook, title, version_name, image_url, release_note, download_link)
end