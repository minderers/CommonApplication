import { MessageInfo } from '../types/index'

@ComponentV2
export struct MessageCard {
  @Param messageInfo: MessageInfo = new MessageInfo()
  @Event jumpMessageDetail: (id: number, title: string) => void = () => {
  }

  build() {
    Row({ space: 12 }) {
      // 消息图标
      Column() {
        Image($r('app.media.message_icon'))
          .width(24)
          .height(24)
      }
      .width(40)
      .height(40)
      .backgroundColor('#f0f0f0')
      .borderRadius(20)
      .justifyContent(FlexAlign.Center)

      // 消息内容
      Column({ space: 4 }) {
        // 消息标题和时间
        Row() {
          Text(this.messageInfo.title)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .maxLines(1)
            .layoutWeight(1)
          
          Text(this.messageInfo.time)
            .fontSize(12)
            .fontColor('#999999')
        }
        .width('100%')

        // 消息内容预览
        Text(this.messageInfo.content)
          .fontSize(14)
          .fontColor('#666666')
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .layoutWeight(1)

      // 未读标记
      if (!this.messageInfo.isRead) {
        Circle({ width: 8, height: 8 })
          .fill('#ff3b30')
          .margin({ left: 8 })
      }
    }
    .padding(12)
    .backgroundColor('#ffffff')
    .borderRadius(8)
    .width('100%')
    .onClick(() => {
      this.jumpMessageDetail(this.messageInfo.id, this.messageInfo.title)
    })
  }
}