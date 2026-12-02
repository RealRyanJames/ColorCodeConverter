import SwiftUI
import Playgrounds


func convert() -> Int {
    let s = Int.random(in: 1..<254 + 1)
    return s
}

func convertHexString(color: Int) -> String {
    
    return String(format: "%02x", color)
}

struct ContentView: View {
    
    
    @State var colorR: Int = 0
    
    @State var colorG: Int = 0
    @State var colorB: Int = 0
    var red: Int = convert()
    var green: Int = convert()
    var blue: Int = convert()
    
    @State private var isReleased: Bool = true
    
    var body: some View {
        
        
        Spacer()
        
        Text(isReleased ? "Show" : "Hide")
        Spacer()
        
        HStack {
            
            Toggle(isOn: $isReleased) {
                
                if (isReleased) {
                    HStack {
                        
                        Text("\(convertHexString(color: self.colorR))")
                        Text("\(convertHexString(color: self.colorG))")
                        Text("\(convertHexString(color: self.colorB))")
                    }
                }
            }}.toggleStyle(.checkbox)
        
        
        Spacer()
        
        HStack {
            
            Spacer()
            
            Text("Color R: \(self.colorR)")
            
            Button("| Generate R |") {
                
                self.colorR = red
                
            }
            
            
            Spacer()
            
            Text("Color G: \(self.colorG)")
            
            Button("| Generate G |") {
                
                self.colorG = green
                
            }
            
            Spacer()
            
            Text("Color B: \(self.colorB)")
            
            Button("| Generate B |") {
                
                self.colorB = blue
                
            }
            
            Spacer()
            
        }
        
    }
}

#Preview {
    ContentView()
}
