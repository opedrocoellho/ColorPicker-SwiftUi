//
//  ContentView.swift
//  Desafio-CoresPicker
//
//  Created by COTEMIG on 08/09/25.
//

import SwiftUI

struct ContentView: View {
    @State  var vermelhoIntensidade: Double = 0.5
    @State  var azulIntensidade: Double = 0.5
    @State  var verdeIntensidade: Double = 0.5
    @State  var opacidade: Double = 1.0
    
    var body: some View {
        VStack {
            
            Text("Color Picker")
                .font(.largeTitle)
                .padding()
            Circle()
                .fill(Color(red: vermelhoIntensidade,green: verdeIntensidade, blue: azulIntensidade))
                .opacity(opacidade)
                .frame(width: 200, height: 200)
                .padding()
            VStack(spacing: 20){
                HStack{
                    Text("Vermelho: \(Int(vermelhoIntensidade * 255))")
                    Slider(value: $vermelhoIntensidade )
                }
                HStack{
                    Text("Verde: \(Int(verdeIntensidade * 255))")
                    Slider(value: $verdeIntensidade)
                }
                HStack{
                    Text("Azul: \(Int(azulIntensidade * 255))")
                    Slider(value: $azulIntensidade)
                }
                HStack{
                    Text("Opacidade: \(Int(opacidade * 255))")
                    Slider(value: $opacidade)
                }

            }
            
            
        }
        
        
    }
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    }
}
