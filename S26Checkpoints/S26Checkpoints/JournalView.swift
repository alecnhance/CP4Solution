//
//  JournalView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/18/25.
//

import SwiftUI

struct JournalView: View {
    @Environment(DataClass.self) var data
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
            ForEach(data.entries.suffix(3), id: \.id) { entry in
                CardView(display: entry).overlay {
                    NavigationLink(destination: AddingView(entry: entry, isUpdate: true)) {
                        Rectangle().fill(.clear)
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
        .background(Color(red: 0.98, green: 0.97, blue: 0.95))
        
    }
}







#Preview {
    let data = DataClass()
    JournalView().environment(data)
}
