import SwiftUI

// MARK: - Animated APNG View Wrapper (Fixed Sizing)
struct AnimatedImageView: UIViewRepresentable {
    let name: String

    func makeUIView(context: Context) -> UIImageView {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        
        imageView.setContentHuggingPriority(.defaultLow, for: .horizontal)
        imageView.setContentHuggingPriority(.defaultLow, for: .vertical)
        imageView.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        imageView.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        
        if let animatedImage = UIImage(named: name) {
            imageView.image = animatedImage
        }
        return imageView
    }

    func updateUIView(_ uiView: UIImageView, context: Context) {
        if let animatedImage = UIImage(named: name) {
            uiView.image = animatedImage
        }
    }
}

// MARK: - Main Collection View
struct CollectionView: View {
    @EnvironmentObject var gameState: GameState

    @State private var selectedItem: CharacterItem? = nil

    let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 5)

    // Custom Gradients
    let chaosGradient = LinearGradient(colors: [.white, .blue, .yellow, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
    let secretGradient = LinearGradient(colors: [.black, .white], startPoint: .topLeading, endPoint: .bottomTrailing)
    let magicGradient = LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
    let LegendGradient = LinearGradient(colors: [.yellow, .brown, .orange], startPoint: .topLeading, endPoint: .bottomTrailing)
    let MythicGradient = LinearGradient(colors: [.red, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
    let EpicGradient = LinearGradient(colors: [.purple, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
    let HeroGradient = LinearGradient(colors: [.orange, .yellow, .red], startPoint: .topLeading, endPoint: .bottomTrailing)

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                // Header Title
                Text("COLLECTION")
                    .font(.system(.title2, design: .monospaced))
                    .bold()
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    .padding(.top, 20)

                ScrollView {
                    VStack(spacing: 28) {
                        // Special Gradient Tiers
                        raritySection(title: "CHAOS", rarity: .chaos, gradient: chaosGradient)
                        raritySection(title: "SECRET", rarity: .secret, gradient: secretGradient)
                        raritySection(title: "MAGIC", rarity: .magic, gradient: magicGradient)
                        raritySection(title: "HERO", rarity: .hero, gradient: HeroGradient)
                        
                        // Standard Solid Color Tiers
                        raritySection(title: "COMMON", rarity: .common, strokeColor: .green)
                        raritySection(title: "UNCOMMON", rarity: .uncommon, strokeColor: .blue)
                        
                        // Gradient Tiers
                        raritySection(title: "EPIC", rarity: .epic, gradient: EpicGradient)
                        raritySection(title: "MYTHIC", rarity: .mythic, gradient: MythicGradient)
                        raritySection(title: "LEGENDARY", rarity: .legendary, gradient: LegendGradient)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 100)
                }
            }
        }
        // FULL SCREEN COVER TRIGGER
        .fullScreenCover(item: $selectedItem) { item in
            ItemDetailSheet(item: item)
        }
    }

    @ViewBuilder
    private func raritySection(
        title: String,
        rarity: CharacterItem.Rarity,
        strokeColor: Color? = nil,
        gradient: LinearGradient? = nil
    ) -> some View {
        let filteredCharacters = gameState.allCharacters.filter { $0.rarity == rarity }

        VStack(alignment: .leading, spacing: 12) {
            HStack {
                if let gradient = gradient {
                    Text(title)
                        .font(.system(.headline, design: .monospaced))
                        .bold()
                        .foregroundStyle(gradient)
                } else {
                    Text(title)
                        .font(.system(.headline, design: .monospaced))
                        .bold()
                        .foregroundColor(strokeColor ?? .white)
                }

                Spacer()

                Text("(\(filteredCharacters.count))")
                    .font(.system(.subheadline, design: .monospaced))
                    .foregroundColor(.gray)
            }

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(filteredCharacters) { item in
                    characterCell(item: item, strokeColor: strokeColor, gradient: gradient)
                }
            }
        }
    }

    // STATIC IMAGES IN GRID
    @ViewBuilder
    private func characterCell(
        item: CharacterItem,
        strokeColor: Color?,
        gradient: LinearGradient?
    ) -> some View {
        let isUnlocked = gameState.isUnlocked(item)
        let isSelected = gameState.selectedSkin == item.name
        let isSpecialTier = (gradient != nil)

        VStack(spacing: 6) {
            ZStack {
                if isSpecialTier && !isUnlocked {
                    Image("character")
                        .resizable()
                        .interpolation(.none)
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                        .brightness(-1)
                        .opacity(0.4)

                    Text("?")
                        .font(.system(size: 18, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.6))
                } else if !isUnlocked {
                    Image("character")
                        .resizable()
                        .interpolation(.none)
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                        .grayscale(1.0)
                        .opacity(0.35)
                } else {
                    Image("character")
                        .resizable()
                        .interpolation(.none)
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                }
            }

            Text(isSpecialTier && !isUnlocked ? "???" : item.name)
                .font(.system(size: 8, design: .monospaced))
                .bold()
                .foregroundColor(isUnlocked ? .white : .gray.opacity(0.7))
                .lineLimit(1)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 2)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(isSelected ? Color.white.opacity(0.18) : Color.white.opacity(0.04))
        )
        .overlay(
            Group {
                if let gradient = gradient {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(gradient, lineWidth: isSelected ? 2.5 : 1.5)
                        .opacity(isUnlocked ? 1.0 : 0.3)
                        .shadow(color: .purple.opacity(isUnlocked ? 0.4 : 0.1), radius: 3)
                } else {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(
                            isSelected ? .white : (strokeColor ?? .gray).opacity(isUnlocked ? 0.7 : 0.25),
                            lineWidth: isSelected ? 2 : 1
                        )
                }
            }
        )
        .onTapGesture {
            selectedItem = item
        }
    }
}
// MARK: - Full Screen Detail View with Swipe Gesture & Side Arrow Buttons
// MARK: - Full Screen Detail View with Swipe Gesture & Side Arrow Buttons
// MARK: - Full Screen Detail View with Tier Rarity Outlines
struct ItemDetailSheet: View {
    @EnvironmentObject var gameState: GameState
    @Environment(\.dismiss) var dismiss

