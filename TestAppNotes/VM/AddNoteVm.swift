//
//  AddNoteVm.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import Foundation
import _LocationEssentials
import CoreData

@Observable
class AddNoteVm {
    
    var noteText: String = ""
    var noteTitle: String = ""
    var locationManager: LocationManager
    
    init(locationManager: LocationManager = LocationManager()) {
        self.locationManager = locationManager
    }
    
    func saveNote(dataController: DataController, alertManager: AlertManager) async -> Bool {
        guard !noteTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            alertManager.showError(message: "Please enter a title for your note")
            return false
        }
       
        locationManager.checkLocationAuthorization()

        let weather = await callForWeather(alertManager: alertManager)
        
        var temp: Double? = nil
        var iconData: Data? = nil

        if let weather,
           let icon = weather.weather.first?.icon {
            temp = weather.main.temp
            iconData = await getWeatherIconData(for: icon)
        }

        let newNote = NoteEntity(context: dataController.container.viewContext)
        newNote.id = UUID()
        newNote.title = noteTitle
        newNote.text = noteText
        newNote.date = Date()
        

        if let temp = temp {
            newNote.temp = temp
        }
        newNote.iconImageData = iconData

        await MainActor.run {
            dataController.save()
            alertManager.showSuccess(message: "Note saved successfully!")
        }
        
        return true
    }

    private func getWeatherIconData(for id: String) async -> Data? {
        do {
            return try await ApiCallManager.fetchWeatherIcon(icon: id)
        } catch {
            print("could not get icon \(error)")
            return nil
        }
    }
    
   private func callForWeather(alertManager: AlertManager) async -> WeatherResponse? {
        var location: CLLocationCoordinate2D? = nil
        if locationManager.lastKnownLocation != nil {
            location = locationManager.lastKnownLocation
        } else {
            location = CLLocationCoordinate2D(latitude: 50.450001, longitude: 30.523333) // hardcoded Kyiv
        }
        do {
            if let loc = location {
                 return try await ApiCallManager.fetchWeather(lat: loc.latitude, lon: loc.longitude)
            }
            return nil
        } catch {
            print("Cannot get weather \(error)")
            alertManager.showWarning(message: "Couldn't get weather data")
            return nil
        }
    }
    
    func clearFields() {
        noteText = ""
        noteTitle = ""
    }
}
