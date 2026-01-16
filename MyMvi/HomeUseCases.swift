//
//  HomeUseCases.swift
//  MyMvi
//
//  Created by Kashyap on 16/01/26.
//

import Foundation
import Combine


class HomeUseCases{
	static let shared = HomeUseCases()

	private let apiRepo : ApiProtocol = ApiServiceImpl.shared

	func fetchDatat() -> CurrentValueSubject<Resource<ApiResponse<SampleBean?>>, Never>{
		return apiRepo.fetchData()
	}
}
