//
//  ScheduleWidget.swift
//  ScheduleWidget
//
//  Created by Dominic Durso on 5/6/25.
//

import WidgetKit
import SwiftUI
import SharedScheduleLogic

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), scheduleText: "Loading...", dayOfWeek: "")
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let now = Date()
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: now)
        let weekday = calendar.component(.weekday, from: now)
        var effectiveDate = now
        if hour >= 16 || weekday == 1 || weekday == 7 {
            if let next = StaticSchedule.getNextSchoolDate(after: now) {
                effectiveDate = next
            }
        }
        let scheduleString = Self.getScheduleString(for: effectiveDate)
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let nowString = formatter.string(from: now)
        let effectiveString = formatter.string(from: effectiveDate)

        let dayOfWeek: String
        if nowString == effectiveString {
            dayOfWeek = "Today's"
        } else {
            formatter.dateFormat = "EEEE"
            dayOfWeek = formatter.string(from: effectiveDate)
        }
        let entry = SimpleEntry(date: effectiveDate, scheduleText: scheduleString, dayOfWeek: dayOfWeek)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let now = Date()
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: now)
        let weekday = calendar.component(.weekday, from: now)
        var effectiveDate = now
        if hour >= 16 || weekday == 1 || weekday == 7 {
            if let next = StaticSchedule.getNextSchoolDate(after: now) {
                effectiveDate = next
            }
        }
        let scheduleString = Self.getScheduleString(for: effectiveDate)
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let nowString = formatter.string(from: now)
        let effectiveString = formatter.string(from: effectiveDate)

        let dayOfWeek: String
        if nowString == effectiveString {
            dayOfWeek = "Today's"
        } else {
            formatter.dateFormat = "EEEE"
            dayOfWeek = formatter.string(from: effectiveDate)
        }
        let entry = SimpleEntry(date: effectiveDate, scheduleText: scheduleString, dayOfWeek: dayOfWeek)
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: now)!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }

    private static func getScheduleString(for date: Date) -> String {
        guard let cycleDay = StaticSchedule.cycleDay(for: date) else {
            return "No schedule today"
        }
        let cycle = CycleDays.match(day: cycleDay)
        return cycle.getPeriods().joined()
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let scheduleText: String
    let dayOfWeek: String
}

struct ScheduleWidgetEntryView: View {
    var entry: Provider.Entry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .accessoryRectangular:
            VStack(alignment: .leading, spacing: 2) {
                Text("\(entry.dayOfWeek)'s Schedule:")
                    .font(.caption2)
                    .foregroundColor(.white)
                Text(entry.scheduleText)
                    .font(.system(size: 28, weight: .bold))
                    .monospaced()
                    .foregroundColor(.white)
                    .lineLimit(1)
            }
            .padding(.top, 4)
        default:
            Text("Unsupported")
        }
    }
}

struct ScheduleWidget: Widget {
    let kind: String = "ScheduleWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 17.0, *) {
                ScheduleWidgetEntryView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                ScheduleWidgetEntryView(entry: entry)
                    .padding()
                    .background()
            }
        }
        .configurationDisplayName("Schedule Widget")
        .description("Shows today's class schedule.")
        .supportedFamilies([.accessoryRectangular])
    }
}

#Preview(as: .accessoryRectangular) {
    ScheduleWidget()
} timeline: {
    SimpleEntry(date: .now, scheduleText: "A: 8:15–9:15\nB: 9:25–10:25", dayOfWeek: "Monday")
}
