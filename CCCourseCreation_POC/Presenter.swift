//
//  Presenter.swift
//  CCCourseCreation_POC
//
//  Created by Sai Krishna on 6/29/26.
//

import Foundation


class Presenter: ObservableObject{
    @Published var selectedTab: CourseCreationTabEnum = .courseDetails
    @Published var pricingPlans: [PricingPlanEntity] = []
    @Published var selectedPricingPlan: PricingPlanEntity?
    @Published var isExtended: Bool = false
    @Published var productName: String = ""
    @Published var listOnStoreToggle: Bool = true
    @Published var validityMonths: [Int] = [3, 6, 12, 24]
    @Published var specialPriceToggle: Bool = false
    
    @Published var specialPriceStartDate = Date()
    @Published var specialPriceStartTime = Date()
    @Published var specialPriceEndDate = Date()
    @Published var specialPriceEndTime = Date()
    
    // MARK: - this come from previous screens
    let productTitleName: String = "New Course"
    let category: String = "Category"
    let subCategory: String = "Sub-Category"
    let medium: String = "Medium"
    let chapterCount: Int = 2
    let lectureCount: Int = 2
    // MARK: ---------------------------------------

    
    func addFreePlan(){
        for index in pricingPlans.indices{
            pricingPlans[index].isExpanded = false
        }
        
        pricingPlans.append(PricingPlanEntity(productName: "\(productTitleName) - Free", isExpanded: true, sellingPrice: "", specialPrice: "", selectedPlan: .freePlan))
    }
    func addPaidPlan(){
        for index in pricingPlans.indices{
            pricingPlans[index].isExpanded = false
        }
        
        pricingPlans.append(PricingPlanEntity(productName: "\(productTitleName)", isExpanded: true, sellingPrice: "", specialPrice: "", selectedPlan: .paidPlan))
    }
    
    func onTapOfPlan(id: UUID) {
        for index in pricingPlans.indices {
            if pricingPlans[index].id == id {
                pricingPlans[index].isExpanded.toggle()
            } else {
                pricingPlans[index].isExpanded = false
            }
        }
    }
    func getScreenIndex() -> Int{
        if selectedTab == .courseDetails{
            return 1
        }else if selectedTab == .courseContent{
            return 2
        }else if selectedTab == .pricingPublish{
            return 3
        }
        return 0
     }
    
    func removePlan(id: UUID) {
        pricingPlans.removeAll { $0.id == id }
    }
    
    func getvalidityTitle(plan: PricingPlanEntity) -> String {
        let price = plan.sellingPrice.isEmpty ? "₹—" : "₹\(plan.sellingPrice)"
        let validity = "\(plan.validity)m validity"

        if plan.isExpanded {
            return "\(price) · \(validity)"
        } else if plan.productName.isEmpty {
            return "Add a plan name"
        } else if plan.sellingPrice.isEmpty {
            return "Add a selling price to continue"
        } else {
            return "\(price) · \(validity)"
        }
    }
    
    func getSpecialPriceOffPercent(plan: PricingPlanEntity) -> String {
        guard
            let sellingPrice = Int(plan.sellingPrice),
            let specialPrice = Int(plan.specialPrice),
            sellingPrice > 0
        else {
            return "0% OFF"
        }

        let offer = Int(round((Double(sellingPrice - specialPrice) / Double(sellingPrice)) * 100))
        return "\(offer)% OFF"
    }
}
