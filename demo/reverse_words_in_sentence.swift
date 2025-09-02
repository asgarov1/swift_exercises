//
//  demoApp.swift
//  demo
//
//  Created by Javid Asgarov on 01.09.25.
//

import SwiftUI

//@main
//struct demoApp: App {
//    var body: some Scene {
//        WindowGroup {
//            ContentView()
//        }
//    }
//}


@main
struct MyProgram {
    static func main() {
        let result = reverseWordsInSentence(input: "Hello there from J")
        print(result)
    }
    
    static func reverseWordsInSentence(input: String) -> String {
        var output = "";
        
        var words = input.split(separator: " ")
        words.forEach { word in
            let reversed = reverseWord(input: String(word))
            output.append(reversed)
            output.append(" ")
        }
        
        return String(output.dropLast())
    }
    
    static func reverseWord(input: String) -> String {
        var output = ""
        for i in input.indices.reversed() {
            output.append(input[i])
        }
        return output
    }
}
