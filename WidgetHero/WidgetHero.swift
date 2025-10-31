//
//  WidgetHero.swift
//  WidgetHero
//
//  Created by Barış Ekin Aslan on 2.10.2025.
//

import WidgetKit
import SwiftUI

struct Provider: AppIntentTimelineProvider {
    @AppStorage("hero", store: UserDefaults(suiteName: "group.com.barisekinaslan.HeroWidget"))
    var heroData : Data = Data()
    
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent(), hero: Superhero(image: "ironman", name: "Iron Man", realName: "Tony Stark"))
    }
    
    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        if let hero = try? JSONDecoder().decode(Superhero.self, from: heroData) {
            return SimpleEntry(date: Date(), configuration: configuration, hero: hero)
        } else {
            return SimpleEntry(date: Date(), configuration: configuration, hero: Superhero(image: "ironman", name: "Iron Man", realName: "Tony Stark"))
        }
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        if let hero = try? JSONDecoder().decode(Superhero.self, from: heroData) {
            let entry = SimpleEntry(date: Date(), configuration: configuration, hero: hero)
            return Timeline(entries: [entry], policy: .never)
        } else {
            let entry = SimpleEntry(date: Date(), configuration: configuration, hero: Superhero(image: "ironman", name: "Iron Man", realName: "Tony Stark"))
            return Timeline(entries: [entry], policy: .never)
        }
        
    }
}
    
    struct SimpleEntry: TimelineEntry {
        let date: Date
        let configuration: ConfigurationAppIntent
        let hero: Superhero
    }
    
    struct WidgetHeroEntryView : View {
        var entry: Provider.Entry
        
        var body: some View {
            CircularImageView(image: Image(entry.hero.image))
        }
    }
    
    struct WidgetHero: Widget {
        let kind: String = "WidgetHero"
        
        var body: some WidgetConfiguration {
            AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
                WidgetHeroEntryView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            }
            .configurationDisplayName("Widget Hero")
            .description("Hero Widget!!!")
        }
    }
