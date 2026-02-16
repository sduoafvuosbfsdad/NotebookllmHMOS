@Component
export struct ChatPanel {
  build() {
    Column() {
      Row() {
        Text('聊天')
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