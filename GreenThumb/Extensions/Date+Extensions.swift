//
//  Date+Extensions.swift
//  GreenThumb
//
//  Created by DaiDaiHai on 27/4/26.
//

import Foundation

extension Date {
    
    func daysAgo(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: -days, to: self) ?? self
    }
    
}
