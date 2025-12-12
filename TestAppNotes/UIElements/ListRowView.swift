//
//  ListRowView.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import Foundation
import SwiftUI

struct ListRowView: View {
    
    var rowItem: NoteEntity
    
    var body: some View {
        VStack(alignment: .leading) {
            
            HStack {
                Text(rowItem.title ?? "N/A")
                    .font(.headline)
                
                Spacer()
                
                if let date = rowItem.date?.dateToStirng() {
                    Text(date)
                }
                Text(rowItem.temp.kelvinToCelsiusRounded + "°C")
                
                if let imageData = rowItem.iconImageData {
                    Image(uiImage: UIImage(data: imageData)!)
                        .resizable()
                        .frame(width: 50, height: 50)
                } else {
                    Image(systemName: "photo.badge.exclamationmark")
                        .resizable()
                        .frame(width: 20, height: 20)
                }
            }
            .font(.footnote)
            .foregroundStyle(.gray)
            
            if let text = rowItem.text {
                Text(text)
                    .font(.subheadline)
                    .lineLimit(3)
            }
        }
        .multilineTextAlignment(.leading)
    }
}

extension Date {
    func dateToStirng() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yy"
        return dateFormatter.string(from: self)
    }
}



extension Double {
    var kelvinToCelsiusRounded: String {
        let celsius = self - 273.15
        return String(format: "%.1f", celsius)
    }
}

