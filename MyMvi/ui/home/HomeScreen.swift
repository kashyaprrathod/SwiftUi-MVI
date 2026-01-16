//
//  HomeScreen.swift
//  MyMvi
//
//  Created by Kashyap on 15/01/26.
//

import SwiftUI

struct HomeScreen: View {

	let vm : HomeScreenVM = HomeScreenVM()

    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
			.onTapGesture {
				vm.handleIntent(intent: .FetchData(0))
			}
    }
}

#Preview {
    HomeScreen()
}
