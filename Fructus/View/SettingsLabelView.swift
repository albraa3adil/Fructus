//
//  SettingsLabelView.swift
//  Fructus
//
//  Created by Albraa Adil on 3/12/23.
//

import SwiftUI

struct SettingsLabelView: View {
    
    var labelTex: String
    var labelImage: String
    
    var body: some View {
        HStack {
            Text(labelTex.uppercased()).fontWeight(.bold)
            Spacer()
            Image(systemName: labelImage)
        }
    }
}

struct SettingsLabelView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsLabelView(labelTex: "Fructus", labelImage: "info.circle")
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
