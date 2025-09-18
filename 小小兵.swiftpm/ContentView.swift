import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            // 背景：天空漸層
            LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.4), Color.white]),
                           startPoint: .top,
                           endPoint: .bottom)
            .ignoresSafeArea()
            
            // 背景裝飾圓形（光暈/雲）
            Circle()
                .fill(Color.white.opacity(0.2))
                .frame(width: 150, height: 150)
                .offset(x: -120, y: -250)
            Circle()
                .fill(Color.white.opacity(0.15))
                .frame(width: 100, height: 100)
                .offset(x: 130, y: -200)
            Circle()
                .fill(Color.white.opacity(0.1))
                .frame(width: 200, height: 200)
                .offset(x: 80, y: 250)
            
            // 地面
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(height: 80)
                .offset(y: 350)
            
            VStack(spacing: 20) {
                Spacer()
                
                MinionView()
                    .frame(width: 240, height: 420)
                
                // 小小兵文字：立體黃色 + 黑色描邊
                ZStack {
                    Text("小小兵")
                        .font(.largeTitle.bold())
                        .foregroundColor(.black) // 底層黑色描邊
                        .offset(x: 2, y: 2)
                    
                    Text("小小兵")
                        .font(.largeTitle.bold())
                        .foregroundStyle(
                            LinearGradient(gradient: Gradient(colors: [Color.yellow, Color.orange]),
                                           startPoint: .top,
                                           endPoint: .bottom)
                        )
                        .shadow(color: .black.opacity(0.4), radius: 4, x: 3, y: 3)
                }
                
                Spacer()
            }
        }
    }
}

struct MinionView: View {
    var body: some View {
        ZStack {
            // 褲管 + 腳 + 鞋
            HStack(spacing: 50) {
                VStack(spacing: 0) {
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: 40, height: 25)
                    
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.black)
                        .frame(width: 45, height: 25)
                }
                
                VStack(spacing: 0) {
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: 40, height: 25)
                    
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.black)
                        .frame(width: 45, height: 25)
                }
            }
            .offset(y: 190)
            
            // 身體（恢復成原本的黃色）
            RoundedRectangle(cornerRadius: 80)
                .fill(Color.yellow)
                .frame(width: 200, height: 300)
            
            VStack(spacing: 15) {
                // 毛髮
                HStack(spacing: 20) {
                    HairLine().rotationEffect(.degrees(-20))
                    HairLine()
                    HairLine().rotationEffect(.degrees(20))
                }
                .offset(y: 30)
                
                // 頭部：眼鏡帶 + 眼睛
                ZStack {
                    Rectangle()
                        .fill(Color.gray)
                        .frame(width: 195, height: 10)
                    
                    HStack(spacing: 20) {
                        EyeView()
                        EyeView()
                    }
                }
                .offset(y: 40)
                
                // 嘴巴（微笑弧形）
                ArcShape()
                    .stroke(Color.black, lineWidth: 5)
                    .frame(width: 100, height: 30)
                    .rotationEffect(.degrees(180))
                    .offset(y: 50)
                
                Spacer()
                
                // 褲子
                ZStack {
                    VStack(spacing: 0) {
                        Rectangle()
                            .fill(Color.blue)
                            .frame(width: 200, height: 80)
                        
                        RoundedRectangle(cornerRadius: 40)
                            .fill(Color.blue)
                            .frame(width: 200, height: 70)
                            .offset(y: -35)
                    }
                    .offset(y: -20)
                    
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.black, lineWidth: 2)
                        .frame(width: 60, height: 40)
                        .offset(y: -60)
                    
                    Capsule()
                        .fill(Color(red: 0.0, green: 0.2, blue: 0.6))
                        .frame(width: 18, height: 100)
                        .rotationEffect(.degrees(-30))
                        .offset(x: -70, y: -25)
                        .overlay(
                            Circle()
                                .fill(Color.black)
                                .frame(width: 10, height: 10)
                                .offset(x: -50, y: 10)
                        )
                    
                    Capsule()
                        .fill(Color(red: 0.0, green: 0.2, blue: 0.6))
                        .frame(width: 18, height: 100)
                        .rotationEffect(.degrees(30))
                        .offset(x: 70, y: -25)
                        .overlay(
                            Circle()
                                .fill(Color.black)
                                .frame(width: 10, height: 10)
                                .offset(x: 50, y: 10)
                        )
                }
                .offset(y: 20)
            }
            
            // 手臂 + 手套
            HStack(spacing: 140) {
                VStack {
                    Capsule()
                        .fill(Color(red: 1, green: 0.75, blue: 0.1))
                        .frame(width: 20, height: 70)
                        .offset(x: 10,y: 60)
                        .rotationEffect(.degrees(30))
                    Circle()
                        .fill(Color.black)
                        .frame(width: 28, height: 28)
                        .offset(x: -40,y: 30)
                }
                VStack {
                    Capsule()
                        .fill(Color(red: 1, green: 0.75, blue: 0.1))
                        .frame(width: 20, height: 70)
                        .offset(x: -10, y: 60)
                        .rotationEffect(.degrees(-30))
                    Circle()
                        .fill(Color.black)
                        .frame(width: 28, height: 28)
                        .offset(x: 40, y: 30)
                }
            }
            .offset(y: 40)
        }
    }
}

struct EyeView: View {
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray, lineWidth: 8)
                .frame(width: 70, height: 70)
            
            Circle()
                .fill(Color.white)
                .frame(width: 60, height: 60)
            
            Circle()
                .fill(Color.brown)
                .frame(width: 25, height: 25)
            
            Circle()
                .fill(Color.black)
                .frame(width: 12, height: 12)
            
            Circle()
                .fill(Color.white.opacity(0.8))
                .frame(width: 6, height: 6)
                .offset(x: -4, y: -4)
        }
    }
}

struct ArcShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addArc(center: CGPoint(x: rect.midX, y: rect.midY),
                    radius: rect.width / 2,
                    startAngle: .degrees(0),
                    endAngle: .degrees(180),
                    clockwise: true)
        return path
    }
}

struct HairLine: View {
    var body: some View {
        Rectangle()
            .fill(Color.black)
            .frame(width: 3, height: 30)
    }
}
