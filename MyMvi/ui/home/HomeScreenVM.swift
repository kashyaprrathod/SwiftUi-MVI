//
//  HomeScreenVM.swift
//  MyMvi
//
//  Created by Kashyap on 15/01/26.
//

import Foundation
import SwiftUI

@MainActor
class HomeScreenVM{

	let homeUseCase = HomeUseCases.shared

	init() {
	}

	@StateObject var state = HomeScreenState()

	func handleIntent(intent : HomeScreenIntent){
		switch intent {
		case .FetchData(let count): do {
			homeUseCase.fetchDatat().sink(receiveValue: { data in
			})
		}
		case .SearchMore(let tag): do {

		}
		}

		//		switch intent{
		//		case .FetchData(_):
		//			print()
		//		case .SearchMore(_):
		//			print()
		//		}
	}
}
