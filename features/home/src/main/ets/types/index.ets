@ObservedV2
export class CourseInfo{
  @Trace id:number = 0
  @Trace title: string = ''
  @Trace instructor: string = ''
  @Trace thumbnail: ResourceStr = ''
  @Trace rating: number = 0
}

@ObservedV2
export class MessageInfo{
  @Trace id:number = 0
  @Trace title: string = ''
  @Trace content: string = ''
  @Trace time: string = ''
  @Trace isRead: boolean = false
}

export interface CourseDetailParams{
  courseId: number;
  courseTitle: string
}

export interface MessageDetailParams{
  messageInfo: MessageInfo;
}