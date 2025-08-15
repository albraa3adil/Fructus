//
//  SettingView.swift
//  Fructus
//
//  Created by Albraa Adil on 3/12/23.
//

import SwiftUI

struct SettingsView: View {
    
    //MARK: PROPERTIES
    @Environment(\.presentationMode) var presentationMode
    @AppStorage("isOnboarding") var isOnboarding: Bool = false
    
    //MARK: BODY
    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 20) {
                    //MARK: SECTION 1
                    GroupBox(
                        label:
                            SettingsLabelView(labelTex: "Fructus", labelImage: "info.circle"))
                        {
                            Divider().padding(.vertical, 4)
                            
                            HStack(alignment: .center, spacing: 10) {
                                Image("logo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 80, height: 80)
                                    .cornerRadius(9)
                                
                                Text("Most fruits are naturally low in fat, soduim and calories. None have cholesterol. Fruitrs are sources of many essential nutrients, including potassium, dietary fiber, vaitamins and much more.")
                                    .font(.footnote)
                            }
                        }
                    //MARK: SECTION 2
                    GroupBox(label: SettingsLabelView(labelTex: "Customization", labelImage: "paintbrush")) {
                        Divider().padding(.vertical, 4)
                        
                        Text("If you wish, you can restart the application by toggle the the switch in this box. that way it starts the onboarding process and and you will see the welcome screen again.")
                            .padding(.vertical, 8)
                            .frame(minHeight: 60)
                            .layoutPriority(1)
                            .font(.footnote)
                            .multilineTextAlignment(.leading)
                        
                        Toggle(isOn: $isOnboarding) {
                            if isOnboarding {
                                Text("Restarted".uppercased())
                                    .fontWeight(.bold)
                                    .foregroundColor(.green)
                            } else {
                                Text("Restart".uppercased())
                                    .fontWeight(.bold)
                                    .foregroundColor(Color.secondary)
                                EmptyView()
                            }
                        }
                        .padding()
                        .background(
                            Color(UIColor.tertiarySystemBackground)
                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        )
                    }
                    
                    //MARK: SECTION 3
                    GroupBox(label: SettingsLabelView(labelTex: "Application", labelImage: "apps.iphone")) {
                        
                        SettingsRowView(name: "Developer", content: "John / Jane")
                        
                        SettingsRowView(name: "Designer", content: "Albraa Adil")
                        
                        SettingsRowView(name: "Compatibility", content: "ios 14")
                        
                        SettingsRowView(name: "Website", linkLabel: "google", linkDestination: "google.com")
                        
                        SettingsRowView(name: "Twitter", linkLabel: "@albraa_3adil", linkDestination: "twitter.com/albraa_3adil")
                        
                        SettingsRowView(name: "SwifiUI", content: "2.0")
                        
                        SettingsRowView(name: "Version", content: "1.1.0")
                    }
                    
                    
                }//vstack
                .navigationBarTitle(Text("Settings"), displayMode: .large)
                .navigationBarItems(
                    trailing:
                        Button(action: {
                            presentationMode.wrappedValue.dismiss()
                        }, label: {
                            Image(systemName: "xmark")
                        })
                )
                .padding()
            }//scrollView
        }//navigationView
    }
}

//MARK: PREVIEW
struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .preferredColorScheme(.dark)
    }
}
