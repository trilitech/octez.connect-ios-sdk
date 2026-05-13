//
//  AppMetadata.swift
//  
//
//  Created by Julia Samol on 06.01.22.
//

import Foundation
import OctezConnectCore

extension Tezos {
    
    /// Metadata describing a Tezos dApp.
    public struct AppMetadata: AppMetadataProtocol {
        
        public static let blockchainIdentifier: String? = Tezos.identifier
        
        /// The value that identifies the dApp.
        public let senderID: String
        
        /// The name of the dApp.
        public let name: String
        
        /// An optional URL for the dApp icon.
        public let icon: String?
        
        init(senderID: String, name: String, icon: String? = nil) {
            self.senderID = senderID
            self.name = name
            self.icon = icon
        }

        // Tolerant decoder: V3-protocol wallets (Temple Mobile iOS, others)
        // omit `senderID` from the per-message appMetadata payload — V3
        // derives sender identity from the message envelope's publicKey.
        // Default absent senderID to "" so V3 payloads decode successfully.
        // Encodable stays synthesized so outbound payloads remain unchanged.
        public init(from decoder: Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            self.senderID = (try? c.decode(String.self, forKey: .senderID)) ?? ""
            self.name = try c.decode(String.self, forKey: .name)
            self.icon = try? c.decode(String.self, forKey: .icon)
        }

        private enum CodingKeys: String, CodingKey {
            case senderID, name, icon
        }
    }
}
