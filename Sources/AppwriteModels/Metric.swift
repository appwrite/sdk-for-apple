import Foundation
import JSONCodable

/// Metric
open class Metric: Codable {

    enum CodingKeys: String, CodingKey {
        case value = "value"
        case date = "date"
    }

    /// The value of this metric at the timestamp.
    public let value: Int
    /// The date at which this metric was aggregated in ISO 8601 format.
    public let date: String

    init(
        value: Int,
        date: String
    ) {
        self.value = value
        self.date = date
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.value = try container.contains(.value) ? container.decode(Int.self, forKey: .value) : -1
        self.date = try container.contains(.date) ? container.decode(String.self, forKey: .date) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(value, forKey: .value)
        try container.encode(date, forKey: .date)
    }

    public func toMap() -> [String: Any] {
        return [
            "value": value as Any,
            "date": date as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Metric {
        let defaults: [String: Any] = [
            "value": -1,
            "date": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return Metric(
            value: map["value"] as! Int,
            date: map["date"] as! String
        )
    }
}
