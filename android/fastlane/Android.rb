
@configuration = nil
def read_android_params(options)
    @configuration = YAML.load_file('props.yaml')
    if(@configuration == nil)
        UI.user_error!("File ./props.yaml not found")
    end

    config = ENV['CONFIG'] # or use options[:config]
    if config == nil
        config = options[:config]
    end

    if config != nil
        read_config_properties(config)
    else
        UI.user_error!("Missing config param")
    end

end

def read_config_properties(flavor)
    puts "Reading config properties for env: #{ flavor }"
    @configuration = @configuration["configurations"]["#{ flavor }"]
    if(@configuration == nil)
        UI.user_error!("Environment not found for value: #{ flavor }")
    end
end

private_lane :build_apk do
    task = @configuration['task_build_apk'];
    sh("flutter #{task}")
    ENV["APP_BUILD_FILE_PATH"] = @configuration['apk_path']
    puts ENV["APP_BUILD_FILE_PATH"]
end

private_lane :build_app_bundle do
    task = @configuration['task_build_aab'];
    sh("flutter #{task}")
    ENV["APP_BUILD_FILE_PATH"] = @configuration['aab_path']
end

# https://firebase.google.com/docs/app-distribution/android/distribute-fastlane
def firebase_app_deploy()
    release_note = sh('git log -1 --format=%B')
    puts release_note
    firebase_app_id = @configuration['firebase_app_id']
    firebase_app_distribution(
        app: firebase_app_id,
        android_artifact_type: "APK",
        groups: "kernelequity",
        release_notes: release_note,
        android_artifact_path: ENV["APP_BUILD_FILE_PATH"],
        service_credentials_file: "./firebase_service_account.json",
    )
end

# https://docs.fastlane.tools/actions/upload_to_play_store/
def playstore_app_deploy()
    upload_to_play_store(
         package_name: @configuration['package_name'],
         track: 'alpha', # production, beta, alpha, internal
         release_status: 'draft', # completed, draft, halted, inProgress
         aab: ENV["APP_BUILD_FILE_PATH"],
         json_key: "./google_play_service_account.json",
         validate_only: 'false'
    )
end