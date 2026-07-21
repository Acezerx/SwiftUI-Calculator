
import SwiftUI


struct ContentView: View {
    
    
    //States
    
    @State private var displayText="0"
    @State private var firstNumber = 0.0
    
    //Funkcii
    
    func dodadiBroj(_ number:String){
        if displayText == "0"
        {
            displayText = number
        }
        else {
            displayText += number
        }
    }
    
    func znakProverka() -> Bool {
        let lastCharacter = displayText.last(where: { !$0.isWhitespace })
        
        if lastCharacter == "+" ||
           lastCharacter == "-" ||
           lastCharacter == "/"  ||
           lastCharacter == "x" ||
           lastCharacter == "%" ||
           lastCharacter == "."{
            return false
        }
        
        return true
    }
    
    func decimala() -> Bool {
        let currentNumber = displayText.split(separator: " ").last ??   ""
        
        return !currentNumber.contains(".")
    }

    func znakZamena() {
        let parts = displayText.split(separator: " ")
        
        if parts.count == 1 {
            if displayText.hasPrefix("-") {
                displayText.removeFirst()
            } else {
                displayText = "-" + displayText
            }
        }
        else {
            let lastNumber = String(parts.last!)
            
            if lastNumber.hasPrefix("-") {
                displayText.removeLast(lastNumber.count)
                displayText += lastNumber.dropFirst()
            }
            else {
                displayText.removeLast(lastNumber.count)
                displayText += "-" + lastNumber
            }
        }
    }
    
    var body: some View {
        //pozadina
        ZStack{
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack{
                Spacer()
                //Tekstot za gledanje
                TextField("", text:$displayText).foregroundColor(.white)
                    .font(.system(size:70))
                    .multilineTextAlignment(.trailing)
               
                HStack(spacing:20){
                    //Dugminja za stiskanje
                    
                    Button{
                        if displayText.hasSuffix(" + ") || displayText.hasSuffix(" - ") || displayText.hasSuffix(" x ") || displayText.hasSuffix(" / ") || displayText.hasSuffix("%"){
                            displayText.removeLast(3)
                            
                        }
                        else if displayText.count > 1 {
                            displayText = String(displayText.dropLast())
                        }
                        else {
                                displayText = "0"
                            }
                        
                    }label: {
                        Image(systemName: "delete.right")
                    }
                    .font(.system(size:60))
                    
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    
                    Button{
                        znakZamena()
                    }label: {
                        Image(systemName: "plus.forwardslash.minus")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.gray)
                    
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("%"){
                        if displayText != "0" && znakProverka(){
                            displayText += (" % ")
                        }
                    }
                    .font(.system(size:70))
                    
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button{
                        if displayText != "0" && znakProverka(){
                            displayText += " / "
                        }
                    }
                    label: {
                        Image(systemName: "divide")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.mint)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                }
                HStack(spacing:20)
                {
                    Button("7"){
                        dodadiBroj("7")
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.red)
                    
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("8"){
                        dodadiBroj("8")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    
                    .frame(width: 90, height: 90)
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("9"){
                        dodadiBroj("9")
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button(){
                            
                        if displayText != "0" && znakProverka(){
                                displayText += " x "
                            }
                        
            
                    }label: {
                        Image(systemName: "multiply")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    
                    .background(.mint)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    
                }
                HStack(spacing:20)
                {
                    Button("4"){
                        dodadiBroj("4")
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("5"){
                        dodadiBroj("5")
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.red)
                    
                    
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("6"){
                        dodadiBroj("6")
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    
                    .frame(width: 90, height: 90)
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button{
                        if displayText != "0" && znakProverka(){
                                displayText += " - "
                            }
                        
                    }label: {
                        Image(systemName: "minus")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    
                    .frame(width: 90, height: 90)
                    .background(.mint)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    
                }
                HStack(spacing:20)
                {
                    Button("1"){
                        dodadiBroj("1")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    
                    
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("2"){
                        dodadiBroj("2")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("3"){
                        dodadiBroj("3")
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button{
                        if displayText != "0" && znakProverka(){
                                displayText += " + "
                            }
                        
                    }label: {
                        Image(systemName: "plus")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.mint)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    
                }
                HStack(spacing:20)
                {
                    Button("AC"){
                        displayText = "0"
                    }
                    .font(.system(size:43))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("0"){
                        dodadiBroj("0")
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    
                    .frame(width: 90, height: 90)
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("."){
                        if znakProverka() && decimala(){
                            displayText += "."
                        }
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.mint)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    Button("="){
                        
                        let expression = displayText.split(separator: " ")
                            
                            var result = Double(expression[0]) ?? 0
                            
                            var index = 1
                            
                            while index < expression.count {
                                let operation = expression[index]
                                let number = Double(expression[index + 1]) ?? 0
                                
                                if operation == "+" {
                                    result += number
                                }
                                else if operation == "-" {
                                    result -= number
                                }
                                else if operation == "x" {
                                    result *= number
                                }
                                else if operation == "/" {
                                    result /= number
                                }
                                
                                index += 2
                            }
                            
                            if result.truncatingRemainder(dividingBy: 1) == 0 {
                                displayText = String(Int(result))
                            } else {
                                displayText = String(result)
                            }
                        
                    }
                    .font(.system(size:70))
                    .padding()
                    .foregroundStyle(.yellow)
                    .frame(width: 90, height: 90)
                    .background(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 70))
                    
                    
                }
                
                
                
            }.padding()
        }
    }
}

#Preview {
    ContentView()
}
