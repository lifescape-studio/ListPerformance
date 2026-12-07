import SwiftUI

@Observable
final class ViewModel {
    var itemCount = 10_000
    var showsHeaders = true
    var itemsPerHeader = 2
    var isReversed = false
    var selection = Set<Int>()
    var showsSettings = false

    struct ListSection: Identifiable {
        let id: String
        let title: String?
        let items: [Int]
    }

    var sections: [ListSection] {
        let sectionSize = showsHeaders ? itemsPerHeader : itemCount
        let sections = stride(from: 1, through: itemCount, by: sectionSize).enumerated().map { index, first in
            let items = Array(first..<min(first + sectionSize, itemCount + 1))
            return ListSection(
                id: "Section \(index + 1)",
                title: showsHeaders ? "Header \(index + 1)" : nil,
                items: isReversed ? items.reversed() : items)
        }
        return isReversed ? sections.reversed() : sections
    }
}
