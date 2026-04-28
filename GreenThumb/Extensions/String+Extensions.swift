//
//  String+Extensions.swift
//  GreenThumb
//
//  Created by DaiDaiHai on 27/4/26.
//

import Foundation

extension String {
    
    var isEmptyOrWhiteSpace: Bool {
        self.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
}
