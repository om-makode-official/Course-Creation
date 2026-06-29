//
//  Entity.swift
//  CCCourseCreation_POC
//
//  Created by Sai Krishna on 6/29/26.
//

import Foundation
import SwiftUI


enum CourseCreationTabEnum{
    case courseDetails
    case courseContent
    case pricingPublish
    
    var id: Self{
        return self
    }
    var title: String{
        switch self{
        case .courseDetails:
            return "Course details"
        case .courseContent:
            return "Course content"
        case .pricingPublish:
            return "Pricing & publish"
        }
    }
    var icon:String{
        switch self{
            
        case .courseDetails:
            return "play.circle"
        case .courseContent:
            return "trash"
        case .pricingPublish:
            return "indianrupeesign"
        }
    }
    var description: String{
        switch self{
            
        case .courseDetails:
            return "Tell students what they'll learn."
        case .courseContent:
            return "Add chapters & lectures — upload the files later."
        case .pricingPublish:
            return "Set how students pay, then publish."
        }
    }
}



extension Color {
    init(hexString: String) {
        let hex = hexString.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int = UInt64()
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (r, g, b) = ((int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (r, g, b) = (int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (r, g, b) = (int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (0, 0, 0)
        }
        self.init(red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255)
    }
}

struct PricingPlanEntity: Identifiable{
    let id = UUID()
    var productName: String
    var isExpanded: Bool
    var sellingPrice: String
    var validity: Int = 12
    var specialPrice: String
    var selectedPlan: AddPlanEnum?

}

enum AddPlanEnum{
    case freePlan
    case trialPlan
    case paidPlan
    
    var title: String{
        switch self{
        case .freePlan:
            return "FREE"
        case .trialPlan:
            return "Demo / Trial plan"
        case .paidPlan:
            return "PAID"
        }
    }
    var iconName: String{
        switch self{
        case .freePlan:
            return "star"
        case .trialPlan:
            return "play.circle"
        case .paidPlan:
            return "indianrupeesign"
        }
    }
    var iconColor: String{
        switch self{
        case .freePlan:
            return "#065f46"
        case .trialPlan:
            return ""
        case .paidPlan:
            return "#1e40af"
        }
    }
    var iconBackgroundColor: String{
        switch self{
        case .freePlan:
            return "#ecfdf5"
        case .trialPlan:
            return ""
        case .paidPlan:
            return "#eef3ff"
        }
    }
}
