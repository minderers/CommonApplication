@Builder
export function ProfilePageBuilder(){
  ProfilePage()
}

@Component
@Entry
struct ProfilePage {
  @State message: string = 'ProfilePage';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
    }
    .height('100%')
  }
}