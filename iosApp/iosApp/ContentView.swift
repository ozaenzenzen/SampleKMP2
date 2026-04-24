import SwiftUI
import shared
import KonnekNativeIos

struct ContentView: View {
	let greet = Greeting().greet()

	var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text(greet)
            Button("Tap me") {
                print("Button tapped!")
                KonnekNative.shared.floatingButtonTapped();
            }
        }
        .padding()
	}
}

struct ContentView_Previews: PreviewProvider {
	static var previews: some View {
		ContentView()
	}
}
