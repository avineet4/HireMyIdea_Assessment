//
//  ContentView.swift
//  HireMyIdea_Assessment
//
//  Created by Avineet Singh on 30/4/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = InsightsViewModel()

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    HeroCardView(viewModel: viewModel)
                    CycleTrendsCardView(viewModel: viewModel)
                    BodyMetabolicCardView(viewModel: viewModel)
                    SymptomTrendsCardView(viewModel: viewModel)
                    LifestyleImpactCardView(viewModel: viewModel)
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom)
            }
            .background(alignment: .topLeading) {
                ZStack(alignment: .topLeading) {
                    Color(.systemGroupedBackground)
                        .ignoresSafeArea()

                    Circle()
                        .fill(Color(hex: "#E99597"))
                        .frame(width: 170, height: 170)
                        .blur(radius: 85)
                        .offset(x: 210, y: 30)
                }
            }
            .safeAreaBar(edge: .bottom) {
                BottomTabBarView(tabs: viewModel.tabs)
            }
            .navigationTitle(viewModel.screenTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    CircleGridIcon()
                        .frame(width: 34, height: 34)
                }
                .sharedBackgroundVisibility(.hidden)
            }
            .task {
                await viewModel.refreshCycleTrendData()
            }
        }
    }
}

#Preview {
    ContentView()
}
