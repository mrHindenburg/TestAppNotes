//
//  NoteModel.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import Foundation
import SwiftUI

struct WeatherResponse: Codable {
    let main: MainWeather
    let weather: [Weather]
}

struct MainWeather: Codable {
    let temp: Double
}

struct Weather: Codable {
    let main: String
    let icon: String
}


extension View {
    func alertModifier(alertManager: AlertManager) -> some View {
        self.alert(alertManager.alertTitle, isPresented: Binding(
            get: { alertManager.isPresented },
            set: { alertManager.isPresented = $0 }
        )) {
            Button("OK") {
                alertManager.isPresented = false
            }
        } message: {
            Text(alertManager.alertMessage)
        }
    }
}
