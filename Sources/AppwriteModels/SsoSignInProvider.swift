import Foundation
import JSONCodable

/// SSOSignInProvider
open class SsoSignInProvider: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case name = "name"
    }

    /// Identity provider ID, passed to `account.createSSOSession`.
    public let id: String
    /// Name of the identity provider, shown on the sign-in page.
    public let name: String

    init(
        id: String,
        name: String
    ) {
        self.id = id
        self.name = name
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "name": name as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SsoSignInProvider {
        let defaults: [String: Any] = [
            "$id": "",
            "name": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return SsoSignInProvider(
            id: map["$id"] as! String,
            name: map["name"] as! String
        )
    }
}
