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
      .layoutWeight(1)
      .width('100%')

      //Send Message
      Row() {
        Scroll() {
          TextArea({ placeholder: 'Type a message...' })
            .placeholderColor('#94A3B8')
            .fontColor('#E2E8F0')
            .width('100%')
            .padding({ left: 12, right: 12 })
        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBarColor('#94A3B8')
        .layoutWeight(1)
        .constraintSize({ minHeight: 40, maxHeight: '50%' })
        .backgroundColor('#1E293B')
        .borderRadius(20)
        .margin({ right: 12 })

        Button('Send', { type: ButtonType.Normal })
          .fontColor('#E2E8F0')
          .backgroundColor('#475569')
          .borderRadius(12)
          .width(64)
          .height(40)
      }
      .padding(12)
      .alignItems(VerticalAlign.Bottom)
      .width('100%')
    }
  }
}
