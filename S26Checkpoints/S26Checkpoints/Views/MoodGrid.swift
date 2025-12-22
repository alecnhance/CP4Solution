//
//  MoodGrid.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/20/25.
//

import SwiftUI

struct MoodGrid: View {
    @Environment(JournalViewModel.self) var vm
    @State var rotation: Double = 0.0
    let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
    var body: some View {
        VStack(alignment: .leading) {
            Text("My Moods")
                .font(.system(size: 36, weight: .semibold, design: .serif))
                .frame(alignment: .leading)
                .rotationEffect(.degrees(rotation))
                .onTapGesture(count: 3) {
                    withAnimation {
                        rotation = rotation == 180 ? 0 : 180
                    }
                }
            LazyVGrid(columns: columns) {
                ForEach(vm.sortEntries(by: {
                    $0.date > $1.date
                }), id: \.id) { entry in
                    GeometryReader { geo in
                        VStack {
                            
                            Text(entry.mood.getEmoji())
                                .font(.largeTitle)
                            Text(entry.date.formattedShort)
                                .font(.caption)
                                .italic()
                        }
                        .frame(width: geo.size.width, height: geo.size.width)
                        
                        .background {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(entry.mood.getColor())
                                .opacity(0.4)
                                .shadow(color: Color.black.opacity(0.4), radius: 0, x: 1, y: 3)
                        }
                        .overlay {
                            NavigationLink(destination: AddingView(entry: entry, isUpdate: true)) {
                                Rectangle().fill(.clear)
                            }
                        }
                        .rotationEffect(.degrees(rotation))
                    }
                        
                    
                }
            }
            Spacer()
        }.padding()
            .background(ColorScheme.color)
    }
}

#Preview {
    let vm = JournalViewModel()
    MoodGrid().environment(vm)
}
