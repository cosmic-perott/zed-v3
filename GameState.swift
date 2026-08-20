import SwiftUI
import Combine

struct CharacterItem: Identifiable, Hashable {
    let id: String
    let name: String
    let rarity: Rarity
    let number: Int
    let description: String
    
    enum Rarity: String, CaseIterable {
        case chaos = "CHAOS"
        case secret = "SECRET"
        case magic = "MAGIC"
        case hero = "HERO"
        case common = "COMMON"
        case uncommon = "UNCOMMON"
        case epic = "EPIC"
        case mythic = "MYTHIC"
        case legendary = "LEGENDARY"
    }
}

class GameState: ObservableObject {
    @Published var coins: Int = 1000
    @Published var selectedSkin: String = "Common 1"
    
    @Published var allCharacters: [CharacterItem] = []
    
    // Default unlocked characters (first 3 commons)
    @Published var unlockedCharacterIDs: Set<String> = ["common_1", "common_2", "common_3"]
    
    init() {
        generateCharacters()
    }
    
    private func generateCharacters() {
        var items: [CharacterItem] = []
        
        // 1. CHAOS (5)
        for i in 1...5 {
            items.append(
                CharacterItem(
                    id: "chaos_\(i)",
                    name: "Chaos \(i)",
                    rarity: .chaos,
                    number: i,
                    description: "An unstable entity born from cosmic rift forces."
                )
            )
        }
        
        // 2. SECRET (5)
        for i in 1...1 {
            items.append(
                CharacterItem(
                    id: "secret_\(i)",
                    name: "Secret \(i)",
                    rarity: .secret,
                    number: i,
                    description: "A mysterious figure shrouded in complete darkness."
                )
            )
        }
        
        // 3. MAGIC (5)
        for i in 1...5 {
            items.append(
                CharacterItem(
                    id: "magic_\(i)",
                    name: "Magic \(i)",
                    rarity: .magic,
                    number: i,
                    description: "Wielder of ancient arcane energies and hidden spells."
                )
            )
        }
        
        // 4. HERO (10)
        for i in 1...10 {
            items.append(
                CharacterItem(
                    id: "hero_\(i)",
                    name: "Hero \(i)",
                    rarity: .hero,
                    number: i,
                    description: "A celebrated champion sworn to protect the realm."
                )
            )
        }
        
        // 5. COMMON (30)
        for i in 1...30 {
            items.append(
                CharacterItem(
                    id: "common_\(i)",
                    name: "Common \(i)",
                    rarity: .common,
                    number: i,
                    description: "A standard adventurer beginning their journey."
                )
            )
        }
        
        // 6. UNCOMMON (30)
        for i in 1...30 {
            items.append(
                CharacterItem(
                    id: "uncommon_\(i)",
                    name: "Uncommon \(i)",
                    rarity: .uncommon,
                    number: i,
                    description: "A seasoned combatant with reliable battle skills."
                )
            )
        }
        
        // 7. EPIC (20)
        for i in 1...20 {
            items.append(
                CharacterItem(
                    id: "epic_\(i)",
                    name: "Epic \(i)",
                    rarity: .epic,
                    number: i,
                    description: "An extraordinary warrior forged in high-stakes combat."
                )
            )
        }
        
        // 8. MYTHIC (10)
        for i in 1...10 {
            items.append(
                CharacterItem(
                    id: "mythic_\(i)",
                    name: "Mythic \(i)",
                    rarity: .mythic,
                    number: i,
                    description: "A legendary figure spoken of only in ancient folklore."
                )
            )
        }
        
        // 9. LEGENDARY (10)
        for i in 1...10 {
            items.append(
                CharacterItem(
                    id: "legendary_\(i)",
                    name: "Legendary \(i)",
                    rarity: .legendary,
                    number: i,
                    description: "A master of ultimate power and revered prestige."
                )
            )
        }
        
        self.allCharacters = items
    }
    
    func isUnlocked(_ item: CharacterItem) -> Bool {
        unlockedCharacterIDs.contains(item.id)
    }
}
