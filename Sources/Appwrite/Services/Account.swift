import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The Account service allows you to authenticate and manage a user account.
open class Account: Service {

    ///
    /// Get the currently logged in user.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func get<T>(
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Get the currently logged in user.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func get() async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await get(
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Use this endpoint to allow a new user to register a new account in your
    /// project. After the user registration completes successfully, you can use
    /// the
    /// [/account/verfication](https://appwrite.io/docs/references/cloud/client-web/account#createVerification)
    /// route to start verifying the user email address. To allow the new user to
    /// login to their new account, you need to create a new [account
    /// session](https://appwrite.io/docs/references/cloud/client-web/account#createEmailSession).
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - email: String
    ///   - password: String
    ///   - name: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func create<T>(
        userId: String,
        email: String,
        password: String,
        name: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "email": email,
            "password": password,
            "name": name,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Use this endpoint to allow a new user to register a new account in your
    /// project. After the user registration completes successfully, you can use
    /// the
    /// [/account/verfication](https://appwrite.io/docs/references/cloud/client-web/account#createVerification)
    /// route to start verifying the user email address. To allow the new user to
    /// login to their new account, you need to create a new [account
    /// session](https://appwrite.io/docs/references/cloud/client-web/account#createEmailSession).
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - email: String
    ///   - password: String
    ///   - name: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func create(
        userId: String,
        email: String,
        password: String,
        name: String? = nil
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await create(
            userId: userId,
            email: email,
            password: password,
            name: name,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get a list of the OAuth2 consents the current user has given to third-party
    /// apps.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Oauth2ConsentList
    ///
    open func listConsents(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.Oauth2ConsentList {
        let apiPath: String = "/account/consents"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Oauth2ConsentList = { response in
            return AppwriteModels.Oauth2ConsentList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get an OAuth2 consent the current user has given to a third-party app by
    /// its unique ID.
    ///
    /// - Parameters:
    ///   - consentId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Oauth2Consent
    ///
    open func getConsent(
        consentId: String
    ) async throws -> AppwriteModels.Oauth2Consent {
        if consentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"consentId\"")
        }

        let apiPath: String = "/account/consents/{consentId}"
            .replacingOccurrences(of: "{consentId}", with: try Client.encodePath(consentId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Oauth2Consent = { response in
            return AppwriteModels.Oauth2Consent.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete an OAuth2 consent by its unique ID. All token families issued under
    /// the consent are revoked, and the app must ask for consent again to regain
    /// access.
    ///
    /// - Parameters:
    ///   - consentId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteConsent(
        consentId: String
    ) async throws -> Any {
        if consentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"consentId\"")
        }

        let apiPath: String = "/account/consents/{consentId}"
            .replacingOccurrences(of: "{consentId}", with: try Client.encodePath(consentId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of the token families issued under an OAuth2 consent. Each entry
    /// represents one authorized device or session; the token secrets themselves
    /// are never returned.
    ///
    /// - Parameters:
    ///   - consentId: String
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Oauth2ConsentTokenList
    ///
    open func listConsentTokens(
        consentId: String,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.Oauth2ConsentTokenList {
        if consentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"consentId\"")
        }

        let apiPath: String = "/account/consents/{consentId}/tokens"
            .replacingOccurrences(of: "{consentId}", with: try Client.encodePath(consentId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Oauth2ConsentTokenList = { response in
            return AppwriteModels.Oauth2ConsentTokenList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a token family issued under an OAuth2 consent by its unique ID. The
    /// token secrets themselves are never returned.
    ///
    /// - Parameters:
    ///   - consentId: String
    ///   - tokenId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Oauth2ConsentToken
    ///
    open func getConsentToken(
        consentId: String,
        tokenId: String
    ) async throws -> AppwriteModels.Oauth2ConsentToken {
        if consentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"consentId\"")
        }
        if tokenId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tokenId\"")
        }

        let apiPath: String = "/account/consents/{consentId}/tokens/{tokenId}"
            .replacingOccurrences(of: "{consentId}", with: try Client.encodePath(consentId))
            .replacingOccurrences(of: "{tokenId}", with: try Client.encodePath(tokenId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Oauth2ConsentToken = { response in
            return AppwriteModels.Oauth2ConsentToken.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a token family issued under an OAuth2 consent by its unique ID. The
    /// access and refresh tokens of the family stop working immediately; other
    /// token families and the consent itself are unaffected.
    ///
    /// - Parameters:
    ///   - consentId: String
    ///   - tokenId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteConsentToken(
        consentId: String,
        tokenId: String
    ) async throws -> Any {
        if consentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"consentId\"")
        }
        if tokenId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tokenId\"")
        }

        let apiPath: String = "/account/consents/{consentId}/tokens/{tokenId}"
            .replacingOccurrences(of: "{consentId}", with: try Client.encodePath(consentId))
            .replacingOccurrences(of: "{tokenId}", with: try Client.encodePath(tokenId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Create an account switching device. A device is a container, scoped to one
    /// browser or app install, that holds multiple sessions and tracks which one
    /// is active. Once a device exists, session creation endpoints attach the new
    /// session to it automatically, so a single browser can stay signed in to
    /// several accounts and switch between them. A device holds at most one
    /// session per user: signing in again as a user it already holds replaces that
    /// user's session. The device lives as long as its newest session.
    ///
    /// The device secret is returned in a cookie. Run this on app start: if the
    /// browser already has a valid device, the existing one is returned with the
    /// same status code instead of an error, so it is always safe to call.
    ///
    /// Every session that joins the device rotates the device secret and re-issues
    /// the cookie, so an earlier copy of the secret stops working. A client that
    /// keeps the secret itself, rather than relying on the cookie, must replace it
    /// from each session response.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Device
    ///
    open func createDevice() async throws -> AppwriteModels.Device {
        let apiPath: String = "/account/devices"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Device = { response in
            return AppwriteModels.Device.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get the account switching device for the current browser, including every
    /// session it holds, the name of the user each session belongs to, and the ID
    /// of the active session. Use the string 'current' to reference the current
    /// browser's device.
    ///
    /// - Parameters:
    ///   - deviceId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Device
    ///
    open func getDevice(
        deviceId: String
    ) async throws -> AppwriteModels.Device {
        if deviceId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"deviceId\"")
        }

        let apiPath: String = "/account/devices/{deviceId}"
            .replacingOccurrences(of: "{deviceId}", with: try Client.encodePath(deviceId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Device = { response in
            return AppwriteModels.Device.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete the account switching device for the current browser. Every session
    /// the device holds is signed out, each firing its own session delete event,
    /// the device is removed, and both the device and session cookies are cleared.
    /// Use the string 'current' to reference the current browser's device.
    ///
    /// - Parameters:
    ///   - deviceId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteDevice(
        deviceId: String
    ) async throws -> Any {
        if deviceId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"deviceId\"")
        }

        let apiPath: String = "/account/devices/{deviceId}"
            .replacingOccurrences(of: "{deviceId}", with: try Client.encodePath(deviceId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Switch the active account on an account switching device to one of the
    /// sessions it holds. The chosen session becomes active and its secret is
    /// written to the browser's session cookie, so subsequent requests
    /// authenticate as that account. Use the string 'current' to reference the
    /// current browser's device.
    ///
    /// Switching rotates the chosen session's secret. Any other holder of that
    /// session, such as a copy kept elsewhere, stops working, so a session should
    /// not be shared across devices.
    ///
    /// - Parameters:
    ///   - deviceId: String
    ///   - sessionId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func updateDeviceSession(
        deviceId: String,
        sessionId: String
    ) async throws -> AppwriteModels.Session {
        if deviceId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"deviceId\"")
        }

        let apiPath: String = "/account/devices/{deviceId}/session"
            .replacingOccurrences(of: "{deviceId}", with: try Client.encodePath(deviceId))

        let apiParams: [String: Any?] = [
            "sessionId": sessionId
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update currently logged in user account email address. After changing user
    /// address, the user confirmation status will get reset. A new confirmation
    /// email is not sent automatically however you can use the send confirmation
    /// email endpoint again to send the confirmation email. For security measures,
    /// user password is required to complete this request.
    /// This endpoint can also be used to convert an anonymous account to a normal
    /// one, by passing an email address and a new password.
    ///
    /// - Parameters:
    ///   - email: String
    ///   - password: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateEmail<T>(
        email: String,
        password: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/email"

        let apiParams: [String: Any?] = [
            "email": email,
            "password": password,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update currently logged in user account email address. After changing user
    /// address, the user confirmation status will get reset. A new confirmation
    /// email is not sent automatically however you can use the send confirmation
    /// email endpoint again to send the confirmation email. For security measures,
    /// user password is required to complete this request.
    /// This endpoint can also be used to convert an anonymous account to a normal
    /// one, by passing an email address and a new password.
    ///
    /// - Parameters:
    ///   - email: String
    ///   - password: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateEmail(
        email: String,
        password: String
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updateEmail(
            email: email,
            password: password,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get the list of identities for the currently logged in user.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.IdentityList
    ///
    open func listIdentities(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.IdentityList {
        let apiPath: String = "/account/identities"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.IdentityList = { response in
            return AppwriteModels.IdentityList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete an identity by its unique ID.
    ///
    /// - Parameters:
    ///   - identityId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteIdentity(
        identityId: String
    ) async throws -> Any {
        if identityId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"identityId\"")
        }

        let apiPath: String = "/account/identities/{identityId}"
            .replacingOccurrences(of: "{identityId}", with: try Client.encodePath(identityId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Use this endpoint to create a JSON Web Token. You can use the resulting JWT
    /// to authenticate on behalf of the current user when working with the
    /// Appwrite server-side API and SDKs. The JWT secret is valid for 15 minutes
    /// from its creation and will be invalid if the user will logout in that time
    /// frame.
    ///
    /// - Parameters:
    ///   - duration: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Jwt
    ///
    open func createJWT(
        duration: Int? = nil
    ) async throws -> AppwriteModels.Jwt {
        let apiPath: String = "/account/jwts"

        let apiParams: [String: Any?] = [
            "duration": duration
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Jwt = { response in
            return AppwriteModels.Jwt.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get the team memberships of the currently logged in user.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MembershipList
    ///
    open func listMemberships(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.MembershipList {
        let apiPath: String = "/account/memberships"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MembershipList = { response in
            return AppwriteModels.MembershipList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Enable or disable MFA on an account.
    ///
    /// - Parameters:
    ///   - mfa: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateMFA<T>(
        mfa: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/mfa"

        let apiParams: [String: Any?] = [
            "mfa": mfa
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Enable or disable MFA on an account.
    ///
    /// - Parameters:
    ///   - mfa: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateMFA(
        mfa: Bool
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updateMFA(
            mfa: mfa,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Add an authenticator app to be used as an MFA factor. Verify the
    /// authenticator using the [verify
    /// authenticator](/docs/references/cloud/client-web/account#updateMfaAuthenticator)
    /// method.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaType
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.createMFAAuthenticator` instead.")
    open func createMfaAuthenticator(
        type: AppwriteEnums.AuthenticatorType
    ) async throws -> AppwriteModels.MfaType {
        let apiPath: String = "/account/mfa/authenticators/{type}"
            .replacingOccurrences(of: "{type}", with: try Client.encodePath(type.rawValue))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaType = { response in
            return AppwriteModels.MfaType.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Add an authenticator app to be used as an MFA factor. Verify the
    /// authenticator using the [verify
    /// authenticator](/docs/references/cloud/client-web/account#updateMfaAuthenticator)
    /// method.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaType
    ///
    open func createMFAAuthenticator(
        type: AppwriteEnums.AuthenticatorType
    ) async throws -> AppwriteModels.MfaType {
        let apiPath: String = "/account/mfa/authenticators/{type}"
            .replacingOccurrences(of: "{type}", with: try Client.encodePath(type.rawValue))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaType = { response in
            return AppwriteModels.MfaType.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Verify an authenticator app after adding it using the [add
    /// authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
    /// method.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.updateMFAAuthenticator` instead.")
    open func updateMfaAuthenticator<T>(
        type: AppwriteEnums.AuthenticatorType,
        otp: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/mfa/authenticators/{type}"
            .replacingOccurrences(of: "{type}", with: try Client.encodePath(type.rawValue))

        let apiParams: [String: Any?] = [
            "otp": otp
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Verify an authenticator app after adding it using the [add
    /// authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
    /// method.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.updateMFAAuthenticator` instead.")
    open func updateMfaAuthenticator(
        type: AppwriteEnums.AuthenticatorType,
        otp: String
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updateMfaAuthenticator(
            type: type,
            otp: otp,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Verify an authenticator app after adding it using the [add
    /// authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
    /// method.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateMFAAuthenticator<T>(
        type: AppwriteEnums.AuthenticatorType,
        otp: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/mfa/authenticators/{type}"
            .replacingOccurrences(of: "{type}", with: try Client.encodePath(type.rawValue))

        let apiParams: [String: Any?] = [
            "otp": otp
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Verify an authenticator app after adding it using the [add
    /// authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
    /// method.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateMFAAuthenticator(
        type: AppwriteEnums.AuthenticatorType,
        otp: String
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updateMFAAuthenticator(
            type: type,
            otp: otp,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Delete an authenticator for a user by ID.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.deleteMFAAuthenticator` instead.")
    open func deleteMfaAuthenticator(
        type: AppwriteEnums.AuthenticatorType
    ) async throws -> Any {
        let apiPath: String = "/account/mfa/authenticators/{type}"
            .replacingOccurrences(of: "{type}", with: try Client.encodePath(type.rawValue))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Delete an authenticator for a user by ID.
    ///
    /// - Parameters:
    ///   - type: AppwriteEnums.AuthenticatorType
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteMFAAuthenticator(
        type: AppwriteEnums.AuthenticatorType
    ) async throws -> Any {
        let apiPath: String = "/account/mfa/authenticators/{type}"
            .replacingOccurrences(of: "{type}", with: try Client.encodePath(type.rawValue))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Begin the process of MFA verification after sign-in. Finish the flow with
    /// [updateMfaChallenge](/docs/references/cloud/client-web/account#updateMfaChallenge)
    /// method.
    ///
    /// - Parameters:
    ///   - factor: AppwriteEnums.AuthenticationFactor
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaChallenge
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.createMFAChallenge` instead.")
    open func createMfaChallenge(
        factor: AppwriteEnums.AuthenticationFactor
    ) async throws -> AppwriteModels.MfaChallenge {
        let apiPath: String = "/account/mfa/challenges"

        let apiParams: [String: Any?] = [
            "factor": factor.rawValue
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaChallenge = { response in
            return AppwriteModels.MfaChallenge.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Begin the process of MFA verification after sign-in. Finish the flow with
    /// [updateMfaChallenge](/docs/references/cloud/client-web/account#updateMfaChallenge)
    /// method.
    ///
    /// - Parameters:
    ///   - factor: AppwriteEnums.AuthenticationFactor
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaChallenge
    ///
    open func createMFAChallenge(
        factor: AppwriteEnums.AuthenticationFactor
    ) async throws -> AppwriteModels.MfaChallenge {
        let apiPath: String = "/account/mfa/challenges"

        let apiParams: [String: Any?] = [
            "factor": factor.rawValue
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaChallenge = { response in
            return AppwriteModels.MfaChallenge.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Complete the MFA challenge by providing the one-time password. Finish the
    /// process of MFA verification by providing the one-time password. To begin
    /// the flow, use
    /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
    /// method.
    ///
    /// - Parameters:
    ///   - challengeId: String
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.updateMFAChallenge` instead.")
    open func updateMfaChallenge(
        challengeId: String,
        otp: String
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/mfa/challenges"

        let apiParams: [String: Any?] = [
            "challengeId": challengeId,
            "otp": otp,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Complete the MFA challenge by providing the one-time password. Finish the
    /// process of MFA verification by providing the one-time password. To begin
    /// the flow, use
    /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
    /// method.
    ///
    /// - Parameters:
    ///   - challengeId: String
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func updateMFAChallenge(
        challengeId: String,
        otp: String
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/mfa/challenges"

        let apiParams: [String: Any?] = [
            "challengeId": challengeId,
            "otp": otp,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// List the factors available on the account to be used as a MFA challange.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaFactors
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.listMFAFactors` instead.")
    open func listMfaFactors() async throws -> AppwriteModels.MfaFactors {
        let apiPath: String = "/account/mfa/factors"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaFactors = { response in
            return AppwriteModels.MfaFactors.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// List the factors available on the account to be used as a MFA challange.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaFactors
    ///
    open func listMFAFactors() async throws -> AppwriteModels.MfaFactors {
        let apiPath: String = "/account/mfa/factors"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaFactors = { response in
            return AppwriteModels.MfaFactors.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get recovery codes that can be used as backup for MFA flow. Before getting
    /// codes, they must be generated using
    /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
    /// method. An OTP challenge is required to read recovery codes.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaRecoveryCodes
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.getMFARecoveryCodes` instead.")
    open func getMfaRecoveryCodes() async throws -> AppwriteModels.MfaRecoveryCodes {
        let apiPath: String = "/account/mfa/recovery-codes"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaRecoveryCodes = { response in
            return AppwriteModels.MfaRecoveryCodes.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get recovery codes that can be used as backup for MFA flow. Before getting
    /// codes, they must be generated using
    /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
    /// method. An OTP challenge is required to read recovery codes.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaRecoveryCodes
    ///
    open func getMFARecoveryCodes() async throws -> AppwriteModels.MfaRecoveryCodes {
        let apiPath: String = "/account/mfa/recovery-codes"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaRecoveryCodes = { response in
            return AppwriteModels.MfaRecoveryCodes.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Generate recovery codes as backup for MFA flow. It's recommended to
    /// generate and show then immediately after user successfully adds their
    /// authehticator. Recovery codes can be used as a MFA verification type in
    /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
    /// method.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaRecoveryCodes
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.createMFARecoveryCodes` instead.")
    open func createMfaRecoveryCodes() async throws -> AppwriteModels.MfaRecoveryCodes {
        let apiPath: String = "/account/mfa/recovery-codes"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaRecoveryCodes = { response in
            return AppwriteModels.MfaRecoveryCodes.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Generate recovery codes as backup for MFA flow. It's recommended to
    /// generate and show then immediately after user successfully adds their
    /// authehticator. Recovery codes can be used as a MFA verification type in
    /// [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
    /// method.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaRecoveryCodes
    ///
    open func createMFARecoveryCodes() async throws -> AppwriteModels.MfaRecoveryCodes {
        let apiPath: String = "/account/mfa/recovery-codes"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaRecoveryCodes = { response in
            return AppwriteModels.MfaRecoveryCodes.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Regenerate recovery codes that can be used as backup for MFA flow. Before
    /// regenerating codes, they must be first generated using
    /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
    /// method. An OTP challenge is required to regenreate recovery codes.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaRecoveryCodes
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.updateMFARecoveryCodes` instead.")
    open func updateMfaRecoveryCodes() async throws -> AppwriteModels.MfaRecoveryCodes {
        let apiPath: String = "/account/mfa/recovery-codes"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaRecoveryCodes = { response in
            return AppwriteModels.MfaRecoveryCodes.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Regenerate recovery codes that can be used as backup for MFA flow. Before
    /// regenerating codes, they must be first generated using
    /// [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
    /// method. An OTP challenge is required to regenreate recovery codes.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MfaRecoveryCodes
    ///
    open func updateMFARecoveryCodes() async throws -> AppwriteModels.MfaRecoveryCodes {
        let apiPath: String = "/account/mfa/recovery-codes"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MfaRecoveryCodes = { response in
            return AppwriteModels.MfaRecoveryCodes.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update currently logged in user account name.
    ///
    /// - Parameters:
    ///   - name: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateName<T>(
        name: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/name"

        let apiParams: [String: Any?] = [
            "name": name
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update currently logged in user account name.
    ///
    /// - Parameters:
    ///   - name: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateName(
        name: String
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updateName(
            name: name,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get the list of verified passkeys registered by the currently logged in
    /// user.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PasskeyList
    ///
    open func listPasskeys(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.PasskeyList {
        let apiPath: String = "/account/passkeys"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PasskeyList = { response in
            return AppwriteModels.PasskeyList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Start registering a passkey for the currently logged in user. The session
    /// must have signed in or completed an MFA challenge within the last 10
    /// minutes. Pass the returned `publicKey` options to
    /// `navigator.credentials.create()`, then complete the registration with
    /// [Update passkey
    /// verification](/docs/references/cloud/client-web/account#updatePasskeyVerification).
    /// The passkey stays pending until verified, and the challenge expires after 5
    /// minutes.
    ///
    /// - Parameters:
    ///   - passkeyId: String (optional)
    ///   - name: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PasskeyChallenge
    ///
    open func createPasskey(
        passkeyId: String? = nil,
        name: String? = nil
    ) async throws -> AppwriteModels.PasskeyChallenge {
        let apiPath: String = "/account/passkeys"

        let apiParams: [String: Any?] = [
            "passkeyId": passkeyId,
            "name": name,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PasskeyChallenge = { response in
            return AppwriteModels.PasskeyChallenge.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a verified passkey of the currently logged in user by its unique ID.
    ///
    /// - Parameters:
    ///   - passkeyId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Passkey
    ///
    open func getPasskey(
        passkeyId: String
    ) async throws -> AppwriteModels.Passkey {
        if passkeyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"passkeyId\"")
        }

        let apiPath: String = "/account/passkeys/{passkeyId}"
            .replacingOccurrences(of: "{passkeyId}", with: try Client.encodePath(passkeyId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Passkey = { response in
            return AppwriteModels.Passkey.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Rename a passkey of the currently logged in user.
    ///
    /// - Parameters:
    ///   - passkeyId: String
    ///   - name: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Passkey
    ///
    open func updatePasskey(
        passkeyId: String,
        name: String
    ) async throws -> AppwriteModels.Passkey {
        if passkeyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"passkeyId\"")
        }

        let apiPath: String = "/account/passkeys/{passkeyId}"
            .replacingOccurrences(of: "{passkeyId}", with: try Client.encodePath(passkeyId))

        let apiParams: [String: Any?] = [
            "name": name
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Passkey = { response in
            return AppwriteModels.Passkey.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a passkey from the currently logged in user. The passkey can no
    /// longer be used to sign in, although it may remain stored on the user's
    /// device. The session must have signed in or completed an MFA challenge
    /// within the last 10 minutes.
    ///
    /// - Parameters:
    ///   - passkeyId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deletePasskey(
        passkeyId: String
    ) async throws -> Any {
        if passkeyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"passkeyId\"")
        }

        let apiPath: String = "/account/passkeys/{passkeyId}"
            .replacingOccurrences(of: "{passkeyId}", with: try Client.encodePath(passkeyId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Complete a passkey registration started with [Create
    /// passkey](/docs/references/cloud/client-web/account#createPasskey). Pass the
    /// JSON form of the credential returned by `navigator.credentials.create()`,
    /// for example `credential.toJSON()`. Each registration can be verified once;
    /// a failed attempt requires starting it again.
    ///
    /// - Parameters:
    ///   - passkeyId: String
    ///   - credential: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Passkey
    ///
    open func updatePasskeyVerification(
        passkeyId: String,
        credential: Any
    ) async throws -> AppwriteModels.Passkey {
        if passkeyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"passkeyId\"")
        }

        let apiPath: String = "/account/passkeys/{passkeyId}/verification"
            .replacingOccurrences(of: "{passkeyId}", with: try Client.encodePath(passkeyId))

        let apiParams: [String: Any?] = [
            "credential": credential
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Passkey = { response in
            return AppwriteModels.Passkey.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update currently logged in user password. For validation, user is required
    /// to pass in the new password, and the old password. For users created with
    /// OAuth, Team Invites and Magic URL, oldPassword is optional.
    ///
    /// - Parameters:
    ///   - password: String
    ///   - oldPassword: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updatePassword<T>(
        password: String,
        oldPassword: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/password"

        let apiParams: [String: Any?] = [
            "password": password,
            "oldPassword": oldPassword,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update currently logged in user password. For validation, user is required
    /// to pass in the new password, and the old password. For users created with
    /// OAuth, Team Invites and Magic URL, oldPassword is optional.
    ///
    /// - Parameters:
    ///   - password: String
    ///   - oldPassword: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updatePassword(
        password: String,
        oldPassword: String? = nil
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updatePassword(
            password: password,
            oldPassword: oldPassword,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the currently logged in user's phone number. After updating the
    /// phone number, the phone verification status will be reset. A confirmation
    /// SMS is not sent automatically, however you can use the [POST
    /// /account/verification/phone](https://appwrite.io/docs/references/cloud/client-web/account#createPhoneVerification)
    /// endpoint to send a confirmation SMS.
    ///
    /// - Parameters:
    ///   - phone: String
    ///   - password: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updatePhone<T>(
        phone: String,
        password: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/phone"

        let apiParams: [String: Any?] = [
            "phone": phone,
            "password": password,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the currently logged in user's phone number. After updating the
    /// phone number, the phone verification status will be reset. A confirmation
    /// SMS is not sent automatically, however you can use the [POST
    /// /account/verification/phone](https://appwrite.io/docs/references/cloud/client-web/account#createPhoneVerification)
    /// endpoint to send a confirmation SMS.
    ///
    /// - Parameters:
    ///   - phone: String
    ///   - password: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updatePhone(
        phone: String,
        password: String
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updatePhone(
            phone: phone,
            password: password,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get the preferences as a key-value object for the currently logged in user.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func getPrefs<T>(
        nestedType: T.Type
    ) async throws -> AppwriteModels.Preferences<T> {
        let apiPath: String = "/account/prefs"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Preferences<T> = { response in
            return AppwriteModels.Preferences.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Get the preferences as a key-value object for the currently logged in user.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func getPrefs() async throws -> AppwriteModels.Preferences<[String: AnyCodable]> {
        return try await getPrefs(
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update currently logged in user account preferences. The object you pass is
    /// stored as is, and replaces any previous value. The maximum allowed prefs
    /// size is 64kB and throws error if exceeded.
    ///
    /// - Parameters:
    ///   - prefs: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updatePrefs<T>(
        prefs: Any,
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/prefs"

        let apiParams: [String: Any?] = [
            "prefs": prefs
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update currently logged in user account preferences. The object you pass is
    /// stored as is, and replaces any previous value. The maximum allowed prefs
    /// size is 64kB and throws error if exceeded.
    ///
    /// - Parameters:
    ///   - prefs: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updatePrefs(
        prefs: Any
    ) async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updatePrefs(
            prefs: prefs,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Sends the user an email with a temporary secret key for password reset.
    /// When the user clicks the confirmation link he is redirected back to your
    /// app password reset URL with the secret key and email address values
    /// attached to the URL query string. Use the query string params to submit a
    /// request to the [PUT
    /// /account/recovery](https://appwrite.io/docs/references/cloud/client-web/account#updateRecovery)
    /// endpoint to complete the process. The verification link sent to the user's
    /// email address is valid for 1 hour.
    ///
    /// - Parameters:
    ///   - email: String
    ///   - url: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createRecovery(
        email: String,
        url: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/recovery"

        let apiParams: [String: Any?] = [
            "email": email,
            "url": url,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to complete the user account password reset. Both the
    /// **userId** and **secret** arguments will be passed as query parameters to
    /// the redirect URL you have provided when sending your request to the [POST
    /// /account/recovery](https://appwrite.io/docs/references/cloud/client-web/account#createRecovery)
    /// endpoint.
    ///
    /// Please note that in order to avoid a [Redirect
    /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md)
    /// the only valid redirect URLs are the ones from domains you have set when
    /// adding your platforms in the console interface.
    ///
    /// The new password must satisfy the project's enabled password policies,
    /// including custom deny lists. Dictionary entries match the entire password
    /// case-sensitively; personal-data terms match substrings case-insensitively.
    /// Personal-data validation runs after token verification against the
    /// recovered user's ID, name, email, and phone, closing the previous recovery
    /// gap for profile-based checks. A rejected password leaves the existing
    /// credentials unchanged and the recovery token usable.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    ///   - password: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func updateRecovery(
        userId: String,
        secret: String,
        password: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/recovery"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
            "password": password,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to send a 6-digit password recovery code to the user's
    /// email address. Unlike
    /// [createRecovery](https://appwrite.io/docs/references/cloud/client-web/account#createRecovery),
    /// this method requires no redirect URL, which makes it suitable for mobile
    /// and desktop apps that cannot host a recovery page. Learn more about how to
    /// [complete the recovery
    /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateRecoveryOTP).
    /// The code sent to the user's email address is valid for 15 minutes.
    ///
    /// Enable the **phrase** parameter to include a randomly generated security
    /// phrase in both the email and the response. Showing that phrase in your app
    /// lets the user confirm the email genuinely came from your request, which
    /// helps protect against phishing.
    ///
    /// - Parameters:
    ///   - email: String
    ///   - phrase: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createRecoveryOTP(
        email: String,
        phrase: Bool? = nil
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/recovery/otp"

        let apiParams: [String: Any?] = [
            "email": email,
            "phrase": phrase,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to complete the user password recovery process using the
    /// 6-digit code that was emailed by
    /// [createRecoveryOTP](https://appwrite.io/docs/references/cloud/client-web/account#createRecoveryOTP).
    /// Pass the token's `$id` that createRecoveryOTP returned as **tokenId**,
    /// along with the **secret** code from the email and the new **password** to
    /// set. If confirmed, this route will return a 200 status code, the code is
    /// consumed and the user's password is updated.
    ///
    /// The new password must satisfy the project's enabled password policies,
    /// including custom deny lists. Dictionary entries match the entire password
    /// case-sensitively; personal-data terms match substrings case-insensitively.
    /// Personal-data validation runs after token verification against the
    /// recovered user's ID, name, email, and phone, closing the previous recovery
    /// gap for profile-based checks. A rejected password leaves the existing
    /// credentials unchanged and the recovery token usable.
    ///
    /// - Parameters:
    ///   - tokenId: String
    ///   - secret: String
    ///   - password: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func updateRecoveryOTP(
        tokenId: String,
        secret: String,
        password: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/recovery/otp"

        let apiParams: [String: Any?] = [
            "tokenId": tokenId,
            "secret": secret,
            "password": password,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get the list of active sessions across different devices for the currently
    /// logged in user.
    ///
    /// - Parameters:
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SessionList
    ///
    open func listSessions(
        total: Bool? = nil
    ) async throws -> AppwriteModels.SessionList {
        let apiPath: String = "/account/sessions"

        let apiParams: [String: Any?] = [
            "total": total
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SessionList = { response in
            return AppwriteModels.SessionList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete all sessions from the user account and remove any sessions cookies
    /// from the end client. Pass `current` as false to keep the session making the
    /// request and sign out of every other session.
    ///
    /// - Parameters:
    ///   - current: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteSessions(
        current: Bool? = nil
    ) async throws -> Any {
        let apiPath: String = "/account/sessions"

        let apiParams: [String: Any?] = [
            "current": current
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Use this endpoint to allow a new user to register an anonymous account in
    /// your project. This route will also create a new session for the user. To
    /// allow the new user to convert an anonymous account to a normal account, you
    /// need to update its [email and
    /// password](https://appwrite.io/docs/references/cloud/client-web/account#updateEmail)
    /// or create an [OAuth2
    /// session](https://appwrite.io/docs/references/cloud/client-web/account#CreateOAuth2Session).
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func createAnonymousSession() async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/anonymous"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Allow the user to login into their account by providing a valid email and
    /// password combination. This route will create a new session for the user.
    /// Use the optional `duration` parameter to create a shorter session, for
    /// example when the user doesn't choose "remember me". It must be at least 60
    /// seconds and cannot exceed the project maximum session length.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - email: String
    ///   - password: String
    ///   - duration: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func createEmailPasswordSession(
        email: String,
        password: String,
        duration: Int? = nil
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/email"

        let apiParams: [String: Any?] = [
            "email": email,
            "password": password,
            "duration": duration,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Allow the user to login to their account using an OpenID Connect ID token
    /// obtained natively from the OAuth2 provider, for example via Google
    /// Credential Manager on Android or Sign in with Apple on iOS. No browser or
    /// redirect is involved: the ID token is verified against the provider's
    /// published signing keys and a session is created in a single request.
    ///
    /// Native sign-in is switched on per provider with its nativeEnabled setting.
    /// It is independent of the browser-based flow's enabled setting, which has no
    /// effect on this endpoint. The token's audience must match the provider's
    /// configured client ID or one of its native client IDs; tokens issued for any
    /// other client ID are rejected. For Sign in with Apple, register your app's
    /// bundle ID as a native client ID. For Google, the web client ID used by
    /// Credential Manager is usually the configured client ID; add your Android
    /// and iOS client IDs as native client IDs if your app requests tokens for
    /// them.
    ///
    /// Pass the raw nonce used when requesting the ID token so it can be validated
    /// against the token's nonce claim. When signing in with Apple, the nonce is
    /// required: hash it with SHA-256 before passing it to the Apple SDK, and send
    /// the raw value here - Apple tokens requested without a nonce are rejected.
    /// For Google the nonce is optional: it is validated whenever the token
    /// carries one, and ignored when the provider issued the token without one.
    /// Apple only returns the user's name on the first authorization, and never
    /// inside the ID token - capture it on the client and pass it via the name
    /// parameter.
    ///
    /// If there is already an active session, the new session will be attached to
    /// the logged-in account. If there are no active sessions, the server will
    /// attempt to look for a user with the same email address as the verified
    /// email received from the provider and attach the new session to the existing
    /// user. If no matching user is found - the server will create a new user.
    ///
    /// This flow does not return provider refresh tokens. You may pass an access
    /// token the provider handed your client, along with its lifetime, to store it
    /// on the session - but Appwrite cannot renew it once it expires. If your app
    /// needs long-lived access to provider APIs, use the browser-based OAuth2 flow
    /// instead.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - provider: AppwriteEnums.IdTokenProvider
    ///   - idToken: String
    ///   - nonce: String (optional)
    ///   - accessToken: String (optional)
    ///   - accessTokenExpiry: Int (optional)
    ///   - name: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func createIdTokenSession(
        provider: AppwriteEnums.IdTokenProvider,
        idToken: String,
        nonce: String? = nil,
        accessToken: String? = nil,
        accessTokenExpiry: Int? = nil,
        name: String? = nil
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/id-token"

        let apiParams: [String: Any?] = [
            "provider": provider.rawValue,
            "idToken": idToken,
            "nonce": nonce,
            "accessToken": accessToken,
            "accessTokenExpiry": accessTokenExpiry,
            "name": name,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Allow the user to login into their account by providing the username and
    /// password they use in the project's LDAP directory. The directory verifies
    /// the password; on the first sign-in an account is created from the directory
    /// entry, and on later sign-ins the name, email and phone follow the
    /// directory. This endpoint requires LDAP to be configured and enabled for the
    /// project. A user is limited to 10 active sessions at a time by default.
    /// [Learn more about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - username: String
    ///   - password: String
    ///   - duration: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func createLDAPSession(
        username: String,
        password: String,
        duration: Int? = nil
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/ldap"

        let apiParams: [String: Any?] = [
            "username": username,
            "password": password,
            "duration": duration,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to create a session from token. Provide the **userId**
    /// and **secret** parameters from the successful response of authentication
    /// flows initiated by token creation. For example, magic URL and phone login.
    /// The **userId** can be the account's ID, or the `$id` of the token a token
    /// creation method returned. A secret only works with its own token, or with
    /// the account's ID.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.6.0. Please use `Account.createSession` instead.")
    open func updateMagicURLSession(
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/magic-url"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Allow the user to login to their account using the OAuth2 provider of their
    /// choice. Each OAuth2 provider should be enabled from the Appwrite console
    /// first. Use the success and failure arguments to provide a redirect URL's
    /// back to your app when login is completed.
    ///
    /// If there is already an active session, the new session will be attached to
    /// the logged-in account. If there are no active sessions, the server will
    /// attempt to look for a user with the same email address as the email
    /// received from the OAuth2 provider and attach the new session to the
    /// existing user. If no matching user is found - the server will create a new
    /// user.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - provider: AppwriteEnums.OAuthProvider
    ///   - success: String (optional)
    ///   - failure: String (optional)
    ///   - scopes: [String] (optional)
    ///   - state: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Bool
    ///
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    open func createOAuth2Session(
        provider: AppwriteEnums.OAuthProvider,
        success: String? = nil,
        failure: String? = nil,
        scopes: [String]? = nil,
        state: String? = nil
    ) async throws -> Bool {
        let apiPath: String = "/account/sessions/oauth2/{provider}"
            .replacingOccurrences(of: "{provider}", with: try Client.encodePath(provider.rawValue))

        let apiParams: [String: Any?] = [
            "success": success,
            "failure": failure,
            "scopes": scopes,
            "state": state,
            "project": client.config["project"],
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "text/html",
        ]

        // Both flows sign in through a token, so the success URL can be any scheme the app handles
        let callback = (apiParams["success"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "appwrite-callback-\(client.config["project"] ?? "")://"
        var authParams = apiParams
        authParams["success"] = callback
        authParams["failure"] = callback
        if let environment = client.config["environment"], !environment.isEmpty {
            authParams["environment"] = environment
        }
        let query = "?\(client.parametersToQueryString(params: authParams))"
        let url = URL(string: client.endPoint + apiPath.replacingOccurrences(of: "/account/sessions/oauth2/", with: "/account/tokens/oauth2/") + query)!
        let callbackScheme = String(callback.prefix { $0 != ":" })

        let result: String = try await withCheckedThrowingContinuation { continuation in
            /// main thread for PresentationContextProvider
            DispatchQueue.main.async {
                WebAuthComponent.authenticate(url: url, callbackScheme: callbackScheme) { result in
                    continuation.resume(with: result)
                }
            }
        }

        // The server encodes spaces as plus signs, which URLComponents keeps
        var components = URLComponents(string: result)
        let decodable = components?.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%20")
        components?.percentEncodedQuery = decodable
        let items = components?.queryItems ?? []
        guard let tokenId = items.first(where: { $0.name == "tokenId" })?.value,
            let secret = items.first(where: { $0.name == "secret" })?.value
        else {
            let error = items.first(where: { $0.name == "error" })?.value ?? ""
            let parsed = (try? JSONSerialization.jsonObject(with: Data(error.utf8))) as? [String: Any]
            throw AppwriteError(
                message: parsed?["message"] as? String ?? (error.isEmpty ? "Invalid OAuth2 Response. Token ID and Secret not available." : error),
                code: parsed?["code"] as? Int,
                type: parsed?["type"] as? String,
                response: error
            )
        }

        let _: Any = try await client.call(
            method: "POST",
            path: "/account/sessions/token",
            headers: [
                "X-Appwrite-Project": client.config["project"] ?? "",
                "content-type": "application/json",
                // The server refuses to create a session while one is active; the new one replaces it
                "Authorization": "",
                "Cookie": "",
                "X-Appwrite-Session": "",
                "X-Appwrite-JWT": "",
            ],
            params: ["tokenId": tokenId, "secret": secret]
        )

        return true

    }
    ///
    /// Use this endpoint to create a session from token. Provide the **userId**
    /// and **secret** parameters from the successful response of authentication
    /// flows initiated by token creation. For example, magic URL and phone login.
    /// The **userId** can be the account's ID, or the `$id` of the token a token
    /// creation method returned. A secret only works with its own token, or with
    /// the account's ID.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.6.0. Please use `Account.createSession` instead.")
    open func updatePhoneSession(
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/phone"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Sign in through one of a team's identity providers, as listed by
    /// `listSSOProviders` for the user's email. The user is redirected to the
    /// identity provider and back to the success or failure URL, as with an OAuth2
    /// session, and joins the team with the identity provider's roles. In the
    /// Console the team is an organization.
    ///
    /// - Parameters:
    ///   - providerId: String
    ///   - success: String (optional)
    ///   - failure: String (optional)
    ///   - state: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Bool
    ///
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    open func createSSOSession(
        providerId: String,
        success: String? = nil,
        failure: String? = nil,
        state: String? = nil
    ) async throws -> Bool {
        let apiPath: String = "/account/sessions/sso"

        let apiParams: [String: Any?] = [
            "providerId": providerId,
            "success": success,
            "failure": failure,
            "state": state,
            "project": client.config["project"],
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "text/html",
        ]

        // Both flows sign in through a token, so the success URL can be any scheme the app handles
        let callback = (apiParams["success"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "appwrite-callback-\(client.config["project"] ?? "")://"
        var authParams = apiParams
        authParams["success"] = callback
        authParams["failure"] = callback
        if let environment = client.config["environment"], !environment.isEmpty {
            authParams["environment"] = environment
        }
        let query = "?\(client.parametersToQueryString(params: authParams))"
        let url = URL(string: client.endPoint + apiPath.replacingOccurrences(of: "/account/sessions/", with: "/account/tokens/") + query)!
        let callbackScheme = String(callback.prefix { $0 != ":" })

        let result: String = try await withCheckedThrowingContinuation { continuation in
            /// main thread for PresentationContextProvider
            DispatchQueue.main.async {
                WebAuthComponent.authenticate(url: url, callbackScheme: callbackScheme) { result in
                    continuation.resume(with: result)
                }
            }
        }

        // The server encodes spaces as plus signs, which URLComponents keeps
        var components = URLComponents(string: result)
        let decodable = components?.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%20")
        components?.percentEncodedQuery = decodable
        let items = components?.queryItems ?? []
        guard let tokenId = items.first(where: { $0.name == "tokenId" })?.value,
            let secret = items.first(where: { $0.name == "secret" })?.value
        else {
            let error = items.first(where: { $0.name == "error" })?.value ?? ""
            let parsed = (try? JSONSerialization.jsonObject(with: Data(error.utf8))) as? [String: Any]
            throw AppwriteError(
                message: parsed?["message"] as? String ?? (error.isEmpty ? "Invalid OAuth2 Response. Token ID and Secret not available." : error),
                code: parsed?["code"] as? Int,
                type: parsed?["type"] as? String,
                response: error
            )
        }

        let _: Any = try await client.call(
            method: "POST",
            path: "/account/sessions/token",
            headers: [
                "X-Appwrite-Project": client.config["project"] ?? "",
                "content-type": "application/json",
                // The server refuses to create a session while one is active; the new one replaces it
                "Authorization": "",
                "Cookie": "",
                "X-Appwrite-Session": "",
                "X-Appwrite-JWT": "",
            ],
            params: ["tokenId": tokenId, "secret": secret]
        )

        return true

    }
    ///
    /// Use this endpoint to create a session from token. Provide the **tokenId**
    /// and **secret** parameters from authentication flows initiated by token
    /// creation: the token's `$id` from email and phone token creation, or the
    /// `tokenId` and `secret` query parameters a magic URL or OAuth2 token
    /// redirect adds. A secret only works with its own token. **tokenId** replaces
    /// the earlier **userId** parameter, which the API still accepts in its place.
    ///
    /// - Parameters:
    ///   - tokenId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func createSession(
        tokenId: String,
        secret: String
    ) async throws -> AppwriteModels.Session {
        let apiPath: String = "/account/sessions/token"

        let apiParams: [String: Any?] = [
            "tokenId": tokenId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to get a logged in user's session using a Session ID.
    /// Inputting 'current' will return the current session being used.
    ///
    /// - Parameters:
    ///   - sessionId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func getSession(
        sessionId: String
    ) async throws -> AppwriteModels.Session {
        if sessionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sessionId\"")
        }

        let apiPath: String = "/account/sessions/{sessionId}"
            .replacingOccurrences(of: "{sessionId}", with: try Client.encodePath(sessionId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to extend a session's length. Extending a session is
    /// useful when session expiry is short. If the session was created using an
    /// OAuth provider, this endpoint refreshes the access token from the provider.
    ///
    /// - Parameters:
    ///   - sessionId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Session
    ///
    open func updateSession(
        sessionId: String
    ) async throws -> AppwriteModels.Session {
        if sessionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sessionId\"")
        }

        let apiPath: String = "/account/sessions/{sessionId}"
            .replacingOccurrences(of: "{sessionId}", with: try Client.encodePath(sessionId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Session = { response in
            return AppwriteModels.Session.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Logout the user. Use 'current' as the session ID to logout on this device,
    /// use a session ID to logout on another device. If you're looking to logout
    /// the user on all devices, use [Delete
    /// Sessions](https://appwrite.io/docs/references/cloud/client-web/account#deleteSessions)
    /// instead.
    ///
    /// - Parameters:
    ///   - sessionId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteSession(
        sessionId: String
    ) async throws -> Any {
        if sessionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sessionId\"")
        }

        let apiPath: String = "/account/sessions/{sessionId}"
            .replacingOccurrences(of: "{sessionId}", with: try Client.encodePath(sessionId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Block the currently logged in user account. Behind the scene, the user
    /// record is not deleted but permanently blocked from any access. To
    /// completely delete a user, use the Users API instead.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateStatus<T>(
        nestedType: T.Type
    ) async throws -> AppwriteModels.User<T> {
        let apiPath: String = "/account/status"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.User<T> = { response in
            return AppwriteModels.User.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Block the currently logged in user account. Behind the scene, the user
    /// record is not deleted but permanently blocked from any access. To
    /// completely delete a user, use the Users API instead.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.User<T>
    ///
    open func updateStatus() async throws -> AppwriteModels.User<[String: AnyCodable]> {
        return try await updateStatus(
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Use this endpoint to register a device for push notifications. Provide a
    /// target ID (custom or generated using ID.unique()), a device identifier
    /// (usually a device token), and optionally specify which provider should send
    /// notifications to this target. The target is automatically linked to the
    /// current session and includes device information like brand and model. A
    /// session holds one push target per provider, so if one already exists this
    /// endpoint updates and returns that target instead of creating a second one,
    /// and a device that rotates its token is never notified twice.
    ///
    /// - Parameters:
    ///   - targetId: String
    ///   - identifier: String
    ///   - providerId: String (optional)
    ///   - bundleId: String (optional)
    ///   - environment: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Target
    ///
    open func createPushTarget(
        targetId: String,
        identifier: String,
        providerId: String? = nil,
        bundleId: String? = nil,
        environment: String? = nil
    ) async throws -> AppwriteModels.Target {
        let apiPath: String = "/account/targets/push"

        let apiParams: [String: Any?] = [
            "targetId": targetId,
            "identifier": identifier,
            "providerId": providerId,
            "bundleId": bundleId,
            "environment": environment,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Target = { response in
            return AppwriteModels.Target.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the currently logged in user's push notification target. You can
    /// modify the target's identifier (device token) and provider ID (token,
    /// email, phone etc.). The target must exist and belong to the current user.
    /// If you change the provider ID, notifications will be sent through the new
    /// messaging provider instead.
    ///
    /// - Parameters:
    ///   - targetId: String
    ///   - identifier: String
    ///   - bundleId: String (optional)
    ///   - environment: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Target
    ///
    open func updatePushTarget(
        targetId: String,
        identifier: String,
        bundleId: String? = nil,
        environment: String? = nil
    ) async throws -> AppwriteModels.Target {
        if targetId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"targetId\"")
        }

        let apiPath: String = "/account/targets/{targetId}/push"
            .replacingOccurrences(of: "{targetId}", with: try Client.encodePath(targetId))

        let apiParams: [String: Any?] = [
            "identifier": identifier,
            "bundleId": bundleId,
            "environment": environment,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Target = { response in
            return AppwriteModels.Target.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a push notification target for the currently logged in user. After
    /// deletion, the device will no longer receive push notifications. The target
    /// must exist and belong to the current user.
    ///
    /// - Parameters:
    ///   - targetId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deletePushTarget(
        targetId: String
    ) async throws -> Any {
        if targetId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"targetId\"")
        }

        let apiPath: String = "/account/targets/{targetId}/push"
            .replacingOccurrences(of: "{targetId}", with: try Client.encodePath(targetId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Sends the user an email with a secret key for creating a session. If the
    /// email address has never been used, a **new account is created** using the
    /// provided `userId`. Otherwise, the existing account keeps its own ID, and
    /// the response doesn't reveal whether the address has an account. Then, the
    /// user will receive an email with the one-time password. Pass the returned
    /// token's `$id` as **tokenId**, with the secret, in a request to the [POST
    /// /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
    /// endpoint to complete the login process. The secret sent to the user's email
    /// is valid for 15 minutes.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - email: String
    ///   - phrase: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createEmailToken(
        userId: String,
        email: String,
        phrase: Bool? = nil
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/tokens/email"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "email": email,
            "phrase": phrase,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Sends the user an email with a secret key for creating a session. If the
    /// email address has never been used, a new user is created with the provided
    /// `userId`. Otherwise, the existing account keeps its own ID, and the
    /// response doesn't reveal whether the address has an account. When the user
    /// clicks the link in the email, the user is redirected back to the URL you
    /// provided with the `tokenId` and `secret` values attached to the URL query
    /// string. Pass them as **tokenId** and **secret** to submit a request to the
    /// [POST
    /// /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
    /// endpoint to complete the login process. The link sent to the user's email
    /// address is valid for 1 hour.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - email: String
    ///   - url: String (optional)
    ///   - phrase: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createMagicURLToken(
        userId: String,
        email: String,
        url: String? = nil,
        phrase: Bool? = nil
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/tokens/magic-url"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "email": email,
            "url": url,
            "phrase": phrase,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Allow the user to login to their account using the OAuth2 provider of their
    /// choice. Each OAuth2 provider should be enabled from the Appwrite console
    /// first. Use the success and failure arguments to provide a redirect URL's
    /// back to your app when login is completed.
    ///
    /// If authentication succeeds, the `tokenId` and `secret` of a token will be
    /// appended to the success URL as query parameters. Pass them as **tokenId**
    /// and **secret** to the [Create
    /// session](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
    /// endpoint to create a new session.
    ///
    /// If there is already an active session, the OAuth2 identity is attached to
    /// the logged-in account and that session stays active until the token is
    /// exchanged for a new one.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - provider: AppwriteEnums.OAuthProvider
    ///   - success: String (optional)
    ///   - failure: String (optional)
    ///   - scopes: [String] (optional)
    ///   - state: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Bool
    ///
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    open func createOAuth2Token(
        provider: AppwriteEnums.OAuthProvider,
        success: String? = nil,
        failure: String? = nil,
        scopes: [String]? = nil,
        state: String? = nil
    ) async throws -> Bool {
        let apiPath: String = "/account/tokens/oauth2/{provider}"
            .replacingOccurrences(of: "{provider}", with: try Client.encodePath(provider.rawValue))

        let apiParams: [String: Any?] = [
            "success": success,
            "failure": failure,
            "scopes": scopes,
            "state": state,
            "project": client.config["project"],
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "text/html",
        ]

        // Both flows sign in through a token, so the success URL can be any scheme the app handles
        let callback = (apiParams["success"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "appwrite-callback-\(client.config["project"] ?? "")://"
        var authParams = apiParams
        authParams["success"] = callback
        authParams["failure"] = callback
        if let environment = client.config["environment"], !environment.isEmpty {
            authParams["environment"] = environment
        }
        let query = "?\(client.parametersToQueryString(params: authParams))"
        let url = URL(string: client.endPoint + apiPath.replacingOccurrences(of: "/account/sessions/oauth2/", with: "/account/tokens/oauth2/") + query)!
        let callbackScheme = String(callback.prefix { $0 != ":" })

        let result: String = try await withCheckedThrowingContinuation { continuation in
            /// main thread for PresentationContextProvider
            DispatchQueue.main.async {
                WebAuthComponent.authenticate(url: url, callbackScheme: callbackScheme) { result in
                    continuation.resume(with: result)
                }
            }
        }

        // The server encodes spaces as plus signs, which URLComponents keeps
        var components = URLComponents(string: result)
        let decodable = components?.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%20")
        components?.percentEncodedQuery = decodable
        let items = components?.queryItems ?? []
        guard let tokenId = items.first(where: { $0.name == "tokenId" })?.value,
            let secret = items.first(where: { $0.name == "secret" })?.value
        else {
            let error = items.first(where: { $0.name == "error" })?.value ?? ""
            let parsed = (try? JSONSerialization.jsonObject(with: Data(error.utf8))) as? [String: Any]
            throw AppwriteError(
                message: parsed?["message"] as? String ?? (error.isEmpty ? "Invalid OAuth2 Response. Token ID and Secret not available." : error),
                code: parsed?["code"] as? Int,
                type: parsed?["type"] as? String,
                response: error
            )
        }

        let _: Any = try await client.call(
            method: "POST",
            path: "/account/sessions/token",
            headers: [
                "X-Appwrite-Project": client.config["project"] ?? "",
                "content-type": "application/json",
                // The server refuses to create a session while one is active; the new one replaces it
                "Authorization": "",
                "Cookie": "",
                "X-Appwrite-Session": "",
                "X-Appwrite-JWT": "",
            ],
            params: ["tokenId": tokenId, "secret": secret]
        )

        return true

    }
    ///
    /// Start signing in with a passkey. No email or user ID is needed: pass the
    /// returned `publicKey` options to `navigator.credentials.get()` and the user
    /// picks one of their passkeys. Then call [Update passkey
    /// token](/docs/references/cloud/client-web/account#updatePasskeyToken) with
    /// the credential to receive a token, and exchange it with [Create
    /// session](/docs/references/cloud/client-web/account#createSession). The
    /// challenge expires after 5 minutes.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PasskeyChallenge
    ///
    open func createPasskeyToken() async throws -> AppwriteModels.PasskeyChallenge {
        let apiPath: String = "/account/tokens/passkey"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PasskeyChallenge = { response in
            return AppwriteModels.PasskeyChallenge.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Complete a passkey sign-in started with [Create passkey
    /// token](/docs/references/cloud/client-web/account#createPasskeyToken). Pass
    /// the challenge ID and the JSON form of the credential returned by
    /// `navigator.credentials.get()`, for example `credential.toJSON()`. The
    /// returned token includes its secret and expires after 1 minute: exchange it
    /// for a session with [Create
    /// session](/docs/references/cloud/client-web/account#createSession). Passkeys
    /// require user verification, so the session also satisfies MFA. Each
    /// challenge can only be used once.
    ///
    /// - Parameters:
    ///   - challengeId: String
    ///   - credential: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.TokenSecret
    ///
    open func updatePasskeyToken(
        challengeId: String,
        credential: Any
    ) async throws -> AppwriteModels.TokenSecret {
        let apiPath: String = "/account/tokens/passkey"

        let apiParams: [String: Any?] = [
            "challengeId": challengeId,
            "credential": credential,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.TokenSecret = { response in
            return AppwriteModels.TokenSecret.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Sends the user an SMS with a secret key for creating a session. If the
    /// phone number has never been used, a new user is created with the provided
    /// `userId`. Otherwise, the existing account keeps its own ID, and the
    /// response doesn't reveal whether the number has an account. Pass the
    /// returned token's `$id` as **tokenId**, with the secret, in a request to the
    /// [POST
    /// /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
    /// endpoint to complete the login process. The secret sent to the user's phone
    /// is valid for 15 minutes.
    ///
    /// A user is limited to 10 active sessions at a time by default. [Learn more
    /// about session
    /// limits](https://appwrite.io/docs/authentication-security#limits).
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - phone: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createPhoneToken(
        userId: String,
        phone: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/tokens/phone"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "phone": phone,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Sign in through one of a team's identity providers, as listed by
    /// `listSSOProviders` for the user's email, from an app that keeps the session
    /// itself, such as one rendered on a server. The user is redirected to the
    /// identity provider and back to the success URL with the `tokenId` and
    /// `secret` query parameters, which you pass to `createSession` to get the
    /// session, as with an OAuth2 token. The user joins the team with the identity
    /// provider's roles. In the Console the team is an organization.
    ///
    /// - Parameters:
    ///   - providerId: String
    ///   - success: String (optional)
    ///   - failure: String (optional)
    ///   - state: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Bool
    ///
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    open func createSSOToken(
        providerId: String,
        success: String? = nil,
        failure: String? = nil,
        state: String? = nil
    ) async throws -> Bool {
        let apiPath: String = "/account/tokens/sso"

        let apiParams: [String: Any?] = [
            "providerId": providerId,
            "success": success,
            "failure": failure,
            "state": state,
            "project": client.config["project"],
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "text/html",
        ]

        // Both flows sign in through a token, so the success URL can be any scheme the app handles
        let callback = (apiParams["success"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "appwrite-callback-\(client.config["project"] ?? "")://"
        var authParams = apiParams
        authParams["success"] = callback
        authParams["failure"] = callback
        if let environment = client.config["environment"], !environment.isEmpty {
            authParams["environment"] = environment
        }
        let query = "?\(client.parametersToQueryString(params: authParams))"
        let url = URL(string: client.endPoint + apiPath.replacingOccurrences(of: "/account/sessions/", with: "/account/tokens/") + query)!
        let callbackScheme = String(callback.prefix { $0 != ":" })

        let result: String = try await withCheckedThrowingContinuation { continuation in
            /// main thread for PresentationContextProvider
            DispatchQueue.main.async {
                WebAuthComponent.authenticate(url: url, callbackScheme: callbackScheme) { result in
                    continuation.resume(with: result)
                }
            }
        }

        // The server encodes spaces as plus signs, which URLComponents keeps
        var components = URLComponents(string: result)
        let decodable = components?.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%20")
        components?.percentEncodedQuery = decodable
        let items = components?.queryItems ?? []
        guard let tokenId = items.first(where: { $0.name == "tokenId" })?.value,
            let secret = items.first(where: { $0.name == "secret" })?.value
        else {
            let error = items.first(where: { $0.name == "error" })?.value ?? ""
            let parsed = (try? JSONSerialization.jsonObject(with: Data(error.utf8))) as? [String: Any]
            throw AppwriteError(
                message: parsed?["message"] as? String ?? (error.isEmpty ? "Invalid OAuth2 Response. Token ID and Secret not available." : error),
                code: parsed?["code"] as? Int,
                type: parsed?["type"] as? String,
                response: error
            )
        }

        let _: Any = try await client.call(
            method: "POST",
            path: "/account/sessions/token",
            headers: [
                "X-Appwrite-Project": client.config["project"] ?? "",
                "content-type": "application/json",
                // The server refuses to create a session while one is active; the new one replaces it
                "Authorization": "",
                "Cookie": "",
                "X-Appwrite-Session": "",
                "X-Appwrite-JWT": "",
            ],
            params: ["tokenId": tokenId, "secret": secret]
        )

        return true

    }
    ///
    /// Use this endpoint to send a verification message to your user email address
    /// to confirm they are the valid owners of that address. Both the **userId**
    /// and **secret** arguments will be passed as query parameters to the URL you
    /// have provided to be attached to the verification email. The provided URL
    /// should redirect the user back to your app and allow you to complete the
    /// verification process by verifying both the **userId** and **secret**
    /// parameters. Learn more about how to [complete the verification
    /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateVerification).
    /// The verification link sent to the user's email address is valid for 7 days.
    ///
    /// Please note that in order to avoid a [Redirect
    /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md),
    /// the only valid redirect URLs are the ones from domains you have set when
    /// adding your platforms in the console interface.
    ///
    /// - Parameters:
    ///   - url: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createEmailVerification(
        url: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/email"

        let apiParams: [String: Any?] = [
            "url": url
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to send a verification message to your user email address
    /// to confirm they are the valid owners of that address. Both the **userId**
    /// and **secret** arguments will be passed as query parameters to the URL you
    /// have provided to be attached to the verification email. The provided URL
    /// should redirect the user back to your app and allow you to complete the
    /// verification process by verifying both the **userId** and **secret**
    /// parameters. Learn more about how to [complete the verification
    /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateVerification).
    /// The verification link sent to the user's email address is valid for 7 days.
    ///
    /// Please note that in order to avoid a [Redirect
    /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md),
    /// the only valid redirect URLs are the ones from domains you have set when
    /// adding your platforms in the console interface.
    ///
    /// - Parameters:
    ///   - url: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.createEmailVerification` instead.")
    open func createVerification(
        url: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/email"

        let apiParams: [String: Any?] = [
            "url": url
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to complete the user email verification process. Use both
    /// the **userId** and **secret** parameters that were attached to your app URL
    /// to verify the user email ownership. If confirmed this route will return a
    /// 200 status code.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func updateEmailVerification(
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/email"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to complete the user email verification process. Use both
    /// the **userId** and **secret** parameters that were attached to your app URL
    /// to verify the user email ownership. If confirmed this route will return a
    /// 200 status code.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `Account.updateEmailVerification` instead.")
    open func updateVerification(
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/email"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to send a 6-digit verification code to the currently
    /// logged in user's email address. Unlike
    /// [createEmailVerification](https://appwrite.io/docs/references/cloud/client-web/account#createEmailVerification),
    /// this method requires no redirect URL, which makes it suitable for mobile
    /// and desktop apps that cannot host a verification page. Learn more about how
    /// to [complete the verification
    /// process](https://appwrite.io/docs/references/cloud/client-web/account#updateEmailVerificationOTP).
    /// The code sent to the user's email address is valid for 15 minutes.
    ///
    /// Enable the **phrase** parameter to include a randomly generated security
    /// phrase in both the email and the response. Showing that phrase in your app
    /// lets the user confirm the email genuinely came from your request, which
    /// helps protect against phishing.
    ///
    /// - Parameters:
    ///   - phrase: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createEmailVerificationOTP(
        phrase: Bool? = nil
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/email/otp"

        let apiParams: [String: Any?] = [
            "phrase": phrase
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to complete the user email verification process using the
    /// 6-digit code that was emailed by
    /// [createEmailVerificationOTP](https://appwrite.io/docs/references/cloud/client-web/account#createEmailVerificationOTP).
    /// Pass the **userId** of the user being verified along with the **secret**
    /// code from the email. If confirmed, this route will return a 200 status code
    /// and the code is consumed.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func updateEmailVerificationOTP(
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/email/otp"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to send a verification SMS to the currently logged in
    /// user. This endpoint is meant for use after updating a user's phone number
    /// using the
    /// [accountUpdatePhone](https://appwrite.io/docs/references/cloud/client-web/account#updatePhone)
    /// endpoint. Learn more about how to [complete the verification
    /// process](https://appwrite.io/docs/references/cloud/client-web/account#updatePhoneVerification).
    /// The verification code sent to the user's phone number is valid for 15
    /// minutes.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func createPhoneVerification() async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/phone"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Use this endpoint to complete the user phone verification process. Use the
    /// **userId** and **secret** that were sent to your user's phone number to
    /// verify the user email ownership. If confirmed this route will return a 200
    /// status code.
    ///
    /// - Parameters:
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Token
    ///
    open func updatePhoneVerification(
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Token {
        let apiPath: String = "/account/verifications/phone"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Token = { response in
            return AppwriteModels.Token.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// List the identity providers the user can sign in through, from their email:
    /// the enabled identity providers of the team that verified the email's
    /// domain. Pass the chosen identity provider's ID to `createSSOToken`, or to
    /// `createSSOSession` in an app that runs in the browser.
    ///
    /// - Parameters:
    ///   - email: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoSignInProviderList
    ///
    open func listSSOProviders(
        email: String
    ) async throws -> AppwriteModels.SsoSignInProviderList {
        let apiPath: String = "/account/sessions/sso/providers"

        let apiParams: [String: Any?] = [
            "email": email
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoSignInProviderList = { response in
            return AppwriteModels.SsoSignInProviderList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
}
