//
//  CourseContent.swift
//  CCCourseCreation_POC
//
//  Created by Sai Krishna on 6/29/26.
//

import SwiftUI

struct Chapter: Identifiable {
    let id = UUID()
    var name: String = ""
    var lectureCount: Int = 1
}

struct CourseContent: View {
        @State private var chapters: [Chapter] = [Chapter()]
        @State private var isExpanded = true
        var body: some View {
            ScrollView {
                VStack(spacing: 16){
                    infoBanner
                    chapterHeader
                    chapterToggleButton
                    if isExpanded {
                        chapterDetails
                        addChapterButton
                    }
                        summaryCard
                    
                }.padding(.horizontal,18)
                    .padding(.top,20)
                    .padding(.bottom,24)
            }
        }
        private var infoBanner : some View {
            
            HStack (alignment: .top,spacing: 10){
                Image("sparkles")
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .foregroundColor(Color(hexString:"#2563EB"))
                    .frame(width:16, height:16)
                Text("Pick how many chapters this course has. You can name them, set lectures, and upload videos & PDFs anytime after publishing.")
                    .font(.system(size: 12.5, weight: .medium))
                    .foregroundColor(Color(hexString: "#1E40AF"))
                
                Spacer()
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(Color(hexString: "#EEF3FF"))
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        
        private var chapterHeader: some View {
            HStack(alignment: .center, spacing: 10) {
                
                Text("CHAPTERS")
                    .font(.system(size: 12, weight: .bold))
                    .tracking(0.6)
                    .textCase(.uppercase)
                    .foregroundColor(Color(hexString: "#94A3B8"))
                
                Spacer()
                
                Text("No. of chapters")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color(hexString: "#475569"))
                
                HStack(spacing: 4) {
                    
                    Button {
                        if chapters.count > 1 {
                            chapters.removeLast()
                        }
                    } label: {
                        Image(systemName: "minus")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(
                                chapters.count == 1
                                ? Color(hexString: "#C2C8D2")
                                : Color(hexString: "#7C3AED")
                            )
                            .frame(width: 34, height: 34)
                            .background(
                                chapters.count == 1
                                ? Color.clear
                                : Color.white
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 9))
                            .shadow(
                                color: chapters.count == 1
                                ? .clear
                                : .black.opacity(0.10),
                                radius: 2,
                                y: 1
                            )
                    }
                    .buttonStyle(.plain)
                    .disabled(chapters.count == 1)
                    
                    Text("\(chapters.count)")
                        .font(.system(size: 15, weight: .heavy))
                        .foregroundColor(Color(hexString: "#0F172A"))
                        .frame(minWidth: 28)
                    
                    Button {
                        chapters.append(Chapter())
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(Color(hexString: "#7C3AED"))
                            .frame(width: 34, height: 34)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 9))
                            .shadow(color: .black.opacity(0.10), radius: 2, y: 1)
                    }
                    .buttonStyle(.plain)
                }
                .padding(4)
            }
            .padding(.horizontal, 2)
            .padding(.top, 2)
        }
        private var chapterToggleButton: some View {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(spacing: 6) {

                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(Color(hexString: "#7C3AED"))

                    Text(isExpanded
                         ? "Hide chapter details"
                         : "Name chapters & set lectures")
                        .font(.system(size: 13.5, weight: .bold))
                        .foregroundColor(Color(hexString: "#7C3AED"))

                    Spacer()
                }
            }
            .buttonStyle(.plain)
            .padding(.top, 12)
        }
        private var chapterDetails: some View {
            VStack(spacing: 9) {
                ForEach($chapters) { $chapter in
                    chapterRow(chapter: $chapter)
                }
            }
            .padding(.top, 12)
        }
        private func chapterRow(chapter: Binding<Chapter>) -> some View {
            let index = chapters.firstIndex(where: { $0.id == chapter.wrappedValue.id }) ?? 0
            return  HStack(spacing: 9) {
                
                    Text("\(index + 1)")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(hexString: "#475569"))
                    .frame(width: 24, height: 24)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 7))
                
                TextField("Chapter \(index + 1) name", text: chapter.name)
                    .font(.system(size: 14))
                    .foregroundColor(Color(hexString: "#0f172a"))
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 11)
                            .stroke(Color(hexString: "#E4E8EF"), lineWidth: 1.5)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 11))
                
                VStack(spacing: 4) {
                    
                    Text("LECTURES")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(Color(hexString: "#94A3B8"))
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    HStack(spacing: 4) {
                        
                        Button {
                            if chapter.wrappedValue.lectureCount > 0 {
                                chapter.wrappedValue.lectureCount -= 1
                            }
                        } label: {
                            Image(systemName: "minus")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(
                                    chapter.wrappedValue.lectureCount == 0
                                    ? Color(hexString: "#C2C8D2")
                                    : Color(hexString: "#7C3AED")
                                )
                                .frame(width: 30, height: 30)
                                .background(
                                    chapter.wrappedValue.lectureCount == 0
                                    ? Color.clear
                                    : Color.white
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 9))
                                .shadow(
                                    color: chapter.wrappedValue.lectureCount == 0
                                    ? .clear
                                    : .black.opacity(0.10),
                                    radius: 2,
                                    y: 1
                                )
                        }
                        .disabled(chapter.wrappedValue.lectureCount == 0)
                        
                        Text("\(chapter.wrappedValue.lectureCount)")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(hexString: "#475569"))
                            .frame(width: 24, height: 24)
                            .clipShape(RoundedRectangle(cornerRadius: 7))
                        
                        Button {
                            chapter.wrappedValue.lectureCount += 1
                        } label: {
                            Image(systemName: "plus")
                                .foregroundColor(Color(hexString: "#7C3AED"))
                                .frame(width: 30, height: 30)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 9))
                                .shadow(color: .black.opacity(0.10),
                                    radius: 2,
                                    y: 1
                                )
                        }
                        
                    }.padding(4)
                }
                        Button {
                            if chapters.count > 1 {
                                    chapters.removeAll { $0.id == chapter.wrappedValue.id }
                                }
                        } label: {
                            Image(systemName: "trash")
                                .foregroundColor(Color(hexString: "#94A3B8"))
                                .frame(width: 30, height: 30)
                        }
                        .disabled(chapters.count == 1)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                .padding(.horizontal,10)
            .padding(9)
            .background(Color(hexString: "#F1F3F7"))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        private var addChapterButton: some View {
            Button {
                withAnimation(nil) {
                       chapters.append(Chapter())
                   }
            } label: {
                HStack(spacing: 8) {

                    Image(systemName: "plus")
                        .font(.system(size: 17, weight: .semibold))

                    Text("Add another chapter")
                        .font(.system(size: 14.5, weight: .bold))
                }
                .foregroundColor(Color(hexString: "#6D28D9"))
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color(hexString: "#F5EEFE"))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color(hexString: "#E9DBFB"), style: StrokeStyle(lineWidth: 1.5, dash: [6]))
                )
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.top, 12)
        }

            private var summaryCard: some View {
                HStack(spacing: 11) {
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 11)
                            .fill(Color(hexString: "#F5EEFE"))
                            .frame(width: 38, height: 38)
                        
                        Image(systemName: "archivebox")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color(hexString: "#7C3AED"))
                    }
                    
                    VStack(alignment: .leading, spacing: 1) {
                        
                        Text(
                            "\(chapters.count) \(chapters.count > 1 ? "Chapters" : "Chapter") · " +
                            "\(chapters.reduce(0) { $0 + $1.lectureCount }) " +
                            "\(chapters.reduce(0) { $0 + $1.lectureCount } > 1 ? "Lectures" : "Lecture")"
                        )
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(Color(hexString: "#0F172A"))
                        
                        Text("Upload videos & PDFs after publishing")
                            .font(.system(size: 12))
                            .foregroundColor(Color(hexString: "#94A3B8"))
                            .padding(.top, 1)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 15)
                .padding(.vertical, 13)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .shadow(color: .black.opacity(0.04), radius: 3, x: 0, y: 1)
            }
        }
