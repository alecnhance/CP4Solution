//
//  MoodView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import SwiftUI

struct MoodView: View {
    @Environment(JournalViewModel.self) var data
    @State var selectedPeriod: Period = .daily
    @State var animate: Bool = false
    var displayMood: String {
        let mood = data.averageMood(period: selectedPeriod)
        if let unwrapped = mood {
            return unwrapped.rawValue
        } else {
            return "TBD"
        }
    }
    var displayColor: Color {
        let mood = data.averageMood(period: selectedPeriod)
        if let unwrapped = mood {
            return unwrapped.getColor()
        } else {
            return .gray
        }
    }
    var body: some View {
        GeometryReader { geo in
            VStack {
                ZStack {
                    Circle()
                        .fill(displayColor)
                        .frame(width: geo.size.width * 0.7)
                        .scaleEffect(animate ? 1.1 : 1.0)
                        .opacity(animate ? 0.8 : 1.0)
                        .blur(radius: 15)
                    VStack {
                        Text(displayMood)
                            .font(.system(size: 96, weight: .bold, design: .rounded))
                        Text("Click for more info!")
                            .font(.system(size: 15, weight: .light, design: .rounded))
                    }
                }
                .overlay {
                    NavigationLink(destination: MoodGrid()) {
                        Rectangle()
                            .fill(.clear)
                    }
                }
                .padding(.top, geo.size.height * 0.15)

                Spacer()

                Text("Mood")
                    .font(.system(size: 30, weight: .bold, design: .rounded))

                HStack {
                    ForEach(Period.allCases, id: \.self) { period in
                        Button(action: {
                            selectedPeriod = period
                        }) {
                            Text(period.rawValue.capitalized)
                                .padding(.vertical, 8)
                                .padding(.horizontal, 16)
                                .frame(width: geo.size.width / 4)
                                .background(
                                    selectedPeriod == period
                                    ? displayColor
                                    : Color.gray.opacity(0.2)
                                )
                                .foregroundColor(.black)
                                .cornerRadius(10)
                        }
                    }
                }
                .padding(.bottom, 30)
                .frame(maxWidth: .infinity)
            }
            .background(ColorScheme.color)
            .onAppear {
                withAnimation(.linear(duration: 0.7).repeatForever(autoreverses: true)) {
                    animate.toggle()
                }
            }
        }
    }

}

#Preview {
    let data = JournalViewModel()
    MoodView().environment(data)
}
