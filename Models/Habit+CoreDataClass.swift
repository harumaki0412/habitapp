import Foundation
import CoreData
import SwiftUI

@objc(Habit)
public class Habit: NSManagedObject {

}

extension Habit {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Habit> {
        return NSFetchRequest<Habit>(entityName: "Habit")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var colorHex: String?
    @NSManaged public var createdDate: Date?
    @NSManaged public var completions: NSSet?

    // Computed properties for safe access
    var wrappedName: String {
        name ?? "Unknown Habit"
    }

    var wrappedColorHex: String {
        colorHex ?? "#007AFF"
    }

    var wrappedCreatedDate: Date {
        createdDate ?? Date()
    }

    var wrappedID: UUID {
        id ?? UUID()
    }

    var color: Color {
        Color(hex: wrappedColorHex) ?? .blue
    }

    var completionArray: [CompletionRecord] {
        let set = completions as? Set<CompletionRecord> ?? []
        return set.sorted { $0.wrappedDate < $1.wrappedDate }
    }
}

// MARK: Generated accessors for completions
extension Habit {

    @objc(addCompletionsObject:)
    @NSManaged public func addToCompletions(_ value: CompletionRecord)

    @objc(removeCompletionsObject:)
    @NSManaged public func removeFromCompletions(_ value: CompletionRecord)

    @objc(addCompletions:)
    @NSManaged public func addToCompletions(_ values: NSSet)

    @objc(removeCompletions:)
    @NSManaged public func removeFromCompletions(_ values: NSSet)
}