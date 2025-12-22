//
//  JournalView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/18/25.
//

import SwiftUI

struct JournalView: View {
    @Environment(JournalViewModel.self) var data
    @State var isAdding: Bool = false
    var body: some View {
        VStack {
            mainView
        }.environment(data)
    }
    
    var mainView: some View {
        VStack {
            Text("My Journal")
                .font(.system(size: 36, weight: .semibold, design: .serif))
                .frame(maxWidth: .infinity, alignment: .leading)
            ScrollView {
                ForEach(data.sortEntries {
                    $0.mood.getValue() < $1.mood.getValue()
                }, id: \.id) { entry in
                    ZStack {
                        CardView(display: entry)
                            .overlay {
                                NavigationLink(destination: AddingView(entry: entry, isUpdate: true)) {
                                    Rectangle().fill(.clear)
                                }
                            }
                            .contextMenu {
                                Button(role: .destructive) {
                                    data.deleteEntry(entry: entry)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
            }
            Spacer()
            HStack {
                Spacer()
                NavigationLink(destination: {
                    AddingView()
                }) {
                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                }
            }
        }
        .padding()
        .background(ColorScheme.color)
        
    }
}







#Preview {
    let data = JournalViewModel()
    JournalView().environment(data)
}
