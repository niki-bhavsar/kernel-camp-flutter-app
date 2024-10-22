import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
      override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
      ) -> Bool {
         
        let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
        let contactChannel = FlutterMethodChannel(name: "com.kernelequity/contact",
                                                  binaryMessenger: controller.binaryMessenger)
          contactChannel.setMethodCallHandler({
          [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
              if (call.method == "save") {
                  let args = call.arguments as? Dictionary<String, Any>
                  self?.saveContact(params: args, result: result)
              } else {
                  result(FlutterMethodNotImplemented)
              }
        })

        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
      }
    
    private func saveContact(params: Dictionary<String, Any>?, result: @escaping FlutterResult) {
        let manager = ContactManager()
        manager.completionHandler = {(success: Bool, message: String) in
            if success {
                result(true)
            } else {
                result(FlutterError(code: "CONTACT_SAVE_ERROR", message: message, details: nil))
            }
        }
        manager.save(params: params)
    }
    
}
