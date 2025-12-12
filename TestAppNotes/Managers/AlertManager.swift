//
//  AlertManager.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 12.12.2025.
//

import Foundation
import SwiftUI

@Observable
class AlertManager {
    
    var isPresented: Bool = false
    var alertTitle: String = ""
    var alertMessage: String = ""
    var alertType: AlertType = .success
    
    enum AlertType {
        case success
        case error
        case warning
        case info
        
        var icon: String {
            switch self {
            case .success: return "checkmark.circle.fill"
            case .error: return "xmark.circle.fill"
            case .warning: return "exclamationmark.triangle.fill"
            case .info: return "info.circle.fill"
            }
        }
        
        var color: Color {
            switch self {
            case .success: return .green
            case .error: return .red
            case .warning: return .orange
            case .info: return .blue
            }
        }
    }
    
    func showSuccess(title: String = "Success", message: String) {
        show(title: title, message: message, type: .success)
    }
    
    func showError(title: String = "Error", message: String) {
        show(title: title, message: message, type: .error)
    }
    
    func showWarning(title: String = "Warning", message: String) {
        show(title: title, message: message, type: .warning)
    }
    
    func showInfo(title: String = "Info", message: String) {
        show(title: title, message: message, type: .info)
    }
    
    private func show(title: String, message: String, type: AlertType) {
        alertTitle = title
        alertMessage = message
        alertType = type
        isPresented = true
    }
}
