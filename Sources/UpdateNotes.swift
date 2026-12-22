import SwiftUI

/// 打开软件时的更新提示：只在本版本第一次打开时弹一次，一句话一条，不铺开写
enum UpdateNotes {
    static let items: [String] = [
        "加工刀路改成可拖动旋转、带 Z 深度的 3D 立体视图，切削橙色、快移灰色虚线",
        "工具箱的 3D 绘图建模补上立体模型图标",
        "建模页改成 Digit 式左右命令栏：左侧草图/拉伸/孔/型腔，右侧建模树/剖切/测量/显示",
        "草图加右侧约束栏、连续绘制开关、网格自动与点选高亮",
        "建模树支持可见、上移、编辑、删除；剖切与体积/重量/尺寸测量已接入",
        "保留四步流程与多工序 G 代码，顶部统一撤销/重做",
        "方腔/圆腔/孔改成真正整腔清料，残料清角按大刀 2D 扫掠差集判断后再二次开粗",
        "DXF/SVG/PLT 导入、程序编辑器、Siemens 宏展开；测量目标改下拉菜单，避免小屏挤成一排",
        "程序模拟只渲染当前行附近代码，播放改 30fps；长程序不再整段代码列表每帧重排",
        "拍照图纸改用全图+分块OCR，小尺寸标注更全；圆孔按附近Ø校正，并识别槽/方腔，识别后可删误判",
        "尺寸公差查询补全 K/M/N/P 孔，并按 GB/T 1800 修正 IT≤8 的 Δ 偏差"
    ]
}

struct UpdateSheet: View {
    let items: [String]
    let onClose: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                Text("更新内容")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(Color(red: 0.106, green: 0.141, blue: 0.192))
                Text(AppInfo.versionTag.trimmingCharacters(in: .whitespaces))
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color(red: 1.0, green: 0.420, blue: 0.102))
                    .clipShape(Capsule())
                Spacer()
            }
            .padding(.bottom, 16)

            ForEach(items, id: \.self) { line in
                HStack(alignment: .top, spacing: 8) {
                    Circle()
                        .fill(Color(red: 1.0, green: 0.420, blue: 0.102))
                        .frame(width: 5, height: 5)
                        .padding(.top, 7)
                    Text(line)
                        .font(.system(size: 14))
                        .foregroundStyle(Color(red: 0.2, green: 0.251, blue: 0.31))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.bottom, 11)
            }

            Spacer(minLength: 10)

            Button(action: onClose) {
                Text("知道了")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(Color(red: 1.0, green: 0.420, blue: 0.102))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
        .padding(20)
        .presentationDetents([.height(380)])
        .presentationDragIndicator(.visible)
    }
}
