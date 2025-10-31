//
//  ContentView.swift
//  HeroWidget
//
//  Created by Barış Ekin Aslan on 2.10.2025.
//

import SwiftUI
import WidgetKit

let superheroArray = [ironman,spiderman,captainamerica]

struct ContentView: View {
    
    @AppStorage("hero", store: UserDefaults(suiteName: "group.com.barisekinaslan.HeroWidget"))
    var heroData : Data = Data()
    
    var body: some View {
        VStack {
            ForEach(superheroArray) { hero in
                HeroView(hero: hero).onTapGesture {
                    saveToDefaults(hero: hero)
                }
            }
        }
    }
    
    func saveToDefaults(hero: Superhero) {
        if let heroData = try? JSONEncoder().encode(hero) {
            self.heroData = heroData
            print(hero.name)
            WidgetCenter.shared.reloadTimelines(ofKind: "WidgetHero")
        }
    }
}

#Preview {
    ContentView()
}
