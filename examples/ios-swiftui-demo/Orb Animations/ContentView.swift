//
//  ContentView.swift
//  Orb Animations
//
//  Created by Ali Almatrafi on 12/09/1447 AH.
//

import SwiftUI

private enum OrbStage: String, CaseIterable, Identifiable {
    case preProcessing
    case idle
    case processing
    case success
    case failure

    var id: String { rawValue }

    var label: String {
        switch self {
        case .preProcessing:
            return "Pre-Processing"
        case .idle:
            return "Idle"
        case .processing:
            return "Processing"
        case .success:
            return "Success"
        case .failure:
            return "Failure"
        }
    }

    var accentColor: Color {
        switch self {
        case .preProcessing:
            return Color.blue.opacity(0.55)
        case .idle:
            return Color.cyan.opacity(0.6)
        case .processing:
            return Color.indigo
        case .success:
            return Color.green
        case .failure:
            return Color(red: 0.80, green: 0.37, blue: 0.40)
        }
    }
}

private enum OrbVariant: Int, CaseIterable, Identifiable {
    case nebula
    case ionRing
    case twinWave
    case radialBeam
    case pulseGrid
    case radar
    case crystal
    case helix
    case solar
    case glitch

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .nebula:
            return "01 - Nebula Pulse"
        case .ionRing:
            return "02 - Ion Ring"
        case .twinWave:
            return "03 - Twin Wave"
        case .radialBeam:
            return "04 - Radial Beam"
        case .pulseGrid:
            return "05 - Pulse Grid"
        case .radar:
            return "06 - Radar Sweep"
        case .crystal:
            return "07 - Crystal Shell"
        case .helix:
            return "08 - Helix Orbit"
        case .solar:
            return "09 - Solar Flare"
        case .glitch:
            return "10 - Glitch Core"
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            allOrbsTab
                .tabItem {
                    Label("All Orbs", systemImage: "circle.grid.2x2.fill")
                }

            orbNineTab
                .tabItem {
                    Label("Orb 9", systemImage: "sun.max.fill")
                }
        }
        .tint(.white)
    }

    private var allOrbsTab: some View {
        ZStack {
            LinearGradient(
                colors: [Color.black, Color(red: 0.06, green: 0.08, blue: 0.16)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("10 Orb Animations for AI States")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Select an AI state from each card and compare all 10 orb styles.")
                        .font(.system(size: 15, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.72))

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 320), spacing: 14)], spacing: 14) {
                        ForEach(OrbVariant.allCases) { variant in
                            OrbCardView(variant: variant)
                        }
                    }
                }
                .padding(16)
            }
        }
    }

    private var orbNineTab: some View {
        ZStack {
            LinearGradient(
                colors: [Color.black, Color(red: 0.06, green: 0.08, blue: 0.16)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Orb 9 - Solar Flare")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Special version without a success checkmark while keeping the green success state.")
                        .font(.system(size: 15, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.72))

                    OrbCardView(variant: .solar, showSuccessSymbol: false)
                }
                .padding(16)
            }
        }
    }
}

private struct OrbCardView: View {
    let variant: OrbVariant
    let showSuccessSymbol: Bool

    @State private var stage: OrbStage = .idle

    private let buttonColumns = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(variant.title)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)

                Spacer()

                Text(stage.label)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(stage.accentColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(stage.accentColor.opacity(0.18), in: Capsule())
            }

            TimelineView(.periodic(from: .now, by: 1.0 / 30.0)) { timeline in
                OrbVisual(
                    variant: variant,
                    stage: stage,
                    time: timeline.date.timeIntervalSinceReferenceDate,
                    showSuccessSymbol: showSuccessSymbol
                )
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 2)
            }

            LazyVGrid(columns: buttonColumns, spacing: 8) {
                ForEach(OrbStage.allCases) { option in
                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                            stage = option
                        }
                    } label: {
                        Text(option.label)
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(stage == option ? option.accentColor.opacity(0.9) : Color.white.opacity(0.1), in: Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color.white.opacity(0.07))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.white.opacity(0.12), lineWidth: 1)
        )
    }

    init(variant: OrbVariant, showSuccessSymbol: Bool = true) {
        self.variant = variant
        self.showSuccessSymbol = showSuccessSymbol
    }
}

