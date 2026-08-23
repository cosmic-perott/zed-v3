import SwiftUI

struct BoxInfoSheet: View {
    let box: BoxItem
    @Environment(\.dismiss) var dismiss

    private var totalWeight: Double {
        guard let weights = box.rarity_weights else { return 0 }
        return weights.values.reduce(0, +)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                // Header
                HStack {
                    Text(box.name.uppercased())
                        .font(.system(.title3, design: .monospaced))
                        .bold()
                        .foregroundColor(.white)
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.top, 20)

                Text("DROP RATES")
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .foregroundColor(.green)

                // Rarity List
                VStack(spacing: 12) {
                    if let weights = box.rarity_weights, totalWeight > 0 {
                        ForEach(weights.sorted(by: { $0.value > $1.value }), id: \.key) { rarity, weight in
                            let percentage = (weight / totalWeight) * 100
                            HStack {
                                Text(rarity)
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(colorForRarity(rarity))
                                Spacer()
                                Text(String(format: "%.1f%%", percentage))
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 10).fill(Color.white.opacity(0.05)))
                        }
                    } else {
                        ForEach(box.allowed_rarities, id: \.self) { rarity in
                            HStack {
                                Text(rarity)
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(colorForRarity(rarity))
                                Spacer()
                                Text("Available")
                                    .font(.system(size: 12, design: .monospaced))
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 10).fill(Color.white.opacity(0.05)))
                        }
                    }
                }

                Spacer()
            }
            .padding(.horizontal)
        }
    }

    private func colorForRarity(_ rarity: String) -> Color {
        switch rarity.uppercased() {
        case "COMMON": return .gray
        case "UNCOMMON": return .green
        case "EPIC": return .purple
        case "LEGENDARY": return .orange
        default: return .white
        }
    }
}
