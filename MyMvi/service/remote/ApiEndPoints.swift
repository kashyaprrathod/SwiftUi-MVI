//
//  ApiEndPoints.swift
//  My MVVM
//
//  Created by Kashyap on 06/01/26.
//

import Foundation

struct ApiEndPoints{

	private let url : String

	static let home = ApiEndPoints(url: "https://abc.com")

	func getUrl() -> String{
		return url
	}
}
