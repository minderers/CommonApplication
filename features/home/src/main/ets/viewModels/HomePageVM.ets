import { Logger } from 'basic';
import { CourseInfo, MessageInfo } from '../types/index';

@ObservedV2
export class HomePageVM {
  @Trace courseList: CourseInfo[] = []
  @Trace messageList: MessageInfo[] = []
  private static _instance: HomePageVM;

  public static get instance() {
    if (!HomePageVM._instance) {
      HomePageVM._instance = new HomePageVM();
    }
    return HomePageVM._instance;
  }

  public getCourseList(): void {
    // 生成一组课程数据
    const list: CourseInfo[] = [
      {
        id: 1,
        title: 'Java编程入门',
        instructor: '张老师',
        thumbnail: $r('app.media.course1'),
        rating: 4.5
      },
      {
        id: 2,
        title: 'Python数据分析',
        instructor: '李老师',
        thumbnail: $r('app.media.course2'),
        rating: 4.8
      },
      {
        id: 3,
        title: 'Web前端开发',
        instructor: '王老师',
        thumbnail: $r('app.media.course3'),
        rating: 4.6
      }
    ];
    // 遍历集合
    this.courseList = list.map((item: CourseInfo) => {
      const courseInfo = new CourseInfo();
      courseInfo.id = item.id;
      courseInfo.title = item.title;
      courseInfo.instructor = item.instructor;
      courseInfo.thumbnail = item.thumbnail;
      courseInfo.rating = item.rating;
      return courseInfo;
    });
    Logger.info('HomePageVM', `getCourseList 成功，长度为:${this.courseList.length}`);
  }

  public getMessageList(): void {
    // 生成一组消息数据
    const list: MessageInfo[] = [
      {
        id: 1,
        title: '系统通知',
        content: '系统将于今晚进行维护，请提前保存好您的工作',
        time: '2024-10-29 10:30',
        isRead: false
      },
      {
        id: 2,
        title: '课程更新',
        content: '您关注的课程《Python数据分析》已更新新章节',
        time: '2024-10-28 15:20',
        isRead: true
      },
      {
        id: 3,
        title: '学习提醒',
        content: '您有未完成的课程作业，请及时完成',
        time: '2024-10-27 09:15',
        isRead: false
      }
    ];
    // 遍历集合
    this.messageList = list.map((item: MessageInfo) => {
      const messageInfo = new MessageInfo();
      messageInfo.id = item.id;
      messageInfo.title = item.title;
      messageInfo.content = item.content;
      messageInfo.time = item.time;
      messageInfo.isRead = item.isRead;
      return messageInfo;
    });
    Logger.info('HomePageVM', `getMessageList 成功，长度为:${this.messageList.length}`);
  }
}