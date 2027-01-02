import Foundation
import JSONCodable

/// UsageApp
open class UsageApp: Codable {

    enum CodingKeys: String, CodingKey {
        case range = "range"
        case installationsTotal = "installationsTotal"
        case usersTotal = "usersTotal"
        case installations = "installations"
        case users = "users"
    }

    /// Time range of the usage stats.
    public let range: String
    /// Current number of teams that have the application installed.
    public let installationsTotal: Int
    /// Current number of users who have authorized the application.
    public let usersTotal: Int
    /// Number of installations at the end of each period.
    public let installations: [Metric]
    /// Number of authorized users at the end of each period.
    public let users: [Metric]

    init(
        range: String,
        installationsTotal: Int,
        usersTotal: Int,
        installations: [Metric],
        users: [Metric]
    ) {
        self.range = range
        self.installationsTotal = installationsTotal
        self.usersTotal = usersTotal
        self.installations = installations
        self.users = users
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.range = try container.contains(.range) ? container.decode(String.self, forKey: .range) : ""
        self.installationsTotal = try container.contains(.installationsTotal) ? container.decode(Int.self, forKey: .installationsTotal) : 0
        self.usersTotal = try container.contains(.usersTotal) ? container.decode(Int.self, forKey: .usersTotal) : 0
        self.installations = try container.contains(.installations) ? container.decode([Metric].self, forKey: .installations) : []
        self.users = try container.contains(.users) ? container.decode([Metric].self, forKey: .users) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(range, forKey: .range)
        try container.encode(installationsTotal, forKey: .installationsTotal)
        try container.encode(usersTotal, forKey: .usersTotal)
        try container.encode(installations, forKey: .installations)
        try container.encode(users, forKey: .users)
    }

    public func toMap() -> [String: Any] {
        return [
            "range": range as Any,
            "installationsTotal": installationsTotal as Any,
            "usersTotal": usersTotal as Any,
            "installations": installations.map { $0.toMap() } as Any,
            "users": users.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> UsageApp {
        let defaults: [String: Any] = [
            "range": "",
            "installationsTotal": 0,
            "usersTotal": 0,
            "installations": [Any](),
            "users": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return UsageApp(
            range: map["range"] as! String,
            installationsTotal: map["installationsTotal"] as! Int,
            usersTotal: map["usersTotal"] as! Int,
            installations: (map["installations"] as! [[String: Any]]).map { Metric.from(map: $0) },
            users: (map["users"] as! [[String: Any]]).map { Metric.from(map: $0) }
        )
    }
}
