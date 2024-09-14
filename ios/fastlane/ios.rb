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
    export_option = @configuration['export_options_firebase'];
    sh("flutter build ipa --release --export-options-plist=#{export_option}")
end

#https://docs.fastlane.tools/actions/build_app/
private_lane :build_appstore_app do
    export_option = @configuration['export_options_appstore'];
    sh("flutter build ipa --release --export-options-plist=#{export_option}")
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
        service_credentials_file: "./firebase_service_account.json",
    )
end

# https://docs.fastlane.tools/actions/upload_to_app_store/
def appstore_app_deploy()
    api_key = app_store_connect_api_key(
        key_id: read_param("app_store_connect_api_key_id"),
        issuer_id: read_param("app_store_connect_api_issuer_id"),
        key_filepath: "./app_store_connect_api_key.p8",
        duration: 1200, # optional (maximum 1200)
        in_house: false # optional but may be required if using match/sigh
    )
    upload_to_app_store(
         ipa: "../build/ios/ipa/kernel_camp.ipa",
         app_identifier: @configuration['bundle_identifier'],
         api_key: ENV['APPSTORE_CONNECT_KEY']
    )
end
