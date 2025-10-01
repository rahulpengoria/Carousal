//
//  CarousalApp.swift
//  Carousal
//
//  Created by Rahul Pengoria on 01/10/25.
//

import SwiftUI

@main
struct CarousalApp: App {
    var body: some Scene {
        WindowGroup {
            Rectangle().fill(.blue)
            CarousalView(images: ["barcelona",
                                  "dubai",
                                  "london",
                                  "nyc",
                                  "paris"])
        }
    }
}
