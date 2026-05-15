import XCTest
@testable import Article13_Tries

final class TriesTests: XCTestCase {

    func test_trie_insertAndContains() {
        let trie = Trie()
        trie.insert("apple")
        trie.insert("app")
        XCTAssertTrue(trie.contains("apple"))
        XCTAssertTrue(trie.contains("app"))
        XCTAssertFalse(trie.contains("ap"))
        XCTAssertTrue(trie.hasPrefix("ap"))
        XCTAssertFalse(trie.hasPrefix("apx"))
    }

    func test_trie_insertIdempotent() {
        let trie = Trie()
        trie.insert("dog")
        trie.insert("dog")
        XCTAssertTrue(trie.contains("dog"))
    }

    func test_trie_emptyTrieHasNoWordsOrPrefixes() {
        let trie = Trie()
        XCTAssertFalse(trie.contains(""))
        XCTAssertTrue(trie.hasPrefix(""))    // empty prefix always present (root exists)
    }

    func test_contactAutocomplete_matchesByFirstNamePrefix() {
        let charlotte = Contact(firstName: "Charlotte", lastName: "Bronte",  phoneNumber: "")
        let charlie  = Contact(firstName: "Charlie",   lastName: "Brown",   phoneNumber: "")
        let alice    = Contact(firstName: "Alice",     lastName: "Smith",   phoneNumber: "")

        let ac = ContactAutocomplete()
        ac.index([charlotte, charlie, alice])

        let results = ac.search("Cha")
        XCTAssertEqual(results.map { $0.firstName }.sorted(), ["Charlie", "Charlotte"])
    }

    func test_contactAutocomplete_matchesByLastNamePrefix() {
        let a = Contact(firstName: "Bob",   lastName: "Smith",    phoneNumber: "")
        let b = Contact(firstName: "Carol", lastName: "Smithers", phoneNumber: "")
        let c = Contact(firstName: "Dave",  lastName: "Jones",    phoneNumber: "")

        let ac = ContactAutocomplete()
        ac.index([a, b, c])

        let results = ac.search("Smi")
        XCTAssertEqual(results.count, 2)
    }

    func test_contactAutocomplete_caseInsensitive() {
        let c = Contact(firstName: "ChArLiE", lastName: "Brown", phoneNumber: "")
        let ac = ContactAutocomplete()
        ac.index([c])
        XCTAssertEqual(ac.search("cha").count, 1)
        XCTAssertEqual(ac.search("CHA").count, 1)
    }
}
