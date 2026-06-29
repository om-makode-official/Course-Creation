//
//  CourseDetails.swift
//  CCCourseCreation_POC
//
//  Created by Sai Krishna on 6/29/26.
//

import SwiftUI

struct CourseDetails: View {
    @State private var courseName = ""
    @State private var showMoreConfig = false
    @State private var description = ""
    @State private var isSelected = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                courseNameSection
                categorySection
                coverImageSection
                moreConfigSection
            }
            .padding(.horizontal, 16)
            .padding(.top, 14)
        }
    }
    
    // MARK: - Course Name
    var courseNameSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 2) {
                Text("COURSE NAME")
                    .font(.system(size: 12,weight: .bold))
                    .foregroundColor(Color(hexString: "#94A3B8"))
                Text("*")
                    .foregroundColor(.red)
            }
            TextField("e.g. Class 10 Maths Mastery", text: $courseName)
                .font(.system(size: 20,weight: .bold))
                .foregroundColor(Color(hexString: "#0f172a"))
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
    // MARK: - Category
    var categorySection: some View {
        VStack(spacing: 0) {
            Button(action: {}) {
                HStack {
                    HStack(spacing: 4) {
                        Text("Category")
                            .font(.system(size: 15,weight: .semibold))
                            .foregroundColor(Color(hexString: "#0F172A"))
                        Text("*")
                            .font(.system(size: 15,weight: .semibold))
                            .foregroundColor(.red)
                    }
                    Spacer()
                    Text( "Choose")
                        .font(.system(size: 15,weight: .regular))
                        .foregroundColor(Color(hexString: "#94A3B8"))
                    Image(systemName: "chevron.right")
                        .foregroundColor(Color(hexString: "#94A3B8"))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            Divider()
                .padding(.leading, 16)
            Button(action: {}) {
                HStack {
                    HStack(spacing: 4) {
                        Text("Sub-category")
                            .font(.system(size: 15,weight: .semibold))
                            .foregroundColor(Color(hexString: "#0F172A").opacity(0.5))
                        Text("*")
                            .font(.system(size: 15,weight: .semibold))
                            .foregroundColor(.red)
                    }
                    Spacer()
                    Text("Pick category first")
                        .font(.system(size: 15,weight: .regular))
                        .foregroundColor(Color(hexString: "#94A3B8").opacity(0.5))
                    Image(systemName: "chevron.right")
                        .foregroundColor(Color(hexString: "#94A3B8"))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
        }
        
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
    // MARK: - Cover Image
    var coverImageSection: some View {
        HStack(spacing: 12) {
            Image(systemName: "plus")
                .foregroundColor(Color(hexString: "#7C3EAD"))
                .frame(width: 64, height: 48)
                .background(Color(hexString: "#F5EEFE"))
                .overlay(
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color(hexString: "#E9DBFB"), style: StrokeStyle(lineWidth: 1.5, dash: [4]))
                )
                .clipShape(RoundedRectangle(cornerRadius: 14))
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Add a cover image")
                    .font(.system(size: 14.5,weight: .bold))
                    .foregroundColor(Color(hexString: "#0F172A"))
                Text("1280×720·shown on your store")
                    .font(.system(size: 12,weight: .regular))
                    .foregroundColor(Color(hexString: "#94A3B8"))
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(Color(hexString: "#94A3B8"))
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(11)
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
    // MARK: - More Configuration
    var moreConfigSection: some View {
        VStack {
            Button(action: {
                withAnimation(.easeInOut(duration: 0.22)) {
                    showMoreConfig.toggle()
                }
            }) {
                HStack {
                    Image(systemName: "plus")
                        .foregroundColor(Color(hexString: "#7C3AED"))
                        .frame(width: 26, height: 26)
                        .background(Color(hexString: "#F5EEFE"))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color(hexString: "#E9DBFB"))
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    
                    Text("More configuration")
                        .font(.system(size: 13.5,weight: .bold))
                        .foregroundColor(Color(hexString: "#475569"))
                    Spacer()
                    Image(systemName: showMoreConfig ? "chevron.up" : "chevron.down")
                        .foregroundColor(Color(hexString: "#94A3B8"))
                }
            }
            if showMoreConfig {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Description")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(hexString: "#0F172A"))
                        .padding(.top, 14)
                    
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(isSelected ? Color.blue : Color.clear,lineWidth: 1.5)
                            .background(
                                Color(hexString: "#F1F3F5")
                                    .cornerRadius(10)
                            )
                        
                        if description.isEmpty {
                            Text("A short line about what students will learn.")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(Color(hexString: "#94A3B8"))
                                .padding(12)
                        }
                        
                        TextEditor(text: $description)
                            .font(.system(size: 15))
                            .foregroundColor(Color(hexString: "#94A3B8"))
                            .opacity(description.isEmpty ? 0.01 : 1)
                            .cornerRadius(14)
                            .allowsHitTesting(true)
                    }
                    .frame(height: 92)
                }
                
                Button(action: {}) {
                    HStack {
                        Text("Medium")
                            .font(.system(size: 15,weight: .semibold))
                            .foregroundColor(Color(hexString: "#0F172A"))
                        Spacer()
                        Text("Any")
                            .font(.system(size: 15,weight: .regular))
                            .foregroundColor(Color(hexString: "#94A3B8"))
                        Image(systemName: "chevron.right")
                            .foregroundColor(Color(hexString: "#94A3B8"))
                    }
                    .frame(height: 25)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                }
                .background(Color.white)
                .cornerRadius(16)
                .clipped()
                .shadow(color: .black.opacity(0.08), radius: 5, x: 0, y: 2)
                
                Text("Medium is optional — students can enroll without it.")
                    .font(.system(size: 12.5, weight: .medium))
                    .foregroundColor(Color(hexString: "#94A3B8"))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 10)
                    .padding(.bottom,24)
                
            }
        }
    }
    // MARK: - Continue
    var continueButton: some View {
        Button(action: {
        }) {
            HStack(spacing: 8) {
                Text("Continue").font(.headline)
                Image(systemName: "arrow.right")
            }
            .font(.system(size: 15))
            .foregroundColor(Color(hexString: "#94A3B8"))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.purple.opacity(courseName.isEmpty ? 0.4 : 1.0))
            .cornerRadius(14)
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .disabled(courseName.isEmpty)
    }
    
}
