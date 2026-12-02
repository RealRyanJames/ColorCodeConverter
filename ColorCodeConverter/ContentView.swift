import SwiftUI
import Playgrounds


func convert() -> Int {
    let s = Int.random(in: 1..<254 + 1)
    return s
}

class RandomnessColored {
    
    @State var color: [String] = ["red", "green", "blue"]

    public func Get() -> String? {
        
        return self.color.randomElement()
    
    }
}

class NameOfCreator {
    
    @State var nameOfUser: String = "User of UI"
    @State var isShowed: Bool = true
    
    init(iconUser: String, isShowing: Bool) {
        
        self.nameOfUser = iconUser
        
        self.isShowed = isShowing
    }
    
    public func getName() -> String {
        
        return self.nameOfUser
    }
}

func convertHexString(color: Int) -> String {
    
    return String(format: "%02x", color)
}

protocol APPDATA {
    
    func CVersion() -> String
}

struct UIData: APPDATA {
    
    public func CVersion() -> String {
        return "v1.0.0"
    }
}

func show(isShow: Bool) -> Bool {
    
    if (isShow) {
        return true
    }
    
    return false
}

protocol Views {
    
    func GetCreatedColor() -> Void
}

struct ListShown: Views {
    
    func GetCreatedColor() -> Void {
        
    }
}


struct ContentView: View {
    
    
    @State var colorR: Int = 0
    @State var isRunning = true
    
    @State var colorG: Int = 0
    @State var colorB: Int = 0
    var red: Int = convert()
    var green: Int = convert()
    var blue: Int = convert()
    @State var name = NameOfCreator(iconUser: "Ryan", isShowing: true)
    
    @State var showUIEnable = true
    
    @State private var isReleased: Bool = true
    
    
    var body: some View {
        
        
        Spacer()
        
        VStack {
            
            Text(isReleased ? String(name.nameOfUser.uppercased()) : String("No User Found"))
                .padding()
        }
        
        Group {
            
            let i = 0
        
            HStack {
                
                Text("\(i + 1): Red")
                Text("\(i + 2): Green")
                Text("\(i + 3): Blue")
                    .padding()
            }
        }
        
        Text("Hex Conversion App UI".uppercased()).foregroundColor(.white)
            .font(.title)
            .bold()
            .padding()
            .overlay(RoundedRectangle(cornerRadius: 10)
                .stroke(.white, lineWidth: 4)
            )
        
        let col = RandomnessColored()
        
        if (col.Get() == "red") {
            
            Text("Your Current Version: v1.0.0")
                .font(.title2)
                .bold()
                .padding()
                .foregroundColor(.red)
        }
        
        else if (col.Get() == "blue") {
            
            Text("Your Current Version: v1.0.0")
                .font(.title2)
                .bold()
                .padding()
                .foregroundColor(.blue)
        }
        
        
        else {
            
            if (col.Get() == "green") {
                
                Text("Your Current Version: v1.0.0")
                    .font(.title2)
                    .bold()
                    .padding()
                    .foregroundColor(.green)
            }
        }
        
        
        Text(isReleased ? "Show" : "Hide")
        
        
        HStack {
            
            Toggle(isOn: $isReleased) {
                
                if (isReleased) {
                    
                    HStack {
                        
                        Text("\(convertHexString(color: self.colorR))")
                            .foregroundColor(Color.red)
                        Text("\(convertHexString(color: self.colorG))")
                            .foregroundColor(Color.green)
                        Text("\(convertHexString(color: self.colorB))")
                            .foregroundColor(Color.blue)
                    }
                }
                
            }}.toggleStyle(.checkbox)
        
        Spacer()
        
        HStack {
            
            Spacer()
            
            Text("Color R: \(self.colorR)").foregroundColor(Color.red)
            
            Button("| Generate R |") {
                
                self.colorR = red
            }
            
            Spacer()
            
            Text("Color G: \(self.colorG)").foregroundColor(Color.green)
            
            Button("| Generate G |") {
                
                self.colorG = green
            }
            
            Spacer()
            
            Text("Color B: \(self.colorB)").foregroundColor(Color.blue)
            
            Button("| Generate B |") {
                
                self.colorB = blue
            }
            
            Spacer()
        }
        VStack {
            
            Text(isReleased ? "Running: " +  String(isRunning) : "Not Running: " + String(isRunning))
                .padding()
        }
    }
    
}

#Preview {
    ContentView()
}
