//
//  ProfileView.swift
//  Timeline
//
//  Created by Shakhnoza Mirabzalova on 9/24/25.
//

import SwiftUI
import Reblog
import MastodonAPI
import CompositeSocialService


// MARK: Shani - Need to write down the explanation what this view does
struct ProfileView: View {
	
	@State private var account: Account?
	@State private var errorText: String?
	
	let accountId: String
	let client: Client
	
    var body: some View {
		ScrollView {
			if let account {
				VStack {
					Text(account.displayName.isEmpty ? account.username : account.displayName)
				
				}
				Text("There should be a profile view here!")
			} else if let errorText {
				Text(errorText)
			}
		}
		.task {
			await loadAccount()
		}
    }
	
	@MainActor
	private func loadAccount() async {
		do {
			let acc = try await client.account(id: accountId)
			self.account = acc
		} catch {
			self.errorText = "Failed to load account: \(error.localizedDescription)"
		}
	}
}


extension Client {
	static var preview: Client {
		Client(host: "preview.local") { request in
			// Create a fake Account JSON
			let json = """
			{
			  "id": "12345",
			  "username": "previewuser",
			  "acct": "previewuser",
			  "display_name": "Preview User",
			  "note": "This is just a preview account."
			}
			""".data(using: .utf8)!

			// Always return this data with a dummy HTTP response
			let response = HTTPURLResponse(
				url: request.url!,
				statusCode: 200,
				httpVersion: nil,
				headerFields: nil
			)!
			return (json, response)
		}
	}
}

#Preview {
	ProfileView(accountId: "test", client: .preview)
}
