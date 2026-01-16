//
//  ApiService.swift
//  My MVVM
//
//  Created by Kashyap on 06/01/26.
//

import Foundation
import Alamofire
import Combine

class ApiService {

	func mapResponse<DTO, BEAN>(
		response: CurrentValueSubject<Resource<ApiResponse<DTO?>>, Never>,
		mapObj: @escaping (DTO?) -> BEAN?
	) -> CurrentValueSubject<Resource<ApiResponse<BEAN?>>, Never> {

		let sender = CurrentValueSubject<Resource<ApiResponse<BEAN?>>, Never>(.loading)

		response
			.sink { result in
				switch result {

				case .Success(let apiResponse):
					let mappedData = mapObj(apiResponse.data ?? nil) // Extract it first
					sender.send(.Success(data: ApiResponse(data: mappedData)))

				case .Error(let data, let message):
					sender.send(.Error(data: ApiResponse(), message: message))

				case .Warning(let data, let message):
					sender.send(.Warning(data: ApiResponse(), message: message))

				case .loading:
					sender.send(.loading)
				}
			}

		return sender
	}

	private func request<T : Decodable>(url  :String,method : HTTPMethod,params : [String: Any]) -> CurrentValueSubject<Resource<ApiResponse<T?>>, Never> {

		let subject = CurrentValueSubject<Resource<ApiResponse<T?>>, Never>(Resource.loading)

		let headers : HTTPHeaders = [
			"Content-Type": "application/x-www-form-urlencoded",
			"Accept-Language":"en",
			"App-Version": "1.0.0",
			"Device-Type": "iOS",
			"timezone" : "Asia/Kolkata"
		]

		let apiPublisher = AF.request(
			url,
			method: method,
			parameters: params,
			headers: headers
		)
			.responseString(completionHandler: { response in
				debugPrint("debug :: \(response.value ?? "Empty string")")
			})
			.responseDecodable(of: ApiResponse<T?>.self) { response in
				if let value = response.value {
					subject.send(Resource.Success(data: value))
				} else {
					subject
						.send(
							Resource
								.Error(
									data: ApiResponse(),
									message: response.error?.localizedDescription ?? "Failed to call an API"
								)
						)
				}
			}

		return subject
	}


	func getRequest<T : Decodable>(url : ApiEndPoints, params : [String: Any] = [:]) -> CurrentValueSubject<Resource<ApiResponse<T?>>, Never> {
		return request(url: url.getUrl(), method: .get, params: params)
	}

	func postRequest<T : Decodable>(url : String, params : [String: Any] = [:]) -> CurrentValueSubject<Resource<ApiResponse<T?>>, Never> {
		return request(url: url, method: .post, params: params)
	}

	func deleteRequest<T : Decodable>(url : String, params : [String: Any] = [:]) -> CurrentValueSubject<Resource<ApiResponse<T?>>, Never> {
		return request(url: url, method: .delete, params: params)
	}

	func putRequest<T : Decodable>(url : String, params : [String: Any] = [:]) -> CurrentValueSubject<Resource<ApiResponse<T?>>, Never> {
		return request(url: url, method: .put, params: params)
	}

	func patchRequest<T : Decodable>(url : String, params : [String: Any] = [:]) -> CurrentValueSubject<Resource<ApiResponse<T?>>, Never> {
		return request(url: url, method: .patch, params: params)
	}
}
