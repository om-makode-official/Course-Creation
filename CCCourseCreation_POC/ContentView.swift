//
//  ContentView.swift
//  CCCourseCreation_POC
//
//  Created by Sai Krishna on 6/26/26.
//

import SwiftUI


struct ContentView: View {
    @StateObject var presenter = Presenter()
    var body: some View {
        ZStack{
            LinearGradient(colors: [
                Color.purple.opacity(0.3),
                Color(hexString:"#2b3340").opacity(0.1),
                Color(hexString:"#2b3340").opacity(0.1),
                Color(hexString:"#2b3340").opacity(0.1)], startPoint: .topTrailing, endPoint: .bottomLeading)
            .ignoresSafeArea()
            mainView
        }
    }
    var mainView: some View{
        VStack(alignment: .leading, spacing: 0){
            HStack{
                Button(action: {

                } , label: {
                    Circle()
                        .fill(.white)
                        .frame(width: 40, height: 40)
                        .overlay(
                            Image(systemName: "chevron.left")
                                .font(.system(size: 20))
                                .foregroundColor(.black)
                        )
                })

                Spacer()
                HStack(spacing: 7){
                    Circle()
                        .fill(Color(hexString: "#6d28d9"))
                        .frame(width: 7, height: 7)
                    Text("Course Creation")
                        .font(.system(size: 12.5, weight: .bold))

                }.foregroundColor(Color(hexString: "#6d28d9"))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.white)
                    .clipShape(Capsule())
                Spacer()
                Button(action: {

                }, label: {
                    Circle()
                        .fill(.white)
                        .frame(width: 40, height: 40)
                        .overlay(
                            Image(systemName: "xmark")
                                .font(.system(size: 18))
                                .foregroundColor(.black)
                        )
                })
            }.padding(.horizontal, 18)

            titleView
            tabView
            selectedTabView

            Button(action: {

            }, label: {
                bottomButtonView
            })
            .background(Color.white)
        }
    }
    var titleView: some View{
        HStack(spacing: 12){
            RoundedRectangle(cornerRadius: 13)
                .fill(LinearGradient(colors: [Color(hexString: "#9b6cf2"), Color(hexString: "#7c3aed")], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 42, height: 42)
                .overlay(
                    Image(systemName: presenter.selectedTab.icon)
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                )
                .shadow(color: Color(hexString: "#7c3aed").opacity(0.5), radius: 10, x: 0, y: 8)

            VStack(alignment: .leading){
                Text(presenter.selectedTab.title)
                    .font(.system(size: 21, weight: .bold))
                    .foregroundColor(Color.black)
                Text(presenter.selectedTab.description)
                    .font(.system(size: 12.5))
                    .foregroundColor(Color(hexString: "#475569"))
            }
        }.padding(18)
    }
    var tabView: some View{
        HStack(spacing: 10){
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(hexString: "#7c3aed"))
                .frame(height: 5)
                .frame(maxWidth: .infinity)
            RoundedRectangle(cornerRadius: 10)
                .fill((presenter.selectedTab == .courseContent || presenter.selectedTab == .pricingPublish) ? Color(hexString: "#7c3aed") : .gray.opacity(0.4))
                .frame(height: 5)
                .frame(maxWidth: .infinity)
            RoundedRectangle(cornerRadius: 10)
                .fill(presenter.selectedTab == .pricingPublish ? Color(hexString: "#7c3aed") : .gray.opacity(0.4))
                .frame(height: 5)
                .frame(maxWidth: .infinity)

            Text("\(presenter.getScreenIndex())/3")
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(Color(hexString: "#94a3b8"))
        }.padding(.horizontal, 18)
    }

    var selectedTabView: some View{
        VStack{
            switch presenter.selectedTab{
            case .courseDetails:
                CourseDetails()
            case .courseContent:
                CourseContent()
            case .pricingPublish:
                PricingView(presenter: presenter)
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    var bottomButtonView: some View{
        HStack{

            if presenter.selectedTab == .courseContent || presenter.selectedTab == .pricingPublish{
                Button(action: {
                    if presenter.selectedTab == .courseContent{
                        presenter.selectedTab = .courseDetails
                    }else if presenter.selectedTab == .pricingPublish{
                        presenter.selectedTab = .courseContent
                    }
                }, label: {
                    Text("Back")
                        .foregroundColor(Color(hexString: "#475569"))
                        .font(.system(size: 15, weight: .semibold))
                        .padding(.horizontal, 22)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color(hexString: "#e4e8ef"),lineWidth: 1)
                                .frame(height: 54)
                        )
                })
            }


            Button(action: {
                if presenter.selectedTab == .courseDetails{
                    presenter.selectedTab = .courseContent
                }else if presenter.selectedTab == .courseContent{
                    presenter.selectedTab = .pricingPublish
                }
            }, label: {
                HStack(spacing: 8){
                    
                    Text("Continue")
                        .font(.system(size: 16, weight: .bold))
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16))
                }
                .foregroundColor(.white)
                .frame(height: 54)
                .frame(maxWidth: .infinity)
                .background(LinearGradient(colors: [Color(hexString: "#9b6cf2"), Color(hexString: "#7c3aed")], startPoint: .leading, endPoint: .trailing))
                .cornerRadius(16)
                .shadow(color: Color(hexString: "#7c3aed").opacity(0.5),radius: 10, x: 0, y: 10)
            })

        }.padding(.horizontal, 18)
            .padding(.vertical, 14)
    }
}

