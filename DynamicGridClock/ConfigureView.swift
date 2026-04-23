import SwiftUI

struct ConfigureView: View {
    @AppStorage("selectedTheme") var selectedTheme: SaverTheme = .amber
    @AppStorage("customHex") var customHex: String = "#FFB000"
    
    var onOK: () -> Void

    // 定义自定义模式下的赛博渐变图标
    private let customGradient = LinearGradient(
        colors: [.black],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    var body: some View {
        VStack(spacing: 0) {
            // 1. 标题
            Text("Settings")
                .font(.system(size: 13, weight: .bold))
                .padding(.bottom, 25)

            // 2. 动态内容区
            VStack(alignment: .leading, spacing: 16) {
                // 第一行：外观选择
                HStack(alignment: .center) {
                    Text("Appearance：")
                        .frame(width: 90, alignment: .trailing)
                    
                    Picker("", selection: $selectedTheme) {
                        ForEach(SaverTheme.allCases, id: \.self) { theme in
                            if theme == .custom {
                                (Text(Image(systemName: "square.fill"))
                                    .foregroundStyle(customGradient)
                                 + Text("  " + theme.displayName))
                                .tag(theme)
                            } else {
                                (Text(Image(systemName: "square.fill"))
                                    .foregroundColor(theme.color)
                                 + Text("  " + theme.displayName))
                                .tag(theme)
                            }
                        }
                    }
                    .labelsHidden()
                    .pickerStyle(PopUpButtonPickerStyle())
                    .frame(width: 160)
                }

                // 第二行：条件显示自定义按钮
                // 只有当用户选择了“自定义”时，取色器才会出现
                if selectedTheme == .custom {
                    HStack(alignment: .center) {
                        Text("custom：")
                            .frame(width: 90, alignment: .trailing)
                        
                        ColorPicker("", selection: Binding(
                            get: { Color(hex: customHex) },
                            set: { newColor in
                                if let hex = newColor.toHex() {
                                    customHex = hex
                                }
                            }
                        ))
                        .labelsHidden()
                        
                        
                    }
                    .transition(.opacity.combined(with: .move(edge: .top))) // 增加一个丝滑的出现动画
                }
            }
            .animation(.spring(), value: selectedTheme) // 状态切换时带弹性动画
            .padding(.bottom, 30)

            Divider()
                .padding(.bottom, 20)

            // 3. 底部按钮区
            HStack {
                Spacer()
                Button("OK") {
                    onOK()
                }
                .keyboardShortcut(.defaultAction)
                .controlSize(.regular)
                .frame(minWidth: 80)
            }
        }
        .padding(24)
        .frame(width: 320) // 因为去掉了预览，宽度可以进一步缩减到更精致的 320
    }
}

// 预览代码
#Preview {
    ConfigureView {
        print("Done")
    }
}
