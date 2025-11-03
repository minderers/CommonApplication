@Component
export struct CardComponent {
  @Prop cardData: CardData
  
  build() {
    Column() {
      // 卡片容器
      Column() {
        // 卡片标题
        Text(this.cardData.title)
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .margin({ top: 16, bottom: 8 })
          .width('90%')
          .textAlign(TextAlign.Start)
        
        // 卡片描述
        Text(this.cardData.description)
          .fontSize(14)
          .fontColor('#666666')
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ bottom: 16 })
          .width('90%')
          .textAlign(TextAlign.Start)
        
        // 卡片底部信息
        Row() {
          Text(`ID: ${this.cardData.id}`)
            .fontSize(12)
            .fontColor('#999999')
          
          Blank()
          
          Text(this.cardData.createTime)
            .fontSize(12)
            .fontColor('#999999')
        }
        .width('90%')
        .justifyContent(FlexAlign.SpaceBetween)
        .margin({ bottom: 16 })
      }
      .width('100%')
      .backgroundColor('#FFFFFF')
      .borderRadius(12)
      .shadow({
        radius: 8,
        color: '#1A000000',
        offsetX: 2,
        offsetY: 2
      })
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height(120)
    .padding({ left: 16, right: 16, top: 8, bottom: 8 })
    .onClick(() => {
      // 点击事件通过回调处理
      this.cardData.onClick?.(this.cardData.id, this.cardData.title)
    })
  }
}

// 卡片数据接口
export interface CardData {
  id: number
  title: string
  description: string
  createTime: string
  onClick?: (id: number, title: string) => void
}