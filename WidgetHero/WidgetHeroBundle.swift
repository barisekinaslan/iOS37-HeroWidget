//
//  WidgetHeroBundle.swift
//  WidgetHero
//
//  Created by Barış Ekin Aslan on 2.10.2025.
//

import WidgetKit
import SwiftUI

@main
struct WidgetHeroBundle: WidgetBundle {
    var body: some Widget {
        WidgetHero()
        WidgetHeroControl()
        WidgetHeroLiveActivity()
    }
}
