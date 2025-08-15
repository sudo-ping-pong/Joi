//
//  JournalViewModel.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class JournalViewModel: ObservableObject {
    @Published var journalEntries: [JournalEntry] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText = ""
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Load sample data synchronously for immediate display
        loadSampleData()
        
        // Load actual data asynchronously
        Task {
            await loadJournalEntries()
        }
    }
    
    // MARK: - Public Methods
    
    func addJournalEntry(mood: Mood, content: String, title: String? = nil, tags: [String] = []) {
        let entry = JournalEntry(mood: mood, content: content, title: title, tags: tags)
        journalEntries.insert(entry, at: 0)
        saveJournalEntries()
        clearError()
    }
    
    func deleteJournalEntry(_ entry: JournalEntry) {
        journalEntries.removeAll { $0.id == entry.id }
        saveJournalEntries()
    }
    
    func updateJournalEntry(_ entry: JournalEntry, newContent: String, newTitle: String?, newTags: [String]) {
        if let index = journalEntries.firstIndex(where: { $0.id == entry.id }) {
            let updatedEntry = JournalEntry(
                mood: entry.mood,
                content: newContent,
                title: newTitle,
                tags: newTags
            )
            journalEntries[index] = updatedEntry
            saveJournalEntries()
        }
    }
    
    var filteredEntries: [JournalEntry] {
        if searchText.isEmpty {
            return journalEntries
        } else {
            return journalEntries.filter { entry in
                entry.content.localizedCaseInsensitiveContains(searchText) ||
                (entry.title?.localizedCaseInsensitiveContains(searchText) ?? false) ||
                entry.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }
    }
    
    var entriesByMood: [Mood: [JournalEntry]] {
        Dictionary(grouping: journalEntries, by: { $0.mood })
    }
    
    var mostUsedTags: [String] {
        let allTags = journalEntries.flatMap { $0.tags }
        let tagCounts = Dictionary(grouping: allTags, by: { $0 })
            .mapValues { $0.count }
        
        let sortedTags = tagCounts.sorted { $0.value > $1.value }
        return Array(sortedTags.prefix(10).map { $0.key })
    }
    
    // MARK: - Public Methods
    
    func loadJournalEntries() async {
        isLoading = true
        
        // Simulate loading from storage
        await Task.sleep(500_000_000) // 0.5 seconds in nanoseconds
        loadSampleData()
        isLoading = false
    }
    
    private func saveJournalEntries() {
        // Here you would save to UserDefaults, Core Data, or remote storage
        // For now, we'll just keep it in memory
    }
    
    private func loadSampleData() {
        journalEntries = [
            JournalEntry(
                mood: .happy,
                content: "Today was amazing! I finally completed that project I've been working on for weeks. The sense of accomplishment is incredible. I can't believe how much I've learned throughout this process.",
                title: "Project Completion",
                tags: ["Work", "Success", "Learning"]
            ),
            JournalEntry(
                mood: .calm,
                content: "Spent the evening reading by the fireplace. There's something so peaceful about the crackling sound and the warm glow. It's these simple moments that make life beautiful.",
                title: "Peaceful Evening",
                tags: ["Reading", "Peace", "Simple Pleasures"]
            ),
            JournalEntry(
                mood: .stressed,
                content: "Work has been overwhelming lately. Too many deadlines and not enough time. I need to find a better way to manage my time and set boundaries.",
                title: "Work Stress",
                tags: ["Work", "Stress", "Time Management"]
            ),
            JournalEntry(
                mood: .excited,
                content: "Just booked tickets for my dream vacation! I've been saving for this trip for months and I can't wait to explore new places and create unforgettable memories.",
                title: "Dream Vacation",
                tags: ["Travel", "Excitement", "Goals"]
            ),
            JournalEntry(
                mood: .happy,
                content: "Had dinner with my family tonight. It's amazing how much joy simple family gatherings bring. I'm so grateful for these moments and the people in my life.",
                title: "Family Dinner",
                tags: ["Family", "Gratitude", "Joy"]
            )
        ]
    }
    
    private func clearError() {
        errorMessage = nil
    }
}
