//
//  SampleDto.swift
//  MyMvi
//
//  Created by Kashyap on 12/01/26.
//

import Foundation


class SampleDto : Decodable{
	let id  : Int = 0

	func bean() -> SampleBean{
		return SampleBean(
			id: id
		)
	}
}
