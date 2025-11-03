import { Logger, RouterMap, RouterModule } from 'basic';
import { MessageDetailParams } from '../types/index';

@Builder
export function MessagePageBuilder() {
  MessagePage()
}

@Component
struct MessagePage {
  @State messageId: number = 0;
  @State messageTitle: string = '';
  @State messageContent: string = '';
  @State messageTime: string = '';
  @State isRead: boolean = false;

  aboutToAppear(): void {
    const params = RouterModule.getNavParam<MessageDetailParams>(RouterMap.MESSAGE_PAGE)
    if (params?.messageInfo) {
      const messageInfo = params.messageInfo;
      this.messageId = messageInfo.id;
      this.messageTitle = messageInfo.title;
      this.messageContent = messageInfo.content;
      this.messageTime = messageInfo.time;
      this.isRead = messageInfo.isRead;
      Logger.info('MessagePage', `messageId:${this.messageId}, messageTitle:${this.messageTitle}`)
    }
  }

  build() {
    NavDestination() {
      Scroll() {
        Column({ space: 20 }) {
          // 消息标题
          Text(this.messageTitle)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .width('100%')
            .textAlign(TextAlign.Start)

          // 消息时间
          Text(this.messageTime)
            .fontSize(14)
            .fontColor('#666666')
            .width('100%')
            .textAlign(TextAlign.Start)

          // 消息内容
          Text(this.messageContent)
            .fontSize(16)
            .fontColor('#333333')
            .width('100%')
            .textAlign(TextAlign.Start)
            .lineHeight(24)
        }
        .padding(16)
      }
    }
    .title('消息详情')
  }
}