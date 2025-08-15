//
//  JournalView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct JournalView: View {
    @EnvironmentObject var journalViewModel: JournalViewModel
    @State private var showingNewEntry = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search Bar
                SearchBar(text: $journalViewModel.searchText)
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                
                if journalViewModel.isLoading {
                    VStack(spacing: 20) {
                        ProgressView()
                            .scaleEffect(1.2)
                        Text("Loading entries...")
                            .font(.subheadline)
                            .foregroundColor(.dynamicSecondaryLabel)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if journalViewModel.filteredEntries.isEmpty {
                    EmptyJournalView()
                } else {
                    // Journal Entries List
                    ScrollView {
                        LazyVStack(spacing: 20) {
                            ForEach(journalViewModel.filteredEntries) { entry in
                                JournalEntryCard(entry: entry)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 32)
                    }
                }
            }
            .navigationTitle("Journal")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingNewEntry = true }) {
                        Image(systemName: "plus")
                            .font(.title3)
                            .fontWeight(.medium)
                    }
                }
            }
            .sheet(isPresented: $showingNewEntry) {
                NewJournalEntryView()
            }
        }
    }
}

// MARK: - Search Bar
struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.dynamicSecondaryLabel)
                .font(.title3)
            
            TextField("Search entries...", text: $text)
                .textFieldStyle(PlainTextFieldStyle())
                .font(.body)
            
            if !text.isEmpty {
                Button("Clear") {
                    text = ""
                }
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.joyPrimary)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.dynamicSecondaryBackground)
        )
    }
}

// MARK: - Empty Journal View
struct EmptyJournalView: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            VStack(spacing: 24) {
                ZStack {
                    Circle()
                        .fill(Color.joyPrimary.opacity(0.1))
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: "book.closed")
                        .font(.system(size: 36))
                        .foregroundColor(.joyPrimary)
                }
                
                VStack(spacing: 16) {
                    Text("Start Your Journal")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text("Write down your thoughts, feelings, and experiences. Your journal is a safe space for self-reflection.")
                        .font(.body)
                        .foregroundColor(.dynamicSecondaryLabel)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

// MARK: - Journal Entry Card
struct JournalEntryCard: View {
    let entry: JournalEntry
    @State private var showingDetail = false
    
    var body: some View {
        Button(action: { showingDetail = true }) {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(entry.mood.color.opacity(0.15))
                            .frame(width: 48, height: 48)
                        
                        Text(entry.mood.emoji)
                            .font(.title2)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        if let title = entry.title {
                            Text(title)
                                .font(.title3)
                                .fontWeight(.semibold)
                                .foregroundColor(.dynamicLabel)
                        }
                        
                        Text(entry.mood.description)
                            .font(.subheadline)
                            .foregroundColor(entry.mood.color)
                            .fontWeight(.medium)
                    }
                    
                    Spacer()
                    
                    Text(entry.shortDate)
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                // Content Preview
                Text(entry.content)
                    .font(.body)
                    .foregroundColor(.dynamicLabel)
                    .lineLimit(3)
                    .multilineTextAlignment(.leading)
                
                // Tags
                if !entry.tags.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(entry.tags, id: \.self) { tag in
                                Text(tag)
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.joyPrimary)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.joyPrimary.opacity(0.1))
                                    )
                            }
                        }
                    }
                }
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.dynamicSecondaryBackground)
                    .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .sheet(isPresented: $showingDetail) {
            JournalEntryDetailView(entry: entry)
        }
    }
}

