//
//  RecipeCategories.swift
//  RecipeBook
//
//  Created by Michael Jones on 24/12/2026.
//

import Foundation

enum Categories: String, Codable, CaseIterable, Identifiable {
    case breakfast, lunch, dinner, snack
    var id: String { rawValue }
    var displayName: String { rawValue.uppercased() }
}
