import Foundation
import JSONCodable

/// SSO sign-in providers list
open class SsoSignInProviderList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case providers = "providers"
    }

    /// Total number of providers that matched your query.
    public let total: Int
    /// List of providers.
    public let providers: [SsoSignInProvider]

    init(
        total: Int,
        providers: [SsoSignInProvider]
    ) {
        self.total = total
        self.providers = providers
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.providers = try container.contains(.providers) ? container.decode([SsoSignInProvider].self, forKey: .providers) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(providers, forKey: .providers)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "providers": providers.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SsoSignInProviderList {
        let defaults: [String: Any] = [
            "total": 0,
            "providers": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return SsoSignInProviderList(
            total: map["total"] as! Int,
            providers: (map["providers"] as! [[String: Any]]).map { SsoSignInProvider.from(map: $0) }
        )
    }
}
