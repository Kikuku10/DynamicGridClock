import SwiftUI


struct ClockGridView: View {
    let date: Date
    
    // --- 持久化存储 ---
    @AppStorage("selectedTheme") var selectedTheme: SaverTheme = .amber
    @AppStorage("customHex") var customHex: String = "#FFB000"
    
    var body: some View {
        let calendar = Calendar.current
        let h = calendar.component(.hour, from: date) % 24
        let m = calendar.component(.minute, from: date)
        let s = calendar.component(.second, from: date)
        
        // 核心颜色判定逻辑
        let finalHex = selectedTheme == .custom ? customHex : selectedTheme.rawValue
        let themeColor = Color(hex: finalHex)
        
        GeometryReader { geo in
            let fontSize = geo.size.width / 20
            
            ZStack {
                // 纯黑背景
                Color.black.edgesIgnoringSafeArea(.all)
                
                // 第一层：基础背景网格 (Static Layer)
                // 使用你指定的 0.2 透明度
                renderGrid(height: geo.size.height / 6) { num in
                    Text(String(format: "%02d", num))
                        .font(.custom("Fusion Pixel 10px Mono zh_hans", size: fontSize))
                        .foregroundColor(themeColor.opacity(0.2))
                }
                
                // 第二层：动态装饰层 (Active Layer)
                renderGrid(height: geo.size.height / 6) { num in
                    ZStack {
                        // 1. 高亮数字 (时、分)
                        if num == h || num == m {
                            Text(String(format: "%02d", num))
                                .font(.custom("Fusion Pixel 10px Mono zh_hans", size: fontSize))
                                .fontWeight(.black)
                                .foregroundColor(themeColor) // 统一单色调高亮
                                // 多层阴影模拟 LED 发光质感
                                .shadow(color: themeColor.opacity(0.8), radius: 4)
                                .shadow(color: themeColor.opacity(0.4), radius: 12)
                        }
                        
                        // 2. 小时括号 [ ]
                        if num == h {
                            Text("[  ]")
                                .font(.custom("Fusion Pixel 10px Mono zh_hans", size: geo.size.width / 23))
                                .foregroundColor(themeColor)
                                .shadow(color: themeColor.opacity(0.8), radius: 4)
                                .shadow(color: themeColor.opacity(0.4), radius: 12)
                                .offset(y: 1.3) // 针对像素字体的垂直对齐微调
                        }
                        
                        // 3. 秒钟下划线
                        if num == s {
                            Text("—")
                                .font(.custom("Fusion Pixel 10px Mono zh_hans", size: geo.size.width / 22))
                                .foregroundColor(themeColor.opacity(0.9))
                                .shadow(color: themeColor.opacity(0.8), radius: 4)
                                .shadow(color: themeColor.opacity(0.4), radius: 12)
                                // 关键改动：基于格子高度的比例来偏移
                                // 0.4 是一个系数，你可以微调它（比如 0.38 或 0.42）来找到像素字体的完美基准线
                                .offset(y: (geo.size.height / 6) * 0.34 )
                        }
                    }
                }
            }
        }
    }
    
    func renderGrid<Content: View>(height: CGFloat, @ViewBuilder content: @escaping (Int) -> Content) -> some View {
        VStack(spacing: 0) {
            ForEach(0..<6, id: \.self) { row in
                HStack(spacing: 0) {
                    ForEach(0..<10, id: \.self) { col in
                        let num = row * 10 + col
                        content(num)
                            // 关键点：让每个格子自动占据 1/10 的空间
                            .frame(maxWidth: .infinity)
                            .frame(height: height)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
    }
}

// --- 实时预览 ---
#Preview {
    TimelineView(.periodic(from: .now, by: 1.0)) { context in
        ClockGridView(date: context.date)
            .frame(width: 800, height: 500)
            .background(Color.black)
    }
}
