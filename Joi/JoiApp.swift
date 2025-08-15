//
//  JoiApp.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

@main
struct JoiApp: App {
    // MARK: - Dependencies
    @StateObject private var moodViewModel = MoodViewModel()
    @StateObject private var journalViewModel = JournalViewModel()
    @StateObject private var breathingViewModel = BreathingViewModel()
    @StateObject private var progressViewModel = ProgressViewModel()
    
    // MARK: - App State
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                ContentView()
                    .environmentObject(moodViewModel)
                    .environmentObject(journalViewModel)
                    .environmentObject(breathingViewModel)
                    .environmentObject(progressViewModel)
                    .preferredColorScheme(.light) // You can make this dynamic based on user preference
                    .onAppear {
                        setupApp()
                    }
            } else {
                OnboardingView()
                    .onAppear {
                        setupApp()
                    }
                    .onReceive(NotificationCenter.default.publisher(for: .onboardingCompleted)) { _ in
                        hasCompletedOnboarding = true
                    }
            }
        }
    }
    
    // MARK: - App Setup
    
    private func setupApp() {
        // Configure app appearance
        configureAppearance()
        
        // Load initial data
        Task {
            await loadInitialData()
        }
    }
    
    private func configureAppearance() {
        // Customize navigation bar appearance
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.systemBackground
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.label
        ]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor.label
        ]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        
        // Customize tab bar appearance
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = UIColor.systemBackground
        
        UITabBar.appearance().standardAppearance = tabBarAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
    }
    
    private func loadInitialData() async {
        // Load data from all ViewModels
        await withTaskGroup(of: Void.self) { group in
            group.addTask {
                await self.moodViewModel.loadMoodHistory()
            }
            
            group.addTask {
                await self.journalViewModel.loadJournalEntries()
            }
            
            group.addTask {
                await self.breathingViewModel.loadSessionHistory()
            }
            
            group.addTask {
                await self.progressViewModel.refreshProgress()
            }
        }
        
        // Update progress with loaded data
        progressViewModel.updateProgress(
            moodRecords: moodViewModel.moodHistory,
            breathingSessions: breathingViewModel.sessionHistory,
            journalEntries: journalViewModel.journalEntries
        )
    }
}

// MARK: - Notification Names
extension Notification.Name {
    static let onboardingCompleted = Notification.Name("onboardingCompleted")
}
