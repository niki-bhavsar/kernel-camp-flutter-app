//
//  ContactManager.swift
//  Runner
//
//  Created by Dhaval Patel on 19/10/24.
//

import Foundation
import Contacts
import UIKit

class ContactManager {
    
    private let store = CNContactStore()
    private var imageData:Data? = nil
    public var completionHandler: ((Bool, String) -> Void)? // No @escaping needed here
    
    func save(params:  Dictionary<String, Any>?) {
        if params == nil {
            return
        }
        
        store.requestAccess(for: .contacts) { granted, error in
            if granted {
                let imageURL = params?["contact_image_url"];
                if imageURL != nil {
                    if let imageUrl = URL(string: imageURL as! String) {
                        self.fetchData(from: imageUrl) { data, error in
                            if let data = data, let image = UIImage(data: data) {
                                // Use the image (e.g., display in an ImageView)
                                DispatchQueue.main.async {
                                    self.imageData = image.jpegData(compressionQuality: 1.0)
                                    self.saveContactStore(data: params!)
                                }
                            } else if let error = error {
                                // Handle the error
                                self.saveContactStore(data: params!)
                                print("Error fetching image: \(error)")
                            }
                        }
                    }
                } else {
                    self.saveContactStore(data: params!);
                }
            } else {
                self.completionHandler?(false, "Contact permission not granted")
                print("Access to contacts was not granted")
            }
        }
    }
    
    private func saveContactStore(data:  Dictionary<String, Any>) {
        // Create a new mutable contact
        let contact = CNMutableContact()
        contact.organizationName = "Kernel Equity"
        
        let name = data["contact_name"];
        if name != nil {
            let fullName = name as! String;
            let nameComponents = fullName.components(separatedBy: " ")
            if nameComponents.count > 1 {
              contact.givenName = nameComponents[0]
              contact.familyName = nameComponents[1]
            } else {
              contact.givenName = fullName
            }
        }
        
        let workEmail = data["contact_work_email"];
        var emailAddresses = [CNLabeledValue<NSString>]()
        if workEmail != nil {
            let email = workEmail as! String;
            emailAddresses.append(CNLabeledValue(label: CNLabelWork, value: email as NSString))
        }
        
        let personalEmail = data["contact_personal_email"];
        if personalEmail != nil {
            let email = personalEmail as! String;
            emailAddresses.append(CNLabeledValue(label: CNLabelHome, value: email as NSString))
        }
        contact.emailAddresses = emailAddresses
        
        let phone = data["contact_phone"];
        if phone != nil {
            let phoneNumber = phone as! String;
            contact.phoneNumbers = [CNLabeledValue(label: CNLabelPhoneNumberMobile, value: CNPhoneNumber(stringValue: phoneNumber))]
        }
        
        let jobTitle = data["contact_job_title"];
        if jobTitle != nil {
            contact.jobTitle = jobTitle as! String;
        }
        
        if let birthDate = (data["contact_birth_date"] as? String) {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"

            if let date = dateFormatter.date(from: birthDate) {
                let calendar = Calendar.current
                contact.birthday =  calendar.dateComponents([.year, .month, .day], from: date)
            }
        }
        
        if let hireDate = (data["contact_hire_date"] as? String) {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"

            if let date = dateFormatter.date(from: hireDate) {
                let calendar = Calendar.current
                let dateComponent =  calendar.dateComponents([.year, .month, .day], from: date)

                let customLabel = "Joining Date @KernelEquity"
                contact.dates.append(CNLabeledValue<NSDateComponents>(label: customLabel, value: dateComponent as NSDateComponents))
            }
        }
        
        // Set the imageData to the contact
        if self.imageData != nil {
            contact.imageData = self.imageData
        }
        
        // Save the contact with the image, job title, and hire date
        let saveRequest = CNSaveRequest()
        saveRequest.add(contact, toContainerWithIdentifier: nil)
        
        do {
            try store.execute(saveRequest)
            self.completionHandler?(true, "Contact saved!")
            print("Contact saved successfully with image, job title, and hire date!")
        } catch {
            self.completionHandler?(false, "Failed to save contact.")
            print("Failed to save the contact: \(error)")
        }
    }
    
    private func fetchData(from url: URL, completion: @escaping (Data?, Error?) -> Void) {
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            completion(data, error)
        }.resume()
    }
    
}
