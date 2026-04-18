//
//  FeedViewModel.swift
//  SwipeFeed
//
//  Created by CCS038 on 18/04/26.
//

import Foundation

enum SwipeAction {
    case open(URL)
    case share(URL)
    case none
}

@Observable
class FeedViewModel {
    
    func handleSwipe(for item: FeedItem, translation: CGFloat) -> SwipeAction {
        let threshold: CGFloat = 50
        
        if translation < -threshold {
            if let url = item.image {
                return .open(url)
            }
        }
        else if translation > threshold {
            if let url = item.image {
                return .share(url)
            }
        }
        return .none
    }
}
