//
//  WhatsNewView.swift
//  Exercises
//

import SwiftUI

/// A single highlighted feature shown on the What's New page.
struct WhatsNewFeature: Identifiable {
    let id = UUID()
    let systemImage: String
    let title: String
    let description: String
}

extension WhatsNewFeature {
    /// Highlights shown on the What's New page (keep this to ~5 items).
    static let highlights: [WhatsNewFeature] = [
        WhatsNewFeature(systemImage: "star",
                        title: "Save to your favourites",
                        description: "Star the exercises you love and find them in one place for your next workout."),
        WhatsNewFeature(systemImage: "dumbbell",
                        title: "Strength training",
                        description: "Build your routine with exercises for arms, chest, back, legs and abs."),
        WhatsNewFeature(systemImage: "waveform.path.ecg",
                        title: "Unlock your ECG",
                        description: "See how your heart responds to each workout and track your progress over time."),
        WhatsNewFeature(systemImage: "heart.text.clipboard",
                        title: "Consult with Medicare",
                        description: "Keep a health summary of your activity ready to share with your doctor.")
    ]
}

struct WhatsNewView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            Text("What's New in Exercises")
                .font(.system(.largeTitle, weight: .bold))
                .frame(width: 240)
                .clipped()
                .multilineTextAlignment(.center)
                .padding(.top, 82)
                .padding(.bottom, 52)

            VStack(spacing: 28) {
                ForEach(WhatsNewFeature.highlights) { feature in
                    HStack {
                        Image(systemName: feature.systemImage)
                            .symbolRenderingMode(.monochrome)
                            .foregroundStyle(.blue)
                            .font(.system(.title, weight: .regular))
                            .frame(width: 60, height: 50)
                            .clipped()
                        VStack(alignment: .leading, spacing: 3) {
                            // Title
                            Text(feature.title)
                                .font(.system(.footnote, weight: .semibold))
                            // Description
                            Text(feature.description)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                        .fixedSize(horizontal: false, vertical: true)
                        Spacer()
                    }
                }
            }

            HStack(alignment: .firstTextBaseline) {

            }
            .padding(.top, 32)
            .foregroundStyle(.blue)
            .font(.subheadline)

            Spacer()

            Button {
                dismiss()
            } label: {
                Text("Continue")
                    .font(.system(.callout, weight: .semibold))
                    .padding()
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .foregroundStyle(.white)
                    .background(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .buttonStyle(.plain)
            .padding(.bottom, 60)
        }
        .frame(maxWidth: .infinity)
        .clipped()
        .padding(.horizontal, 29)
    }
}

#Preview {
    WhatsNewView()
}
