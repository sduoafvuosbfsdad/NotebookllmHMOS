@Component
export struct SourcePanel {
  build() {
    Column() {
      Row() {
        Text('资源列表')
          .width('100%')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#E2E8F0')
      }
      .height(60)
      .width('100%')
      .padding({ left:16, right:16 })

      Divider()
        .color('rgba(148, 163, 184, 0.2)')
        .height(3)
        .width('100%')

      Row() {
        Blank()
      }
      .height('100%')
      .width('100%')
    }
  }
}