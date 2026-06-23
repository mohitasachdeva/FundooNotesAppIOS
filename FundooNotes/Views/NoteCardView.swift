//
//  NoteCardView.swift
//  FundooNotes
////
////  Created by mohita khurana on 23/06/26.
////
//import Foundation
//struct NoteCardView: View {
//    let note: Note
//    var body: some View {
//        VStack(alignment: .leading) {
//            Text(note.title).font(.headline)
//            Text(note.content).font(.subheadline)
//        }
//        .padding()
//        .frame(maxWidth: .infinity)
//        .background(Color(hex: note.colorHex).opacity(0.3))
//        .cornerRadius(10)
//        // पिन का आइकॉन
//        .overlay(alignment: .topTrailing) {
//            if note.isPinned {
//                Image(systemName: "pin.fill").padding(5)
//            }
//        }
//    }
//}
