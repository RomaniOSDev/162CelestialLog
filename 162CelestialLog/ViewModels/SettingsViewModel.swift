//
//  SettingsViewModel.swift
//  162CelestialLog
//

import Combine
import StoreKit
import UIKit

final class SettingsViewModel: ObservableObject {

    func openPolicy(_ link: CelestialExternalLink) {
        if let url = URL(string: link.rawValue) {
            UIApplication.shared.open(url)
        }
    }

    func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}
