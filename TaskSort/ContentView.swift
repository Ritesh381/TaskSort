//
//  ContentView.swift
//  TaskSort
//
//  Created by Ritesh Prajapati on 13/02/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checklist")
                .font(.system(size: 64))
                .foregroundColor(.blue)
            
            Text("TaskSort")
                .font(.largeTitle)
                .fontWeight(.bold)
                // font color to white
            
            Text("This app runs in your menu bar!")
                .font(.title3)
                .foregroundColor(.secondary)
            
            Text("Look for the ✓ icon in your top menu bar")
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(width: 400, height: 300)
    }
}

#Preview {
    ContentView()
}
