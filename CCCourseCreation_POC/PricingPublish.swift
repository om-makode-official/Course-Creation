//
//  PricingPublish.swift
//  CCCourseCreation_POC
//
//  Created by Sai Krishna on 6/29/26.
//

import SwiftUI

    struct PricingView: View{
        @ObservedObject var presenter: Presenter
        let columns = [
            GridItem(.adaptive(minimum: 90), spacing: 0)
        ]
        
        var body: some View{
            ScrollView(showsIndicators: false){
                    VStack(alignment: .leading, spacing: 16){
                        pricingPlansView
                        
                        visibilityView
                        summaryView
                            
                        
                        Spacer()
                    }.padding(.vertical, 20)
                        .padding(.horizontal, 18)
                }
        }
        
        
        
        var pricingPlansView: some View{
            VStack(alignment: .leading, spacing: 12){
                HStack{
                    Text("PRICING PLANS")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Color(hexString: "#94a3b8"))
                    if !presenter.pricingPlans.isEmpty{
                        Text("\(presenter.pricingPlans.count)")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(Color(hexString: "#475569"))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.white)
                            .clipShape(Capsule())
                    }
                }
                
                    if presenter.pricingPlans.isEmpty{
                        noPlansView
                    }else{
                        ForEach($presenter.pricingPlans){ $plan in
                            pricingPlanCellView(plan: $plan)
                        }
                    }
                        
                    
                
                Button(action: {
                    presenter.addFreePlan()
                }, label: {
                    ZStack{
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color(hexString: "#f5eefe"))
                            .frame(height: 50)
                            .frame(maxWidth: .infinity)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color(hexString: "#e9dbfb"),style: StrokeStyle(lineWidth: 1.5 , dash: [3]))
                            )
                        
                        HStack(spacing: 8){
                            Image(systemName: "plus")
                                .font(.system(size: 14.5))
                            Text("Add plan")
                                .font(.system(size: 14.5, weight: .bold))
                            
                        }.foregroundColor(Color(hexString: "#6d28d9"))
                    }
                })
                
                // MARK: - Temp buttons to create plans
                HStack{
                    Button(action: {
                        presenter.addFreePlan()
                    }, label: {
                        Text("Add Free Plan")
                            .foregroundColor(.red)
                    })
                    Spacer()
                    Button(action: {
                        presenter.addPaidPlan()
                    }, label: {
                        Text("Add Paid Plan")
                            .foregroundColor(.red)
                    })
                }
                // MARK: ---------------------------------------
            }
        }
        var noPlansView: some View{
            ZStack{
                RoundedRectangle(cornerRadius: 18)
                    .fill(.white)
                    .shadow(color: .gray.opacity(0.1), radius: 10, x: 0, y: 14)
                VStack(spacing: 12){
                    ZStack{
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color(hexString: "#f5eefe"))
                            .frame(width: 52, height: 52)
                        
                        Image(systemName: "indianrupeesign")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(Color(hexString: "#7c3aed"))
                    }
                    Text("No plans yet")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.black)
                    
                    Text("Add at least one plan — Free, Demo or Paid — so students know how to enrol.")
                        .font(.system(size: 13))
                        .foregroundColor(Color(hexString: "#475569"))
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 22)
                .padding(.vertical, 30)
            }
            .frame(maxWidth: .infinity)
        }
        
        func pricingPlanCellView(plan: Binding<PricingPlanEntity>) -> some View{
            
            return ZStack{
                RoundedRectangle(cornerRadius: 18)
                    .fill(.white)
                    .shadow(color: .gray.opacity(0.1), radius: 10, x: 0, y: 14)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(plan.wrappedValue.isExpanded ? Color(hexString: "#7c3aed") : .clear , lineWidth: 2)
                    )
                    .padding(.horizontal, 1)
                VStack(spacing: 0){
                    HStack(spacing: 12){
                        ZStack{
                            RoundedRectangle(cornerRadius: 11)
                                .fill(Color(hexString: plan.wrappedValue.selectedPlan?.iconBackgroundColor ?? ""))
                                .frame(width: 38, height: 38)
                            
                            
                            Image(systemName: plan.wrappedValue.selectedPlan?.iconName ?? "")
                                .font(.system(size: 15))
                                .foregroundColor(Color(hexString: plan.wrappedValue.selectedPlan?.iconColor ?? ""))
                        }
                        
                        VStack(alignment: .leading){
                            Text(plan.wrappedValue.productName)
                                .font(.system(size: 15, weight: .bold))
                                .lineLimit(1)
                            HStack{
                                Text(plan.wrappedValue.selectedPlan?.title ?? "")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(Color(hexString: plan.wrappedValue.selectedPlan?.iconColor ?? ""))
                                    .padding(.vertical,2)
                                    .padding(.horizontal, 7)
                                    .background(Color(hexString: plan.wrappedValue.selectedPlan?.iconBackgroundColor ?? ""))
                                    .clipShape(Capsule())
                                
                                if plan.wrappedValue.selectedPlan == .freePlan{
                                    Text("Open access")
                                        .font(.system(size: 12.5, weight: .regular))
                                        .foregroundColor(Color(hexString: "#94a3b8"))
                                }else{
                                    Text(presenter.getvalidityTitle(plan: plan.wrappedValue))
                                        .font(.system(size: 12.5, weight: (plan.wrappedValue.sellingPrice != "") ? .regular : .semibold))
                                        .foregroundColor((plan.wrappedValue.sellingPrice != "") ? Color(hexString: "#94a3b8") : Color(hexString: "#b45309"))
                                        .lineLimit(1)
                                }
                            }
                        }
                        Spacer()
                        if presenter.pricingPlans.count > 1 {
                            Button {
                                presenter.removePlan(id: plan.wrappedValue.id)
                            } label: {
                                Image(systemName: "xmark")
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(hexString: "#94a3b8"))
                            }
                        }
                        Image(systemName: plan.wrappedValue.isExpanded ? "chevron.up" : "chevron.down")
                            .font(.system(size: 18))
                            .foregroundColor(Color(hexString: "#94a3b8"))
                        
                    }.padding(14)
                        .contentShape(.rect)
                        .onTapGesture {
                            presenter.onTapOfPlan(id: plan.wrappedValue.id)
                        }
                    
                    if plan.wrappedValue.isExpanded == true{
                        Divider()
                        VStack(alignment: .leading, spacing: 8){
                            HStack(spacing: 6){
                                Text("Product name")
                                    .foregroundColor(Color(hexString: "#0f172a"))
                                Text("*")
                                    .foregroundColor(Color(hexString: "#ef4444"))
                                Spacer()
                            }
                            .font(.system(size: 14, weight: .semibold))
                            
                            TextField("e.g. JEE Crash Course", text: plan.productName)
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(Color(hexString: "#0f172a"))
                                .padding(15)
                                .background(Color(hexString: "#f1f3f7"))
                                .cornerRadius(14)
                            
                            Text("Auto-named from the title — edit if you like.")
                                .font(.system(size: 12.5, weight: .medium))
                                .foregroundColor(Color(hexString: "#94a3b8"))
                            
                            if plan.wrappedValue.selectedPlan == .paidPlan{
                                HStack(spacing: 6){
                                    Text("Selling price")
                                        .foregroundColor(Color(hexString: "#0f172a"))
                                    Text("*")
                                        .foregroundColor(Color(hexString: "#ef4444"))
                                    Spacer()
                                }
                                .font(.system(size: 14, weight: .semibold))
                                .padding(.top, 8)
                                TextField("e.g. 4999", text: plan.sellingPrice)
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(Color(hexString: "#0f172a"))
                                    .padding(15)
                                    .background(Color(hexString: "#f1f3f7"))
                                    .cornerRadius(14)
                                    .keyboardType(.numberPad)
                                
                                HStack(spacing: 6){
                                    Text("Validity (from join date)")
                                        .foregroundColor(Color(hexString: "#0f172a"))
                                    Text("*")
                                        .foregroundColor(Color(hexString: "#ef4444"))
                                    Spacer()
                                }
                                .font(.system(size: 14, weight: .semibold))
                                .padding(.top, 8)
                                
                                LazyVGrid(columns: columns, alignment: .leading, spacing: 12) {
                                    ForEach(presenter.validityMonths, id: \.self) { item in
                                        Text("\(item) months")
                                            .font(.system(size: 13.5, weight: .bold))
                                            .foregroundColor(
                                                plan.wrappedValue.validity == item ? Color(hexString: "#6d28d9") : Color(hexString: "#475569"))
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 12)
                                            .background(plan.wrappedValue.validity == item ? Color(hexString: "#f5eefe") : Color(hexString: "#f1f3f7"))
                                        
                                            .clipShape(Capsule())
                                            .overlay (
                                                Capsule()
                                                    .stroke(plan.wrappedValue.validity == item ? Color(hexString: "#7c3aed") : .clear, lineWidth: 1.5)
                                            
                                                )
                                            .onTapGesture {
                                                plan.wrappedValue.validity = item
                                            }
                                    }
                                }
                                
                                VStack(alignment: .leading, spacing: 4){
                                    Text("Enable special price")
                                        .font(.system(size: 14.5, weight: .bold))
                                        .foregroundColor(Color(hexString: "#0f172a"))
                                        .padding(.top, 8)
                                    
                                    Toggle(isOn: $presenter.specialPriceToggle, label: {
                                        Text("Time-bound offer — selling price shows struck through")
                                            .font(.system(size: 12))
                                            .foregroundColor(Color(hexString: "#94a3b8"))
                                    })
    //                                .tint(Color(hexString: "#7c3aed"))
                                    .toggleStyle(
                                        SwitchToggleStyle(tint: Color(hexString: "#7c3aed"))
                                    )
                                }
                                
                                if presenter.specialPriceToggle{
                                    ZStack{
                                        RoundedRectangle(cornerRadius: 14)
                                            .fill(Color(hexString: "#eef3ff"))
                                        
                                        VStack(spacing: 14){
                                            
                                            if !plan.wrappedValue.specialPrice.isEmpty, !plan.wrappedValue.sellingPrice.isEmpty{
                                            HStack(spacing: 10){
                                                    Text("₹\(plan.wrappedValue.specialPrice)")
                                                        .font(.system(size: 22, weight: .heavy))
                                                        .foregroundColor(Color(hexString: "#1e40af"))
                                                    Text("₹\(plan.wrappedValue.sellingPrice)")
                                                    .font(.system(size: 14))
                                                    .foregroundColor(Color(hexString: "#94a3b8"))
                                                    .strikethrough(true, color: Color(hexString: "#94a3b8"))
                                                    
                                                    Spacer()
                                                    
                                                if let sellingPrice = Int(plan.wrappedValue.sellingPrice) ,let specialPrice = Int(plan.wrappedValue.specialPrice), sellingPrice > specialPrice{
                                                    Text(presenter.getSpecialPriceOffPercent(plan: plan.wrappedValue))
                                                        .font(.system(size: 11, weight: .heavy))
                                                        .foregroundColor(Color(hexString: "#1e40af"))
                                                        .padding(.horizontal, 9)
                                                        .padding(.vertical, 3)
                                                        .background(Color.white)
                                                        .clipShape(Capsule())
                                                }
                                                }
                                            }
                                            
                                            
                                            HStack(spacing: 6){
                                                Text("Special price")
                                                    .foregroundColor(Color(hexString: "#0f172a"))
                                                Text("*")
                                                    .foregroundColor(Color(hexString: "#ef4444"))
                                                Spacer()
                                            }
                                            .font(.system(size: 14, weight: .semibold))
                                            TextField("e.g. 3499", text: plan.specialPrice)
                                                .font(.system(size: 15, weight: .medium))
                                                .foregroundColor(Color(hexString: "#0f172a"))
                                                .padding(15)
                                                .background(Color(hexString: "#f1f3f7"))
                                                .cornerRadius(14)
                                                .keyboardType(.numberPad)
                                            
                                            
                                            HStack(spacing: 6){
                                                Text("Effective from")
                                                    .foregroundColor(Color(hexString: "#0f172a"))
                                                Text("*")
                                                    .foregroundColor(Color(hexString: "#ef4444"))
                                                Spacer()
                                            }
                                            .font(.system(size: 14, weight: .semibold))
                                            

                                            HStack{
                                                HStack{
                                                    DatePicker(
                                                        "",
                                                        selection: $presenter.specialPriceStartDate,
                                                        displayedComponents: .date
                                                    ).labelsHidden()
                                                    Image(systemName: "calendar")
                                                }
                                                Spacer()
                                                HStack{
                                                    DatePicker(
                                                        "",
                                                        selection: $presenter.specialPriceStartTime,
                                                        displayedComponents: .hourAndMinute
                                                    ).labelsHidden()
                                                    
                                                    Image(systemName: "clock")
                                                }
                                            }
                                            HStack(spacing: 6){
                                                Text("Expire on")
                                                    .foregroundColor(Color(hexString: "#0f172a"))
                                                Text("*")
                                                    .foregroundColor(Color(hexString: "#ef4444"))
                                                Spacer()
                                            }
                                            .font(.system(size: 14, weight: .semibold))
                                            
                                            HStack{
                                                HStack{
                                                    DatePicker(
                                                        "",
                                                        selection: $presenter.specialPriceEndDate,
                                                        displayedComponents: .date
                                                    ).labelsHidden()
                                                    Image(systemName: "calendar")
                                                }
                                                Spacer()
                                                HStack{
                                                    DatePicker(
                                                        "",
                                                        selection: $presenter.specialPriceEndTime,
                                                        displayedComponents: .hourAndMinute
                                                    ).labelsHidden()
                                                    
                                                    Image(systemName: "clock")
                                                }
                                            }
                                        }.padding(14)
                                        
                                    }
                                }
                            }
                                
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
        
        var visibilityView: some View{
            VStack(alignment: .leading, spacing: 10){
                Text("VISIBILITY")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(hexString: "#94a3b8"))
                
                ZStack{
                    RoundedRectangle(cornerRadius: 18)
                        .fill(.white)
                        .shadow(color: .gray.opacity(0.3), radius: 10, x: 0, y: 14)
                    HStack(spacing: 13){
                        Image(systemName: "eye")
                            .font(.system(size: 18))
                            .foregroundColor(Color(hexString: "#94a3b8"))
                            
                            Toggle(isOn: $presenter.listOnStoreToggle, label: {
                                VStack(alignment: .leading){
                                    Text("List on store")
                                        .font(.system(size: 14.5, weight: .semibold))
                                        .foregroundColor(Color(hexString: "#0f172a"))
                                    Text("Show on your public store")
                                        .font(.system(size: 12.5))
                                        .foregroundColor(Color(hexString: "#94a3b8"))
                                }
                            })
    //                        .tint(Color(hexString: "#7c3aed"))
                            .toggleStyle(
                                SwitchToggleStyle(tint: Color(hexString: "#7c3aed"))
                            )
                        
                        
                        
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 13)
                    
                }.frame(maxWidth: .infinity)
                    
                
                ZStack{
                    RoundedRectangle(cornerRadius: 18)
                        .fill(LinearGradient(colors: [Color(hexString: "#8b5cf6"), Color(hexString: "#7c3aed"), Color(hexString: "#c026d3")], startPoint: .topLeading , endPoint: .bottomTrailing))
                        .shadow(color: Color(hexString: "#7c3aed").opacity(0.4), radius: 10, x: 0, y: 10)
                    HStack(spacing: 12){
                        ZStack{
                            RoundedRectangle(cornerRadius: 11)
                                .fill(.white.opacity(0.2))
                                .frame(width: 38, height: 38)
                            Image(systemName: "eye")
                                .font(.system(size: 19))
                                .foregroundColor(.white)
                        }
                        VStack(alignment: .leading){
                            Text("Preview as a student")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                            Text("See how this course will look on your store")
                                .font(.system(size: 12))
                                .foregroundColor(Color(hexString: "#ffffffd9"))
                        }
                        
                        Spacer()
                            
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                        
                        
                    }.padding(.horizontal, 15)
                        .padding(.vertical, 13)
                    
                }.frame(maxWidth: .infinity)
                    .padding(.top, 8)
            }
        }
        
        var summaryView: some View{
            VStack(alignment: .leading, spacing: 10){
                Text("SUMMARY")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(hexString: "#94a3b8"))
                
                ZStack{
                    RoundedRectangle(cornerRadius: 18)
                        .fill(.white)
                        .shadow(color: .gray.opacity(0.1), radius: 10, x: 0, y: 14)
                    VStack(alignment: .leading, spacing: 0){
                        HStack{
                            Text("COURSE INFO")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hexString: "#475569"))
                            Spacer()
                            Button(action: {
                                
                            }, label: {
                                Text("Edit")
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundColor(Color(hexString: "#2563eb"))
                            })
                        }.padding(.horizontal, 16)
                            .padding(.vertical, 12)
                        Divider()
                        
                        VStack(alignment: .leading, spacing: 11){
                            courseInfoCell(title: "Name", content: presenter.productTitleName)
                            courseInfoCell(title: "Category", content: "\(presenter.category) › \(presenter.subCategory)")
                            courseInfoCell(title: "Medium", content: "\(presenter.medium)")
                            courseInfoCell(title: "Curriculum", content: "\(presenter.chapterCount) chapters · \(presenter.lectureCount) lectures")
                        }.padding(16)
                    }
                }
            }
        }
        
        
        /* let category: String = "Category"
         let subCategory: String = "Sub-Category"
         let medium: String = "Medium"
         let chapterCount: Int = 2
         let lectureCount: Int = 2*/
        func courseInfoCell(title: String, content: String) -> some View{
            HStack{
                Text(title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(hexString: "#94a3b8"))
                    .frame(width: 108, alignment: .leading)
                
                Text(content)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(hexString: "#0f172a"))
            }
        }

    }

