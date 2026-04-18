//
//  ContentView.swift
//  SwipeFeed
//
//  Created by CCS038 on 02/04/26.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @Environment(\.openURL) var openURL
    @State private var showShareSheet = false
    @State private var shareURL: URL?
    @State private var viewModel = FeedViewModel()
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(sampleData) { item in
                        ZStack {
                            AsyncImage(url: item.image) { phase in
                                switch phase {
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .ignoresSafeArea()
                                        .clipped()
                                    
                                case .failure(_):
                                    Color.gray
                                    
                                case .empty:
                                    ProgressView()
                                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                                @unknown default:
                                    Color.black
                                }
                            }
                            LinearGradient(
                                colors: [
                                    .clear,
                                    .black.opacity(0.2),
                                    .black.opacity(0.6),
                                    .black.opacity(0.9)
                                ],
                                startPoint: .center,
                                endPoint: .bottom
                            )
                            VStack {
                                Spacer()
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(item.title)
                                        .font(.headline)
                                        .bold()
                                    
                                    Text(item.subtitle)
                                        .font(.subheadline)
                                }
                                .foregroundColor(.white)
                                .padding(.bottom, 40)
                            }
                        }
                        .frame(height: UIScreen.main.bounds.height)
                        .background(Color.green)
                        .highPriorityGesture(
                            DragGesture()
                                .onEnded { value in
                                    
                                    if abs(value.translation.width) > abs(value.translation.height) {
                                        
                                        let action = viewModel.handleSwipe(for: item, translation: value.translation.width)
                                        
                                        switch action {
                                        case .open(let url):
                                            openURL(url)
                                            
                                        case .share(let url):
                                            shareURL = url
                                            showShareSheet = true
                                            
                                        case .none:
                                            break
                                        }
                                    }
                                }
                        )
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .sheet(isPresented: $showShareSheet) {
            if let url = shareURL {
                ShareSheet(items: [url])
            }
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    ContentView()
}
