//
//  PrefsManager.swift
//  MyMvi
//
//  Created by Kashyap on 12/01/26.
//

import Foundation


class PrefsManager{

	static let shared : PrefsManager = PrefsManager()

	static var PREF_USER_DETAILS = "userDetails"

	var userDetails : UserBean?{
		get{
			guard let user =  UserDefaults.standard
				.data(forKey: PrefsManager.PREF_USER_DETAILS) else{
				return nil
			}
			return try? JSONDecoder().decode(UserBean.self, from: user)
		}
		set{
			if let newValue {
				let encoded = try? JSONEncoder().encode(newValue)
				UserDefaults.standard.set(encoded, forKey: PrefsManager.PREF_USER_DETAILS)
			}
		}
	}
}
