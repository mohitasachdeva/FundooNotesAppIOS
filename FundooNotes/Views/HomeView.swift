//
//  HomeView.swift
//  FundooNotes
//
//  Created by mohita khurana on 22/06/26.
//

import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = NoteViewModel() // ViewModel को यहाँ ऑब्जर्व करेंगे
    
    let columns = [GridItem(.adaptive(minimum: 150))]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(viewModel.notes) { note in
                        VStack(alignment: .leading) {
                            Text(note.title).font(.headline)
                            Text(note.content).font(.subheadline)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.yellow.opacity(0.3))
                        .cornerRadius(10)
                    }
                }
                .padding()
            }
            .navigationTitle("Keep Clone")
        }
    }
}
