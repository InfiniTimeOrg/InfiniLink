//
//  EmptyChartView.swift
//  InfiniLink
//
//  Created by Liam Willey on 3/9/25.
//

import SwiftUI

struct Line: Shape {
    func path(in rect: CGRect) -> Path {
        return Path { path in
            let top = CGPoint(x: rect.maxX, y: rect.minY)
            let bottom = CGPoint(x: rect.maxX, y: rect.maxY)
            
            path.move(to: top)
            path.addLine(to: bottom)
        }
    }
}

struct EmptyChartView: View {
    let chartType: ChartType
    var icon: String?
    var title: String?
    var subtitle: String?
    
    private let backgroundColor = Color.primary.opacity(0.35)
    
    init(_ chartType: ChartType, icon: String? = nil, title: String? = nil, subtitle: String? = nil) {
        self.chartType = chartType
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
    }
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 28)
                .stroke(backgroundColor, lineWidth: 1)
            HStack(spacing: 0) {
                ForEach(1...4, id: \.self) { _ in
                    Line()
                        .stroke(backgroundColor, style: StrokeStyle(lineWidth: 1, dash: [4]))
                        .frame(maxWidth: .infinity)
                }
            }
            VStack(spacing: 5) {
                Image(systemName: icon ?? chartType.icon)
                    .font(.system(size: 40))
                    .foregroundStyle(Color(.lightGray))
                VStack {
                    Text(title ?? NSLocalizedString("Nothing to see here", comment: ""))
                        .font(.title2.weight(.bold))
                    Text(subtitle ?? String(localized: "There isn't any \(chartType.name) data to show"))
                        .foregroundStyle(.gray)
                }
            }
            .multilineTextAlignment(.center)
            .padding()
        }
        .frame(height: 280)
        .listRowBackground(Color.clear)
        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
    }
}

#Preview {
    EmptyChartView(.steps)
}