    @State private var initialItem: CharacterItem
    @State private var currentIndex: Int = 0

    init(item: CharacterItem) {
        _initialItem = State(initialValue: item)
    }

    var body: some View {
        let allItems = gameState.allCharacters
        let safeIndex = min(max(0, currentIndex), max(0, allItems.count - 1))
        let currentItem = allItems.indices.contains(safeIndex) ? allItems[safeIndex] : nil

        ZStack {
            // Full Screen Background
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Top Header Navigation Bar
                HStack {
                    Spacer()

                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(
                                Circle()
                                    .fill(Color.white.opacity(0.1))
                            )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                Spacer()

                // Interactive Middle Area (Swipeable Pager + Side Navigation Arrows)
                if let currentItem = currentItem {
                    let isUnlocked = gameState.isUnlocked(currentItem)
                    let isSelected = gameState.selectedSkin == currentItem.name

                    HStack(spacing: 0) {
                        // Left Arrow Button
                        Button(action: {
                            if currentIndex > 0 {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    currentIndex -= 1
                                }
                            }
                        }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(currentIndex > 0 ? .white : .white.opacity(0.15))
                                .padding(16)
                        }
                        .disabled(currentIndex == 0)

                        // Center Swipeable Character Page View
                        TabView(selection: $currentIndex) {
                            ForEach(Array(allItems.enumerated()), id: \.offset) { index, item in
                                let itemUnlocked = gameState.isUnlocked(item)

                                VStack(spacing: 20) {
                                    // Display Box with Animated APNG & Dynamic Rarity Tier Outline
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 24)
                                            .fill(Color.white.opacity(0.05))
                                            .frame(width: 170, height: 170)
                                            .overlay(
                                                rarityBorder(for: item.rarity, isUnlocked: itemUnlocked)
                                            )

                                        if itemUnlocked {
                                            AnimatedImageView(name: "character")
                                                .frame(width: 115, height: 115)
                                                .id(item.id)
                                        } else {
                                            Text("?")
                                                .font(.system(size: 70, weight: .bold, design: .monospaced))
                                                .foregroundColor(.white.opacity(0.2))
                                        }
                                    }

                                    // Title & Styled Rarity Metadata
                                    VStack(spacing: 6) {
                                        Text(itemUnlocked ? item.name : "???")
                                            .font(.system(size: 26, weight: .bold, design: .monospaced))
                                            .foregroundColor(.white)

                                        HStack(spacing: 4) {
                                            Text("#\(String(format: "%02d", item.number)) •")
                                                .font(.system(size: 13, weight: .bold, design: .monospaced))
                                                .foregroundColor(.gray)
                                            
                                            rarityTitleText(for: item.rarity)
                                        }
                                    }

                                    // Description
                                    Text(itemUnlocked ? item.description : "This item has not been unlocked yet. Discover it through gameplay or rewards.")
                                        .font(.system(size: 13, design: .monospaced))
                                        .lineSpacing(4)
                                        .foregroundColor(itemUnlocked ? .white.opacity(0.8) : .gray)
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 12)
                                        .frame(height: 55)
                                }
                                .tag(index)
                            }
                        }
                        .tabViewStyle(.page(indexDisplayMode: .never))
                        .frame(height: 350)

                        // Right Arrow Button
                        Button(action: {
                            if currentIndex < allItems.count - 1 {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    currentIndex += 1
                                }
                            }
                        }) {
                            Image(systemName: "chevron.right")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(currentIndex < allItems.count - 1 ? .white : .white.opacity(0.15))
                                .padding(16)
                        }
                        .disabled(currentIndex == allItems.count - 1)
                    }

                    Spacer()

                    // Bottom Action Button Area
                    VStack {
                        if isUnlocked {
                            Button(action: {
                                gameState.selectedSkin = currentItem.name
                                dismiss()
                            }) {
                                Text(isSelected ? "EQUIPPED" : "SELECT CHARACTER")
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(isSelected ? .gray : .black)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(
                                        RoundedRectangle(cornerRadius: 14)
                                            .fill(isSelected ? Color.white.opacity(0.15) : Color.white)
                                    )
                            }
                            .disabled(isSelected)
                        } else {
                            Text("LOCKED")
                                .font(.system(size: 14, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.4))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(Color.white.opacity(0.08))
                                )
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 28)
                }
            }
        }
        .onAppear {
            if let initialIndex = gameState.allCharacters.firstIndex(where: { $0.id == initialItem.id }) {
                currentIndex = initialIndex
            }
        }
    }

    // MARK: - Rarity Outline Border Builder
    @ViewBuilder
    private func rarityBorder(for rarity: CharacterItem.Rarity, isUnlocked: Bool) -> some View {
        let lineWidth: CGFloat = 2.0
        let opacity = isUnlocked ? 1.0 : 0.35

        switch rarity {
        case .chaos:
            let gradient = LinearGradient(colors: [.white, .blue, .yellow, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .secret:
            let gradient = LinearGradient(colors: [.black, .white], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .magic:
            let gradient = LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .hero:
            let gradient = LinearGradient(colors: [.orange, .yellow, .red], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .epic:
            let gradient = LinearGradient(colors: [.purple, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .mythic:
            let gradient = LinearGradient(colors: [.red, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .legendary:
            let gradient = LinearGradient(colors: [.yellow, .brown, .orange], startPoint: .topLeading, endPoint: .bottomTrailing)
            RoundedRectangle(cornerRadius: 24).stroke(gradient, lineWidth: lineWidth).opacity(opacity)
        case .common:
            RoundedRectangle(cornerRadius: 24).stroke(Color.green, lineWidth: lineWidth).opacity(opacity)
        case .uncommon:
            RoundedRectangle(cornerRadius: 24).stroke(Color.blue, lineWidth: lineWidth).opacity(opacity)
        }
    }

    // MARK: - Styled Rarity Text
    @ViewBuilder
    private func rarityTitleText(for rarity: CharacterItem.Rarity) -> some View {
        let font = Font.system(size: 13, weight: .bold, design: .monospaced)

        switch rarity {
        case .chaos:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.white, .blue, .yellow, .pink], startPoint: .leading, endPoint: .trailing))
        case .secret:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.gray, .white], startPoint: .leading, endPoint: .trailing))
        case .magic:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing))
        case .hero:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.orange, .yellow, .red], startPoint: .leading, endPoint: .trailing))
        case .epic:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.purple, .indigo], startPoint: .leading, endPoint: .trailing))
        case .mythic:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.red, .purple], startPoint: .leading, endPoint: .trailing))
        case .legendary:
            Text(rarity.rawValue).font(font).foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .leading, endPoint: .trailing))
        case .common:
            Text(rarity.rawValue).font(font).foregroundColor(.green)
        case .uncommon:
            Text(rarity.rawValue).font(font).foregroundColor(.blue)
        }
    }
}
