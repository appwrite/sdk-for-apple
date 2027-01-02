import Foundation

public enum UsageRange: String, Codable, CustomStringConvertible {
    case twentyFourHours = "24h"
    case thirtyDays = "30d"
    case ninetyDays = "90d"

    public var description: String {
        return rawValue
    }
}