// MARK: - New Journal Entry View
struct NewJournalEntryView: View {
    @EnvironmentObject var journalViewModel: JournalViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedMood: Mood = .neutral
    @State private var title = ""
    @State private var content = ""
    @State private var tags: [String] = []
    @State private var newTag = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 32) {
                    // Mood Selection
                    VStack(alignment: .leading, spacing: 20) {
                        Text("How are you feeling?")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                            ForEach(Mood.allCases, id: \.self) { mood in
                                MoodSelectionButton(
                                    mood: mood,
                                    isSelected: selectedMood == mood
                                ) {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        selectedMood = mood
                                    }
                                }
                            }
                        }
                    }
                    
                    // Title Input
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Title (optional)")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        TextField("Give your entry a title", text: $title)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.dynamicSecondaryBackground)
                            )
                    }
                    
                    // Content Input
                    VStack(alignment: .leading, spacing: 16) {
                        Text("What's on your mind?")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        TextField("Write your thoughts here...", text: $content, axis: .vertical)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .lineLimit(5...10)
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.dynamicSecondaryBackground)
                            )
                    }
                    
                    // Tags Input
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Tags (optional)")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        HStack(spacing: 12) {
                            TextField("Add a tag", text: $newTag)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.dynamicSecondaryBackground)
                                )
                            
                            Button("Add") {
                                if !newTag.isEmpty && !tags.contains(newTag) {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        tags.append(newTag)
                                        newTag = ""
                                    }
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(newTag.isEmpty)
                        }
                        
                        if !tags.isEmpty {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    ForEach(tags, id: \.self) { tag in
                                        HStack(spacing: 6) {
                                            Text(tag)
                                                .font(.subheadline)
                                                .fontWeight(.medium)
                                                .foregroundColor(.joyPrimary)
                                            
                                            Button(action: { 
                                                withAnimation(.easeInOut(duration: 0.2)) {
                                                    tags.removeAll { $0 == tag }
                                                }
                                            }) {
                                                Image(systemName: "xmark.circle.fill")
                                                    .font(.caption)
                                                    .foregroundColor(.joyPrimary)
                                            }
                                        }
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(Color.joyPrimary.opacity(0.1))
                                        )
                                    }
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 32)
                }
                .padding(.horizontal, 20)
            }
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.dynamicSecondaryLabel)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveEntry()
                    }
                    .fontWeight(.semibold)
                    .disabled(content.isEmpty)
                }
            }
        }
    }
    
    private func saveEntry() {
        journalViewModel.addJournalEntry(
            mood: selectedMood,
            content: content,
            title: title.isEmpty ? nil : title,
            tags: tags
        )
        dismiss()
    }
}

// MARK: - Mood Selection Button
struct MoodSelectionButton: View {
    let mood: Mood
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(isSelected ? mood.color.opacity(0.2) : Color.dynamicSecondaryBackground)
                        .frame(width: 48, height: 48)
                    
                    Text(mood.emoji)
                        .font(.title2)
                }
                
                Text(mood.description)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundColor(.dynamicLabel)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? mood.color.opacity(0.1) : Color.clear)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(isSelected ? mood.color : Color.clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Journal Entry Detail View
struct JournalEntryDetailView: View {
    let entry: JournalEntry
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    // Header
                    HStack(spacing: 20) {
                        ZStack {
                            Circle()
                                .fill(entry.mood.color.opacity(0.15))
                                .frame(width: 80, height: 80)
                            
                            Text(entry.mood.emoji)
                                .font(.system(size: 40))
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            if let title = entry.title {
                                Text(title)
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.dynamicLabel)
                            }
                            
                            Text(entry.mood.description)
                                .font(.title3)
                                .foregroundColor(entry.mood.color)
                                .fontWeight(.semibold)
                        }
                        
                        Spacer()
                    }
                    
                    // Content
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Your Thoughts")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        Text(entry.content)
                            .font(.body)
                            .foregroundColor(.dynamicLabel)
                            .lineSpacing(4)
                    }
                    
                    // Tags
                    if !entry.tags.isEmpty {
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Tags")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.dynamicLabel)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    ForEach(entry.tags, id: \.self) { tag in
                                        Text(tag)
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundColor(.joyPrimary)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 8)
                                            .background(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .fill(Color.joyPrimary.opacity(0.1))
                                            )
                                    }
                                }
                            }
                        }
                    }
                    
                    // Date
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Written on")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        Text(entry.formattedDate)
                            .font(.body)
                            .foregroundColor(.dynamicSecondaryLabel)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .navigationTitle("Journal Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    JournalView()
        .environmentObject(JournalViewModel())
}
