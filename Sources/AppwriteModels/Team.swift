import Foundation
import JSONCodable

/// Team
open class Team<T: Codable>: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case name = "name"
        case total = "total"
        case prefs = "prefs"
        case ssoRequired = "ssoRequired"
        case ssoDuration = "ssoDuration"
    }

    /// Team ID.
    public let id: String
    /// Team creation date in ISO 8601 format.
    public let createdAt: String
    /// Team update date in ISO 8601 format.
    public let updatedAt: String
    /// Team name.
    public let name: String
    /// Total number of team members.
    public let total: Int
    /// Team preferences as a key-value object
    public let prefs: Preferences<T>
    /// Whether members on the team&#039;s verified domains must reach it through single sign-on. Owners are exempt and can always sign in with any method.
    public let ssoRequired: Bool
    /// How long a single sign-on session reaches the team, in seconds, before the member has to sign in through single sign-on again. Applies while `ssoRequired` is true. 0 means no limit.
    public let ssoDuration: Int

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        name: String,
        total: Int,
        prefs: Preferences<T>,
        ssoRequired: Bool,
        ssoDuration: Int
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.total = total
        self.prefs = prefs
        self.ssoRequired = ssoRequired
        self.ssoDuration = ssoDuration
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.prefs = try container.decode(Preferences<T>.self, forKey: .prefs)
        self.ssoRequired = try container.contains(.ssoRequired) ? container.decode(Bool.self, forKey: .ssoRequired) : false
        self.ssoDuration = try container.contains(.ssoDuration) ? container.decode(Int.self, forKey: .ssoDuration) : 0
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(name, forKey: .name)
        try container.encode(total, forKey: .total)
        try container.encode(prefs, forKey: .prefs)
        try container.encode(ssoRequired, forKey: .ssoRequired)
        try container.encode(ssoDuration, forKey: .ssoDuration)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "name": name as Any,
            "total": total as Any,
            "prefs": prefs.toMap() as Any,
            "ssoRequired": ssoRequired as Any,
            "ssoDuration": ssoDuration as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Team {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "name": "",
            "total": 0,
            "ssoRequired": false,
            "ssoDuration": 0,
        ]
        let map = defaults.merging(map) { _, new in new }

        return Team(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            name: map["name"] as! String,
            total: map["total"] as! Int,
            prefs: Preferences.from(map: map["prefs"] as! [String: Any]),
            ssoRequired: map["ssoRequired"] as! Bool,
            ssoDuration: map["ssoDuration"] as! Int
        )
    }
}
