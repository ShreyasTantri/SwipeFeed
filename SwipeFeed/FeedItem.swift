//
//  FeedItem.swift
//  SwipeFeed
//
//  Created by CCS038 on 02/04/26.
//

import Foundation

struct FeedItem: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let image: URL?
}


let sampleData: [FeedItem] = [
    FeedItem(
        id: 1,
        title: "World War? Nah… just another Monday",
        subtitle: "Global tensions rise again, but developers still have standup meetings at 9 AM.",
        image: URL(string: "https://images.pexels.com/photos/267350/pexels-photo-267350.jpeg")
    ),
    FeedItem(
        id: 2,
        title: "India watching everything like 👀",
        subtitle: "Meanwhile Indians: ‘Petrol price again ah?’ priorities are clear.",
        image: URL(string: "https://images.pexels.com/photos/1051075/pexels-photo-1051075.jpeg")
    ),
    FeedItem(
        id: 3,
        title: "Gas cylinder price = final boss 💀",
        subtitle: "Middle East tension? Bro I just want my cylinder refill without crying.",
        image: URL(string: "https://images.pexels.com/photos/5691659/pexels-photo-5691659.jpeg")
    ),
    FeedItem(
        id: 4,
        title: "Oil prices doing gym workout 💪",
        subtitle: "Petrol prices lifting heavier than your Monday motivation.",
        image: URL(string: "https://images.pexels.com/photos/210186/pexels-photo-210186.jpeg")
    ),
    FeedItem(
        id: 5,
        title: "Tech bros still shipping bugs",
        subtitle: "Global crisis or not, your app will still crash in production.",
        image: URL(string: "https://images.pexels.com/photos/373543/pexels-photo-373543.jpeg")
    ),
    FeedItem(
        id: 6,
        title: "Stock market = emotional damage 📉",
        subtitle: "Investors refreshing charts like it’s Instagram stories.",
        image: URL(string: "https://images.pexels.com/photos/210607/pexels-photo-210607.jpeg")
    )
]
