import SwiftUI

import Settings
import Timeline
import MastodonAPI

struct MainAppView: View {
	let appState: AppState
	@State private var settingsVisible = false
	
	private var client: Client {
		 Client(host: "mastodon.social") { req in
			 var r = req
			 if let token = try? await appState.secretStore.read("access_token") {
				 r.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
			 }
			 r.setValue("application/json", forHTTPHeaderField: "Accept")
			 return try await URLSession.shared.data(for: r)
		 }
	 }
	
#if os(macOS)
	var body: some View {
		VStack {
			FeedView(
				secretStore: appState.secretStore,
				timelineStore: appState.timelineStore
			)
		}
		.padding()
	}
#else
	var body: some View {
		NavigationStack {
			VStack {
				FeedView(
					secretStore: appState.secretStore,
					timelineStore: appState.timelineStore, client: client
				)
			}
			.toolbar {
				Button {
					settingsVisible = true
				} label: {
					Image(systemName: "gear")
				}
				
			}
			.environment(appState.accountStore)
		}
		.sheet(isPresented: $settingsVisible) {
			SettingsView()
				.environment(appState.accountStore)
		}
		
	}
#endif
}
