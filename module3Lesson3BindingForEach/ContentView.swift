import SwiftUI

struct ContentView: View {
    @State var text: String = ""
    var tableData = CardItem.mockData()
    
    
    
    var body: some View {
        VStack {
            
            NavigationView {
                VStack {
                    // Поле ввода на главном экране
                    TextField("Введите текст здесь", text: $text)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                    
                    // Кнопка перехода на второй экран
                    NavigationLink("Перейти на вторую страницу") {
                        SecondView(someText: $text)  // ← Цель перехода
                    }
                }
            }
            
            NavigationView {
                VStack(alignment: .leading) {
                    
                    ForEach(tableData) { item in
                        VStack(alignment: .leading) {
                            Text(item.id)
                            Text(item.title)
                            Text(item.description)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.gray)
                    }
                }
            }
            
            
            
            
            Text("Привет Макс")
                .getFontText(.pacificoRegular, size: 40)
            
            Text("Привет Макс")
                .getFontText(.oswaldVariableFontWght, size: 40)
        }
        .padding()
        .onAppear {
            for family in UIFont.familyNames.sorted() {
                let names = UIFont.fontNames(forFamilyName: family)
                print("Family: \(family) -- Font names: \(names)")
            }
        }
    }
}


struct CardItem: Identifiable {
    var id = UUID().uuidString
    var title: String
    var description: String
    
    static func mockData() -> [CardItem]{
        [
            CardItem( title: "максим", description: "минаков,"),
            CardItem( title: "лариса", description: "минаков,"),
            CardItem( title: "андрей", description: "минаков,"),
            CardItem( title: "богдан", description: "минаков,"),
        ]
    }
}

struct SecondView: View {
    @Binding var someText: String
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Изменить текст") {
                someText = ""
            }
            .buttonStyle(.borderedProminent)
            
            TextField("Редактировать текст", text: $someText)
                .textFieldStyle(.roundedBorder)
                .padding()
            
            Spacer()
        }
        .padding()
    }
}














#Preview {
    ContentView()
}


enum Font: String {
    case oswaldVariableFontWght = "Oswald-VariableFont_wght"
    case pacificoRegular = "Pacifico-Regular"
}

extension Text {
    func getFontText(_ font: Font, size: CGFloat) -> some View {
        self.font(.custom(font.rawValue, size: size))
    }
}
