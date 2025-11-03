import { RouterMap, RouterModule } from 'basic'

@Entry
@ComponentV2
struct Index {
  navStack: NavPathStack = RouterModule.getStack()

  aboutToAppear(): void {
    setTimeout(() => {
      RouterModule.replace(RouterMap.LAUNCH_PAGE)
    },3000)
  }
  build() {
    Navigation(this.navStack){
    }
    .hideTitleBar(true)
    .hideNavBar(true)
    .mode(NavigationMode.Stack)
    .backgroundColor("#235EC1")
    .height('100%')
    .width('100%');
  }
}