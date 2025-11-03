import { RouterMap, RouterModule } from 'basic';
import { CourseCard } from '../components/CourseCard';
import { MessageCard } from '../components/MessageCard';
import { CourseDetailParams, CourseInfo, MessageDetailParams, MessageInfo } from '../types/index';
import { HomePageVM } from '../viewModels/HomePageVM';

@Builder
export function HomePageBuilder() {
  HomePage()
}

@Component
@Entry
struct HomePage {
  vm: HomePageVM = HomePageVM.instance

  aboutToAppear(): void {
    this.vm.getCourseList()
    this.vm.getMessageList()
  }

  build() {
    NavDestination() {
      Scroll() {
        Column({ space: 16 }) {
          // 消息通知区域
          Column({ space: 12 }) {
            Row() {
              Text('消息通知')
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .layoutWeight(1)
              
              Text('查看全部')
                .fontSize(14)
                .fontColor('#007AFF')
                .onClick(() => {
                  // 可以跳转到消息列表页面
                })
            }
            .width('100%')
            .padding({ left: 16, right: 16 })

            // 消息列表
            Column({ space: 8 }) {
              ForEach(this.vm.messageList, (item: MessageInfo, index: number) => {
                MessageCard({
                  messageInfo: item,
                  jumpMessageDetail: () => {
                    RouterModule.push(RouterMap.MESSAGE_PAGE, {
                      messageInfo: item
                    } as MessageDetailParams)
                  }
                })
              }, (item: MessageInfo) => item.id.toString())
            }
            .padding({ left: 16, right: 16 })
          }

          // 课程列表区域
          Column({ space: 12 }) {
            Text('推荐课程')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .width('100%')
              .padding({ left: 16, right: 16 })

            Grid() {
              ForEach(this.vm.courseList, (item: CourseInfo, index: number) => {
                GridItem() {
                  CourseCard({
                    courseInfo: item,
                    jumpCourseDetail: () => {
                      RouterModule.push(RouterMap.COURSE_DETAIL_PAGE, {
                        courseId: item.id,
                        courseTitle: item.title
                      } as CourseDetailParams)
                    }
                  })
                }
              }, (item: CourseInfo) => item.id.toString())
            }
            .columnsTemplate('1fr 1fr')
            .columnsGap(8)
            .rowsGap(8)
            .width('100%')
            .padding({ left: 16, right: 16 })
          }
        }
        .padding({ top: 16, bottom: 16 })
      }
    }.hideTitleBar(true);
  }
}
