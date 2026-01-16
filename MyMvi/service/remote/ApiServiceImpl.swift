//
//  ApiServiceImpl.swift
//  My MVVM
//
//  Created by Kashyap on 06/01/26.
//

import Foundation
import Combine

class ApiServiceImpl : ApiService, ApiProtocol  {

	static var shared : ApiProtocol = ApiServiceImpl()

	func fetchData() -> CurrentValueSubject<Resource<ApiResponse<SampleBean?>>, Never> {
		let responseInput: CurrentValueSubject<Resource<ApiResponse<SampleDto?>>, Never> = getRequest(url: .home,	params: [:])
		return mapResponse(
			response: responseInput,
			mapObj: { data in
				return data?.bean()
			}
		)
	}
}
