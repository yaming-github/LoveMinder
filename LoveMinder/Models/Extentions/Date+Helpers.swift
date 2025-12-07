//
//  Date+Helpers.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import Foundation

extension Date {
    func startOfDay() -> Date {
        Calendar.current.startOfDay(for: self)
    }
}
