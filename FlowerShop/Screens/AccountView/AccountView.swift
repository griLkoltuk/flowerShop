//
//  AccountView.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct AccountView: View {
    
    @StateObject var viewModel = AccountViewModel()
    
    var body: some View {
        NavigationView{
            Form{
                Section(header: Text("Personal Info")){
                    TextField("First Name", text: $viewModel.user.firstName)
                        .autocorrectionDisabled()
                    TextField("Last Name", text: $viewModel.user.lastName)
                        .autocorrectionDisabled()
                    TextField("Email", text: $viewModel.user.email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    DatePicker("Birthday", selection: $viewModel.user.birthDate, displayedComponents: .date)
                    
                    Button{
                        viewModel.saveChanges()
                    }label: {
                        Text("Save Changes")
                    }
                }
                
                Section(header: Text("Requests")){
                    Toggle("Add Card", isOn: $viewModel.user.addCard)
                    Toggle("Send anonymously", isOn: $viewModel.user.anonymous)
                }.toggleStyle(SwitchToggleStyle(tint: Color.brand))
                
            }
            .navigationTitle(Text("👤Account"))
        }
        .onAppear() {
            viewModel.retreiveUser()
        }
        .alert(item: $viewModel.alertItem) {
            alertItem in
            Alert(title: alertItem.title,
                  message: alertItem.message,
                  dismissButton: alertItem.dismissButton)
        }
    }
}

#Preview {
    AccountView()
}
