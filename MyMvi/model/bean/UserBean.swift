//
//  UserBean.swift
//  MyMvi
//
//  Created by Kashyap on 12/01/26.
//

import Foundation

class UserBean : Encodable, Decodable{
	var userId : Int?
	var isNotificationEnabled :Bool

	init(userId: Int?, isNotificationEnabled: Bool) {
		self.userId = userId
		self.isNotificationEnabled = isNotificationEnabled
	}
}
