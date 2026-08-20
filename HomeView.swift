import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 30) {
                // Coins Display
                HStack(spacing: 8) {
                    Image(systemName: "circle.circle.fill")
                        .foregroundColor(.yellow)
                    Text("\(gameState.coins) COINS")
                        .font(.system(.headline, design: .monospaced))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(RoundedRectangle(cornerRadius: 12).fill(Color.white.opacity(0.1)))

                Spacer()

                // Display Animated Character (APNG)
                VStack(spacing: 16) {
                    APNGView(imageName: "character")
                        .frame(width: 180, height: 180)

                    Text("EQUIPPED:")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundColor(.gray)

                    Text(gameState.selectedSkin.uppercased())
                        .font(.system(.title3, design: .monospaced))
                        .bold()
                        .foregroundColor(.white)
                }

                Spacer()

                // Play Button
                Button(action: {
                    // Start Game Action
                }) {
                    Text("PRESS PLAY")
                        .font(.system(.title3, design: .monospaced))
                        .bold()
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                }
                .padding(.horizontal, 30)

                Spacer()
                    .frame(height: 50)
            }
            .padding()
        }
    }
}
