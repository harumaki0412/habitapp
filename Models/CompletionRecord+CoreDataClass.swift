import Foundation
import CoreData

@objc(CompletionRecord)
public class CompletionRecord: NSManagedObject {

}

extension CompletionRecord {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<CompletionRecord> {
        return NSFetchRequest<CompletionRecord>(entityName: "CompletionRecord")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var date: Date?
    @NSManaged public var isCompleted: Bool
    @NSManaged public var habit: Habit?

    // Computed properties for safe access
    var wrappedID: UUID {
        id ?? UUID()
    }

    var wrappedDate: Date {
        date ?? Date()
    }

    var wrappedHabit: Habit {
        habit ?? Habit()
    }
}