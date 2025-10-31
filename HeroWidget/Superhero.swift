//
//  Superhero.swift
//  HeroWidget
//
//  Created by Barış Ekin Aslan on 2.10.2025.
//

import Foundation

struct Superhero : Identifiable, Codable {
    let image : String
    let name : String
    let realName : String
    
    var id : String {image}
}

let ironman = Superhero(image: "ironman", name: "Iron Man", realName: "Tony Stark")
let captainamerica = Superhero(image: "captainamerica", name: "Captain America", realName: "Steve Rogers")
let spiderman = Superhero(image: "spiderman", name: "Spider-Man", realName: "Peter Parker")
