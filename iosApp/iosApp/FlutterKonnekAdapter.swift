//
//  FlutterKonnekAdapter.swift
//  iosApp
//
//  Created by Fauzan Akmal Mahdi on 24/04/26.
//  Copyright © 2026 orgName. All rights reserved.
//

import Flutter
import FlutterPluginRegistrant
import KonnekNativeIos

final class KonnekFlutterAdapter: FlutterEngineFactory {
    private let engineName: String
    private let channelName: String
    
    private var flutterEngine: FlutterEngine?
    
    init(engineName: String = "sag_main_engine", channelName: String = "konnek_native") {
        self.engineName = engineName
        self.channelName = channelName
    }
    
    func createEngineProvider() -> FlutterEngineProvider {
        // Initialize Flutter engine
        let engine = FlutterEngine(name: engineName)
        engine.run()
        GeneratedPluginRegistrant.register(with: engine)
        self.flutterEngine = engine
        
        return FlutterEngineProviderImpl(
            engine: engine,
            channelName: channelName
        )
    }
}

private final class FlutterEngineProviderImpl: FlutterEngineProvider {
    private let engine: FlutterEngine
    private let channelName: String
    private var methodChannel: FlutterMethodChannel?
    private var cachedViewController: FlutterViewController?
    
    var methodChannelProvider: MethodChannelProvider {
        return self
    }
    
    init(engine: FlutterEngine, channelName: String) {
        self.engine = engine
        self.channelName = channelName
        setupMethodChannel()
    }
    
    private func setupMethodChannel() {
        let messenger = engine.binaryMessenger
        methodChannel = FlutterMethodChannel(
            name: channelName,
            binaryMessenger: messenger
        )
    }
    
    func createViewController() -> UIViewController {
        if cachedViewController == nil {
            cachedViewController = FlutterViewController(
                engine: engine,
                nibName: nil,
                bundle: nil
            )
        }
        return cachedViewController!
    }
}

extension FlutterEngineProviderImpl: MethodChannelProvider {
    func invokeMethod(_ method: String, arguments: Any?) {
        methodChannel?.invokeMethod(method, arguments: arguments)
    }
    
    func setMethodCallHandler(_ handler: @escaping (String, Any?, @escaping (Any?) -> Void) -> Void) {
        methodChannel?.setMethodCallHandler { call, result in
            handler(call.method, call.arguments, result)
        }
    }
}
