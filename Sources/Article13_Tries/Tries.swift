import Foundation

// MARK: - Trie

public final class TrieNode {
    public var children: [Character: TrieNode] = [:]
    public var isEndOfWord: Bool = false

    public init() {}
}

public struct Trie {
    public let root = TrieNode()

    public init() {}

    public func insert(_ word: String) {
        var node = root
        for char in word {
            if let next = node.children[char] {
                node = next
            } else {
                let new = TrieNode()
                node.children[char] = new
                node = new
            }
        }
        node.isEndOfWord = true
    }

    public func contains(_ word: String) -> Bool {
        guard let node = findNode(prefix: word) else { return false }
        return node.isEndOfWord
    }

    public func hasPrefix(_ prefix: String) -> Bool {
        findNode(prefix: prefix) != nil
    }

    private func findNode(prefix: String) -> TrieNode? {
        var node = root
        for char in prefix {
            guard let next = node.children[char] else { return nil }
            node = next
        }
        return node
    }
}

// MARK: - Problem 3: Contact autocomplete

public struct Contact: Hashable {
    public let id: UUID
    public let firstName: String
    public let lastName: String
    public let phoneNumber: String

    public init(id: UUID = UUID(), firstName: String, lastName: String, phoneNumber: String) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.phoneNumber = phoneNumber
    }

    public var displayName: String { "\(firstName) \(lastName)" }
}

public final class ContactTrieNode {
    public var children: [Character: ContactTrieNode] = [:]
    public var contactIDs: Set<UUID> = []
}

public final class ContactAutocomplete {
    private let root = ContactTrieNode()
    private var contactsByID: [UUID: Contact] = [:]

    public init() {}

    public func index(_ contacts: [Contact]) {
        for contact in contacts {
            contactsByID[contact.id] = contact
            insert(contact.firstName.lowercased(), id: contact.id)
            insert(contact.lastName.lowercased(), id: contact.id)
        }
    }

    private func insert(_ name: String, id: UUID) {
        var node = root
        node.contactIDs.insert(id)
        for char in name {
            let next: ContactTrieNode
            if let existing = node.children[char] {
                next = existing
            } else {
                next = ContactTrieNode()
                node.children[char] = next
            }
            node = next
            node.contactIDs.insert(id)
        }
    }

    public func search(_ prefix: String) -> [Contact] {
        let lower = prefix.lowercased()
        var node = root
        for char in lower {
            guard let next = node.children[char] else { return [] }
            node = next
        }
        return node.contactIDs
            .compactMap { contactsByID[$0] }
            .sorted { $0.displayName < $1.displayName }
    }
}
