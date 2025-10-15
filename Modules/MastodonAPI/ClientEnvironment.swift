//
//  ClientEnvironment.swift
//  MastodonAPI
//
//  Created by Shakhnoza Mirabzalova on 10/15/25.
//

import SwiftUI

struct ClientEnvironment: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}


private struct ClientKey: EnvironmentKey {
	static let defaultValue: Client = Client(host: "preview.local") { req in
		// harmless default for previews
		let resp = HTTPURLResponse(url: req.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
		return (Data(), resp)
	}
}

public extension EnvironmentValues {
	var client: Client {
		get { self[ClientKey.self] }
		set { self[ClientKey.self] = newValue }
	}
}

#Preview {
    ClientEnvironment()
}
