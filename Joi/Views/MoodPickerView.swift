//
//  MoodPickerView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct MoodPickerView: View {
    @EnvironmentObject var moodViewModel: MoodViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedMood: Mood
    @State private var notes = ""
    @State private var selectedActivities: Set<String> = []
    @State private var intensity: Int = 5
    
    let activities = [
        "Exercise", "Work", "Social", "Family", "Hobbies",
        "Sleep", "Food", "Weather", "Health", "Travel"
    ]
    
    init() {
        self._selectedMood = State(initialValue: .neutral)
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 32) {
                    // Header
                    VStack(spacing: 12) {
                        Text("How are you feeling?")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.dynamicLabel)
                        
                        Text("Select your current mood and add some context")
                            .font(.title3)
                            .foregroundColor(.dynamicSecondaryLabel)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 8)
                    
                    // Mood Selection Grid
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Choose your mood")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 16) {
                            ForEach(Mood.allCases) { mood in
                                MoodButton(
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
                    
                    // Intensity Slider
                    VStack(alignment: .leading, spacing: 20) {
                        Text("How intense is this feeling?")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        VStack(spacing: 16) {
                            HStack {
                                Text("Mild")
                                    .font(.subheadline)
                                    .foregroundColor(.dynamicSecondaryLabel)
                                
                                Spacer()
                                
                                Text("Intense")
                                    .font(.subheadline)
                                    .foregroundColor(.dynamicSecondaryLabel)
                            }
                            
                            Slider(value: Binding(
                                get: { Double(intensity) },
                                set: { intensity = Int($0) }
                            ), in: 1...10, step: 1)
                            .accentColor(selectedMood.color)
                            
                            Text("\(intensity)")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(selectedMood.color)
                                .frame(maxWidth: .infinity)
                        }
                        .padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.dynamicSecondaryBackground)
                        )
                    }
                    
                    // Notes Section
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Add notes (optional)")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        TextField("How was your day?", text: $notes, axis: .vertical)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .lineLimit(3...6)
                            .padding(20)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.dynamicSecondaryBackground)
                            )
                    }
                    
                    // Activities Section
                    VStack(alignment: .leading, spacing: 20) {
                        Text("What influenced your mood?")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                            ForEach(activities, id: \.self) { activity in
                                ActivityToggleButton(
                                    title: activity,
                                    isSelected: selectedActivities.contains(activity)
                                ) {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        if selectedActivities.contains(activity) {
                                            selectedActivities.remove(activity)
                                        } else {
                                            selectedActivities.insert(activity)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 32)
                    
                    // Save Button
                    Button(action: saveMood) {
                        Text("Save Mood")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(selectedMood.color)
                            )
                    }
                    .disabled(selectedMood == moodViewModel.currentMood && notes.isEmpty && selectedActivities.isEmpty)
                    .padding(.horizontal, 20)
                }
                .padding(.horizontal, 20)
            }
            .navigationTitle("Mood Check")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.dynamicSecondaryLabel)
                }
            }
            .onAppear {
                selectedMood = moodViewModel.currentMood
            }
        }
    }
    
    private func saveMood() {
        moodViewModel.updateMood(
            selectedMood,
            notes: notes.isEmpty ? nil : notes,
            activities: Array(selectedActivities),
            intensity: intensity
        )
        dismiss()
    }
}

// MARK: - Mood Button
struct MoodButton: View {
    let mood: Mood
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(isSelected ? mood.color.opacity(0.2) : Color.dynamicSecondaryBackground)
                        .frame(width: 64, height: 64)
                    
                    Text(mood.emoji)
                        .font(.system(size: 32))
                }
                
                Text(mood.description)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.dynamicLabel)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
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

// MARK: - Activity Toggle Button
struct ActivityToggleButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? .white : .dynamicLabel)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(isSelected ? Color.joyPrimary : Color.dynamicTertiaryBackground)
                )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    MoodPickerView()
        .environmentObject(MoodViewModel())
}
