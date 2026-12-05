import Flutter
import LocalAuthentication
import Security
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    if let controller = window?.rootViewController as? FlutterViewController {
      // Verrou du wallet (Face ID / Touch ID / code) + stockage chiffré (Keychain)
      let channel = FlutterMethodChannel(name: "wac/secure", binaryMessenger: controller.binaryMessenger)
      channel.setMethodCallHandler { call, result in
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "canAuth":
          var err: NSError?
          result(LAContext().canEvaluatePolicy(.deviceOwnerAuthentication, error: &err))
        case "auth":
          let ctx = LAContext()
          let reason = (args["subtitle"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? (args["title"] as? String ?? "Wydad Pay")
          ctx.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason) { ok, _ in
            DispatchQueue.main.async { result(ok) }
          }
        case "write":
          result(AppDelegate.kcWrite(args["key"] as? String ?? "", args["value"] as? String ?? ""))
        case "read":
          result(AppDelegate.kcRead(args["key"] as? String ?? ""))
        case "delete":
          AppDelegate.kcDelete(args["key"] as? String ?? "")
          result(true)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private static func query(_ key: String) -> [String: Any] {
    return [kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: "wac_secure_store",
            kSecAttrAccount as String: key]
  }

  static func kcWrite(_ key: String, _ value: String) -> Bool {
    kcDelete(key)
    var q = query(key)
    q[kSecValueData as String] = value.data(using: .utf8)
    q[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
    return SecItemAdd(q as CFDictionary, nil) == errSecSuccess
  }

  static func kcRead(_ key: String) -> String? {
    var q = query(key)
    q[kSecReturnData as String] = true
    q[kSecMatchLimit as String] = kSecMatchLimitOne
    var out: AnyObject?
    guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess, let d = out as? Data else { return nil }
    return String(data: d, encoding: .utf8)
  }

  static func kcDelete(_ key: String) {
    SecItemDelete(query(key) as CFDictionary)
  }
}
