import { ChatPanel } from '../panels/ChatPanel'
import { SourcePanel } from '../panels/SourcePanel'
import { StudioPanel } from '../panels/StudioPanel'

@Entry
@Component
struct Index {
  @State leftWidth: number = 20
  @State middleWidth: number = 58
  @State rightWidth: number = 20

  private minWidth: number = 10
  private startLeft: number = 0
  private startMiddle: number = 0
  private startRight: number = 0

  private onLeftDragStart(): void {
    this.startLeft = this.leftWidth
    this.startMiddle = this.middleWidth
  }

  private onLeftDrag(deltaX: number): void {
    const delta = deltaX * 0.08
    const newLeft = this.startLeft + delta
    const newMiddle = this.startMiddle - delta
    if (newLeft >= this.minWidth && newMiddle >= this.minWidth) {
      this.leftWidth = newLeft
      this.middleWidth = newMiddle
    }
  }

  private onRightDragStart(): void {
    this.startMiddle = this.middleWidth
    this.startRight = this.rightWidth
  }

  private onRightDrag(deltaX: number): void {
    const delta = deltaX * 0.08
    const newMiddle = this.startMiddle + delta
    const newRight = this.startRight - delta
    if (newMiddle >= this.minWidth && newRight >= this.minWidth) {
      this.middleWidth = newMiddle
      this.rightWidth = newRight
    }
  }

  @Builder
  InvisibleDivider(onStart: () => void, onUpdate: (d: number) => void) {
    Column()
      .width(16)
      .height('100%')
      .gesture(
        PanGesture({ direction: PanDirection.Horizontal })
          .onActionStart(onStart)
          .onActionUpdate((e) => onUpdate(e.offsetX))
      )
  }

  build() {
    Column() {
      Row() {
        Text('超级本')
          .fontSize(50)
          .fontColor('#E2E8F0')
          .fontWeight(FontWeight.Bolder)
      }
      .height(60)
      .width('100%')

      Row() {
        SourcePanel()
          .width(this.leftWidth + '%')
          .constraintSize({ minWidth: '10%' })
          .backgroundColor('#334155')
          .borderRadius(16)

        this.InvisibleDivider(
          () => this.onLeftDragStart(),
          (d: number) => this.onLeftDrag(d)
        )

        ChatPanel()
          .width(this.middleWidth + '%')
          .constraintSize({ minWidth: '10%' })
          .backgroundColor('#334155')
          .borderRadius(16)

        this.InvisibleDivider(
          () => this.onRightDragStart(),
          (d: number) => this.onRightDrag(d)
        )

        StudioPanel()
          .width(this.rightWidth + '%')
          .constraintSize({ minWidth: '10%' })
          .backgroundColor('#334155')
          .borderRadius(16)
      }
      .layoutWeight(1)
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0F172A')
    .expandSafeArea()
    .padding({ left: '2%', right: '2%', top: 16, bottom: 16 })
  }
}
