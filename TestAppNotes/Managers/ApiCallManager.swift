//
//  GetWeatherData.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import Foundation
import _LocationEssentials


struct ApiCallManager {
    
    private init() {}
    
    private static let apiKey: String = "ba5d4fc1eba784b717ec518b09896eb3"
    private static let session = URLSession.shared
    
   static func fetchWeather(lat: CLLocationDegrees, lon: CLLocationDegrees) async throws -> WeatherResponse {
        guard let url = URL(string: "https://api.openweathermap.org/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(apiKey)") else {
            throw URLError(.badURL)
        }
       print(url)
        
        let (data, _) = try await session.data(from: url)
        let decoder = JSONDecoder()
        return try decoder.decode(WeatherResponse.self, from: data)
    }
    
    static func fetchWeatherIcon(icon: String) async throws -> Data {
        guard let url = URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png") else {
            throw URLError(.badURL)
        }
        
        return try await session.data(from: url).0
    }
    
}
