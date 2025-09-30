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
	let accountId: String
	@EnvironmentObject var feedViewModel: FeedViewModel
	
    var body: some View {
		ScrollView {
			if let account {
				Text(account.displayName)
				Text("There should be a profile view here!")
			}
		}
    }
}

#Preview {
	ProfileView(accountId: "test")
}
