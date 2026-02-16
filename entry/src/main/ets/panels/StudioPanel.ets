@Component
export struct StudioPanel {
  build() {
    Column() {
      // Subtitle Container
      Row() {
        Text('工作室')
          .width('100%')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#E2E8F0')
      }
      .height(60)
      .width('100%')
      .padding({ left:16, right:16 })

      //Divider between containers
      Divider()
        .color('rgba(148, 163, 184, 0.2)')
        .height(3)
        .width('100%')

      Row() {
        Blank() //Temporary fill for the widget
      }
      .height('100%')
      .width('100%')
    }
  }
}