//
//  Note.swift
//  FundooNotes
//
//  Created by mohita khurana on 22/06/26.
//

import Foundation

struct Note: Identifiable {
    let id = UUID()
    var title: String
    var content: String
}
