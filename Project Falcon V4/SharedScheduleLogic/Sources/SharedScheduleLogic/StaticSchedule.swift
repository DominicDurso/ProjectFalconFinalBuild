//
//  StaticSchedule.swift
//  Project Falcon V4
//
//  Created by Dominic Durso on 5/2/25.
//



import Foundation

struct StaticSchedule {
    static let calendar = Calendar.current

    // Format: [YYYY, MM, DD]
    static let noSchoolDays: Set<Date> = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return Set([
            "2024-09-02", "2024-10-03", "2024-10-04", "2024-11-08",
            "2024-11-25", "2024-11-26", "2024-11-27", "2024-11-28", "2024-11-29",
            "2024-12-23", "2024-12-24", "2024-12-25", "2024-12-26", "2024-12-27",
            "2024-12-30", "2024-12-31", "2025-01-01", "2025-01-02", "2025-01-03",
            "2025-01-06", "2025-01-20", "2025-02-10", "2025-02-17", "2025-02-18",
            "2025-02-19", "2025-02-20", "2025-02-21", "2025-03-07", "2025-03-24",
            "2025-03-25", "2025-03-26", "2025-03-27", "2025-03-28", "2025-04-18",
            "2025-04-21", "2025-05-26", "2025-06-05", "2025-06-06", "2025-06-19",
            "2025-07-04"
        ].compactMap { formatter.date(from: $0) })
    }()

    static let cycleDayMap: [String: Int] = [
        "2024-08-14": 1, "2024-08-15": 2, "2024-08-16": 3,
        "2024-08-19": 4, "2024-08-20": 5, "2024-08-21": 6,
        "2024-08-22": 7, "2024-08-23": 1, "2024-08-26": 2,
        "2024-08-27": 3, "2024-08-28": 4, "2024-08-29": 5,
        "2024-08-30": 6, "2024-09-03": 7, "2024-09-04": 1,
        "2024-09-05": 2, "2024-09-06": 3, "2024-09-09": 4,
        "2024-09-10": 5, "2024-09-11": 6, "2024-09-12": 7,
        "2024-09-13": 1, "2024-09-16": 2, "2024-09-17": 3,
        "2024-09-18": 4, "2024-09-19": 5, "2024-09-20": 6,
        "2024-09-23": 7, "2024-09-24": 1, "2024-09-25": 2,
        "2024-09-26": 3, "2024-09-27": 4, "2024-09-30": 5,
        "2024-10-01": 6, "2024-10-02": 7, "2024-10-07": 1,
        "2024-10-08": 2, "2024-10-09": 3, "2024-10-10": 4,
        "2024-10-11": 5, "2024-10-15": 6, "2024-10-16": 7,
        "2024-10-17": 1, "2024-10-18": 2, "2024-10-21": 3,
        "2024-10-22": 4, "2024-10-23": 5, "2024-10-24": 6,
        "2024-10-25": 7, "2024-10-28": 1, "2024-10-29": 2,
        "2024-10-30": 3, "2024-10-31": 4, "2024-11-01": 5,
        "2024-11-04": 6, "2024-11-05": 7, "2024-11-06": 1,
        "2024-11-07": 2, "2024-11-12": 3, "2024-11-13": 4,
        "2024-11-14": 5, "2024-11-15": 6, "2024-11-18": 7,
        "2024-11-19": 1, "2024-11-20": 2, "2024-11-21": 3,
        "2024-11-22": 4, "2024-12-02": 5, "2024-12-03": 6,
        "2024-12-04": 7, "2024-12-05": 1, "2024-12-06": 2,
        "2024-12-09": 3, "2024-12-10": 4, "2024-12-11": 5,
        "2024-12-12": 6, "2024-12-13": 7, "2024-12-16": 1,
        "2024-12-17": 2, "2024-12-18": 3, "2024-12-19": 4,
        "2024-12-20": 5, "2025-01-07": 6, "2025-01-08": 7,
        "2025-01-09": 1, "2025-01-10": 2, "2025-01-13": 3,
        "2025-01-14": 4, "2025-01-15": 5, "2025-01-16": 6,
        "2025-01-17": 7, "2025-01-21": 1, "2025-01-22": 2,
        "2025-01-23": 3, "2025-01-24": 4, "2025-01-27": 5,
        "2025-01-28": 6, "2025-01-29": 7, "2025-01-30": 1,
        "2025-01-31": 2, "2025-02-03": 3, "2025-02-04": 4,
        "2025-02-05": 5, "2025-02-06": 6, "2025-02-07": 7,
        "2025-02-11": 1, "2025-02-12": 2, "2025-02-13": 3,
        "2025-02-14": 4, "2025-02-24": 5, "2025-02-25": 6,
        "2025-02-26": 7, "2025-02-27": 1, "2025-02-28": 2,
        "2025-03-03": 3, "2025-03-04": 4, "2025-03-05": 5,
        "2025-03-06": 6, "2025-03-10": 7, "2025-03-11": 1,
        "2025-03-12": 2, "2025-03-13": 3, "2025-03-14": 4,
        "2025-03-17": 5, "2025-03-18": 6, "2025-03-19": 7,
        "2025-03-20": 1, "2025-03-21": 2, "2025-03-31": 3,
        "2025-04-01": 4, "2025-04-02": 5, "2025-04-03": 6,
        "2025-04-04": 7, "2025-04-07": 1, "2025-04-08": 2,
        "2025-04-09": 3, "2025-04-10": 4, "2025-04-11": 5,
        "2025-04-14": 6, "2025-04-15": 7, "2025-04-16": 1,
        "2025-04-17": 2, "2025-04-22": 3, "2025-04-23": 4,
        "2025-04-24": 5, "2025-04-25": 6, "2025-04-28": 7,
        "2025-04-29": 1, "2025-04-30": 2, "2025-05-01": 3,
        "2025-05-02": 6, "2025-05-05": 7, "2025-05-06": 1,
        "2025-05-07": 2, "2025-05-08": 3, "2025-05-09": 4,
        "2025-05-12": 5, "2025-05-13": 6, "2025-05-14": 7,
        "2025-05-15": 1, "2025-05-16": 2, "2025-05-19": 3,
        "2025-05-20": 4, "2025-05-21": 5, "2025-05-22": 6,
        "2025-05-23": 7, "2025-05-27": 1, "2025-05-28": 2,
        "2025-05-29": 3, "2025-05-30": 4, "2025-06-02": 5,
        "2025-06-03": 6, "2025-06-04": 7, "2025-06-05": 1
    ]

    static func cycleDay(for date: Date) -> Int? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let key = formatter.string(from: date)
        return cycleDayMap[key]
    }

    static func isNoSchoolDay(_ date: Date) -> Bool {
        return noSchoolDays.contains(where: {
            calendar.isDate($0, inSameDayAs: date)
        })
    }
}