private struct OrbVisual: View {
    let variant: OrbVariant
    let stage: OrbStage
    let time: Double
    let showSuccessSymbol: Bool

    private var movement: Double {
        switch stage {
        case .preProcessing:
            return 0.35
        case .idle:
            return 0.6
        case .processing:
            return 1.15
        case .success:
            return 0.7
        case .failure:
            return 0.95
        }
    }

    private var palette: [Color] {
        switch stage {
        case .preProcessing:
            return [Color(red: 0.30, green: 0.39, blue: 0.59), Color(red: 0.14, green: 0.18, blue: 0.30)]
        case .idle:
            return [Color(red: 0.15, green: 0.76, blue: 0.90), Color(red: 0.25, green: 0.33, blue: 0.83)]
        case .processing:
            return [Color(red: 0.41, green: 0.57, blue: 1.0), Color(red: 0.53, green: 0.21, blue: 0.91)]
        case .success:
            return [Color(red: 0.11, green: 0.83, blue: 0.57), Color(red: 0.05, green: 0.37, blue: 0.25)]
        case .failure:
            return [Color(red: 0.79, green: 0.36, blue: 0.40), Color(red: 0.35, green: 0.14, blue: 0.16)]
        }
    }

    private var centerSize: CGFloat {
        stage == .processing ? 108 : 102
    }

    var body: some View {
        ZStack {
            baseOrb
            variantLayers
            stateSymbol
        }
        .frame(width: 140, height: 140)
        .offset(x: shakeOffset)
        .shadow(color: palette.first?.opacity(0.6) ?? .clear, radius: stage == .processing ? 22 : 14)
    }

