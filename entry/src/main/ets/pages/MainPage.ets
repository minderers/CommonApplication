import { TabListItem } from "../types/index";
import { MainPageVM } from "../viewModels/MainPageVM";

@Builder
export function MainPageBuilder() {
  MainPage()
}
@Component
struct MainPage {
  vm: MainPageVM = MainPageVM.instance;
  private controller:TabsController =new TabsController();
  callBackFunc:()=>void = ()=>{
    this.controller.changeIndex(1);
  };
  build(){
    NavDestination() {
      Column() {
        Tabs({
          barPosition: BarPosition.End, index: this.vm.curIndex,
          controller: this.controller
        }) {
          ForEach(this.vm.tabList, (item: TabListItem, index: number) => {
            TabContent() {
              item.component.builder();
            }
            .tabBar(this.tabBarBuilder(item, index))
            .clip(index !== 0)
            .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP]);
          }, (item: TabListItem) => item.label);
        }
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
        .scrollable(false)
        .height('100%')
        .barHeight(48)
        .animationDuration(0)
        .barMode(BarMode.Fixed)
        .onChange((index: number) => {
          this.vm.curIndex = index;
        });
      }
      .backgroundColor(Color.White)
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP]);

    }
  }


  @Builder
  tabBarBuilder(item:TabListItem,index:number) {
    Column() {
      Image(this.vm.curIndex === index ? item.selectedIcon : item.icon).width(24)
        .height(24);
      Text(item.label)
        .fontColor(this.vm.curIndex === index ?
          $r('app.color.primary_blue') : $r('app.color.text_secondary'))
        .fontSize(10)
        .margin({ top: 4 });
    }.width('100%').padding({top:10})

  }

}