extension StaticSchedule {
    static func scheduleType(for date: Date) -> ScheduleType? {
        // Basic defaulting logic; adjust as needed based on real conditions
        let weekday = calendar.component(.weekday, from: date)
        if weekday == 4 { // Wednesday
            return .lateStart
        } else if weekday == 5 { // Thursday
            return .chapel
        } else {
            return .normal
        }
    }

    static func schedule(for type: ScheduleType) -> [Period]? {
        return staticSchedules[type]
    }
    
    static func advisoryAndFlexInfo(for type: ScheduleType) -> (hasAdvisory: Bool, hasFlex: Bool) {
        switch type {
        case .normal:
            return (true, true)
        case .lateStart:
            return (false, false)
        case .chapel:
            return (false, true)
        case .halfDay:
            return (true, false)
        case .hourLongSpecial:
            return (true, false)
        }
    }
}


enum ScheduleType {
    case normal
    case lateStart
    case chapel
    case halfDay
    case hourLongSpecial
}


extension ScheduleType {
    var name: String {
        switch self {
        case .normal: return "Normal"
        case .lateStart: return "Late Start"
        case .chapel: return "Chapel"
        case .halfDay: return "Half Day"
        case .hourLongSpecial: return "Hour-Long Special"
        }
    }
}

struct Period {
    let name: String
    let startTime: String
    let endTime: String
}

let staticSchedules: [ScheduleType: [Period]] = [
    .normal: [
        Period(name: "1", startTime: "8:15 am", endTime: "9:15 am"),
        Period(name: "2", startTime: "9:25 am", endTime: "10:25 am"),
        Period(name: "3", startTime: "11:10 am", endTime: "12:55 pm"),
        Period(name: "4", startTime: "1:05 pm", endTime: "2:05 pm"),
        Period(name: "5", startTime: "2:15 pm", endTime: "3:15 pm"),
    ],
    .lateStart: [
        Period(name: "1", startTime: "9:00 am", endTime: "10:00 am"),
        Period(name: "2", startTime: "10:05 am", endTime: "11:05 am"),
        Period(name: "3", startTime: "11:10 am", endTime: "12:55 pm"),
        Period(name: "4", startTime: "1:05 pm", endTime: "2:05 pm"),
        Period(name: "5", startTime: "2:15 pm", endTime: "3:15 pm"),
    ],
    .chapel: [
        Period(name: "1", startTime: "8:00 am", endTime: "8:55 am"),
        Period(name: "2", startTime: "9:05 am", endTime: "10:00 am"),
        Period(name: "3", startTime: "11:25 am", endTime: "1:05 pm"),
        Period(name: "4", startTime: "1:15 pm", endTime: "2:10 pm"),
        Period(name: "5", startTime: "2:20 pm", endTime: "3:15 pm"),
    ],
    .halfDay: [
        Period(name: "1", startTime: "8:15 am", endTime: "8:55 am"),
        Period(name: "2", startTime: "9:00 am", endTime: "9:40 am"),
        Period(name: "3", startTime: "9:50 am", endTime: "10:30 am"),
        Period(name: "4", startTime: "10:35 am", endTime: "11:15 am"),
        Period(name: "5", startTime: "11:20 am", endTime: "12:00 pm"),
    ],
    .hourLongSpecial: [
        Period(name: "1", startTime: "8:15 am", endTime: "9:10 am"),
        Period(name: "2", startTime: "9:20 am", endTime: "10:15 am"),
        Period(name: "3", startTime: "1:15 pm", endTime: "2:10 pm"),
        Period(name: "4", startTime: "2:20 pm", endTime: "3:15 pm"),
    ]
]


// MARK: - Lock Screen Widget String
extension StaticSchedule {
    /// Returns a string suitable for Lock Screen widgets, like:
    /// "1: 8:15 am-9:15 am • 2: 9:25 am-10:25 am • ..."
    static func widgetTextForToday() -> String {
        let today = Date()
        guard let cycleDay = cycleDay(for: today),
              let scheduleType = scheduleType(for: today),
              let slots = schedule(for: scheduleType) else {
            return "No schedule today"
        }
        return slots.map { "\($0.name): \($0.startTime)-\($0.endTime)" }
                    .joined(separator: " • ")
    }
}
