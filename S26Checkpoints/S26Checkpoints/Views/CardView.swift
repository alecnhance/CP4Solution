//
//  CardView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import SwiftUI

struct CardView: View {
    var display: Displayable
    var body: some View {
        VStack(spacing: 5) {
            HStack {
                Text(display.getTitleText())
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                Spacer()
                Text(display.getEmoji())
            }
            VStack {
                Text(display.getMainText())
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.system(size: 16, weight: .regular, design: .monospaced))
            }
            Text(display.date.formatted).font(.caption)
                .font(.system(size: 13, weight: .light, design: .rounded))
                .italic()
        }.padding()
            .background {
                RoundedRectangle(cornerRadius: 10)
                    .fill(display.getColor())
                    .opacity(0.4)
                    .shadow(color: Color.black.opacity(0.4), radius: 0, x: 1, y: 3)
            }
    }
}

#Preview {
    CardView(display: JournalEntry(title: "Title", text: "text", mood: .good, date: Date()))
}
