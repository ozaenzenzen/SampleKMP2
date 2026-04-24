import SwiftUI
import KonnekNativeIos

@main
struct iOSApp: App {
    private let clientId = "b699182d-5ff0-4161-b649-239234ff9cb9" //companystg (stg)
    private let flavor = "staging"
    
    @State private var flutterAdapter: KonnekFlutterAdapter?
    @State private var isKonnekInitialized = false
    
    var body: some Scene {
        WindowGroup {
            ContentView().onAppear() {
                flutterAdapter = KonnekFlutterAdapter()
                
                KonnekNative.shared.initialize(
                    clientId: clientId,
                    clientSecret: "1dc8e065-2915-4b4e-8df2-45040e8314bd",
                    flutterEngineFactory: flutterAdapter!,
                    flavor: flavor,
                )
                
                KonnekNative.shared.showFloatingButton()
            }
        }
    }
}