    private var baseOrb: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            palette.first?.opacity(0.98) ?? .white,
                            palette.last?.opacity(0.35) ?? .clear,
                            .black.opacity(0.82)
                        ],
                        center: .center,
                        startRadius: 4,
                        endRadius: 74
                    )
                )
                .frame(width: centerSize, height: centerSize)

            Circle()
                .strokeBorder(palette.first?.opacity(0.75) ?? .white, lineWidth: 1.5)
                .frame(width: 114, height: 114)
                .blur(radius: 0.2)
        }
    }

    @ViewBuilder
    private var variantLayers: some View {
        switch variant {
        case .nebula:
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .stroke(palette.first?.opacity(0.34 - Double(index) * 0.07) ?? .white, lineWidth: 2.2)
                    .frame(width: CGFloat(94 + index * 14), height: CGFloat(94 + index * 14))
                    .scaleEffect(0.92 + 0.1 * sin(time * movement * 2.0 + Double(index)))
            }

        case .ionRing:
            ForEach(0..<10, id: \.self) { dot in
                Circle()
                    .fill(palette.first?.opacity(0.92) ?? .white)
                    .frame(width: 5.5, height: 5.5)
                    .offset(y: -58)
                    .rotationEffect(.degrees(Double(dot) * 36 + time * movement * 120))
            }

        case .twinWave:
            ForEach(0..<2, id: \.self) { line in
                Circle()
                    .trim(from: 0.08, to: 0.76)
                    .stroke(
                        AngularGradient(colors: [palette.first ?? .white, .clear, palette.last ?? .white], center: .center),
                        style: StrokeStyle(lineWidth: 3.2, lineCap: .round)
                    )
                    .frame(width: CGFloat(94 + line * 15), height: CGFloat(94 + line * 15))
                    .rotationEffect(.degrees(time * movement * (line == 0 ? 100 : -130)))
            }

        case .radialBeam:
            ForEach(0..<14, id: \.self) { beam in
                Capsule(style: .continuous)
                    .fill((beam % 2 == 0 ? palette.first : palette.last)?.opacity(0.58) ?? .white)
                    .frame(width: 3.4, height: 28)
                    .offset(y: -52)
                    .rotationEffect(.degrees(Double(beam) * 25.7 + time * movement * 45))
            }

        case .pulseGrid:
            ForEach(0..<16, id: \.self) { idx in
                let row = idx / 4
                let col = idx % 4
                let phase = sin(time * movement * 3.2 + Double(idx) * 0.35)
                Circle()
                    .fill(palette.first?.opacity(0.45 + 0.35 * phase) ?? .white)
                    .frame(width: 6.5, height: 6.5)
                    .offset(x: CGFloat(Double(col) - 1.5) * 18, y: CGFloat(Double(row) - 1.5) * 18)
            }

        case .radar:
            Circle()
                .trim(from: 0, to: 0.19)
                .stroke(
                    AngularGradient(colors: [.clear, palette.first ?? .white], center: .center),
                    style: StrokeStyle(lineWidth: 7, lineCap: .round)
                )
                .frame(width: 122, height: 122)
                .rotationEffect(.degrees(time * movement * 210))

            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .stroke(palette.first?.opacity(0.24 - Double(index) * 0.06) ?? .white, lineWidth: 1.4)
                    .frame(width: CGFloat(70 + index * 20), height: CGFloat(70 + index * 20))
            }

        case .crystal:
            ForEach(0..<6, id: \.self) { shard in
                RoundedRectangle(cornerRadius: 2)
                    .fill((shard % 2 == 0 ? palette.first : palette.last)?.opacity(0.64) ?? .white)
                    .frame(width: 4, height: 42)
                    .offset(y: -40)
                    .rotationEffect(.degrees(Double(shard) * 60 + sin(time * movement + Double(shard)) * 14))
            }

        case .helix:
            ForEach(0..<12, id: \.self) { step in
                Circle()
                    .fill((step % 2 == 0 ? palette.first : palette.last)?.opacity(0.82) ?? .white)
                    .frame(width: 5, height: 5)
                    .offset(
                        x: CGFloat(sin(time * movement * 2.5 + Double(step) * 0.5) * 38),
                        y: CGFloat(Double(step) * 7 - 42)
                    )
                    .rotationEffect(.degrees(time * movement * 85))
            }

        case .solar:
            Circle()
                .stroke(palette.first?.opacity(0.5) ?? .white, lineWidth: 2.4)
                .frame(width: 118, height: 118)
                .scaleEffect(0.88 + 0.16 * sin(time * movement * 2.7))

            Circle()
                .stroke(palette.last?.opacity(0.4) ?? .white, style: StrokeStyle(lineWidth: 1.6, dash: [3, 6]))
                .frame(width: 124, height: 124)
                .rotationEffect(.degrees(-time * movement * 55))

        case .glitch:
            ForEach(0..<4, id: \.self) { slice in
                RoundedRectangle(cornerRadius: 2)
                    .fill((slice % 2 == 0 ? palette.first : palette.last)?.opacity(0.6) ?? .white)
                    .frame(width: 90, height: 7)
                    .offset(
                        x: CGFloat(sin(time * movement * 18 + Double(slice)) * 9),
                        y: CGFloat(-22 + slice * 16)
                    )
                    .blendMode(.plusLighter)
            }

            Circle()
                .trim(from: 0.15, to: 0.88)
                .stroke(palette.first?.opacity(0.72) ?? .white, style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
                .frame(width: 108, height: 108)
                .rotationEffect(.degrees(time * movement * 150))
        }
    }

    @ViewBuilder
    private var stateSymbol: some View {
        if stage == .success && showSuccessSymbol {
            Image(systemName: "checkmark")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(Color.white)
                .scaleEffect(0.9 + 0.12 * sin(time * 6))
        }
    }

    private var shakeOffset: CGFloat {
        if stage == .failure {
            return CGFloat(sin(time * 9) * 1.8)
        }

        return 0
    }
}

#Preview {
    ContentView()
}
