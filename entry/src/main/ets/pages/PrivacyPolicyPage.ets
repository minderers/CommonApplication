import {PreferenceUtil,RouterModule,RouterMap,AppStorageMap} from 'basic'
import  common  from "@ohos.app.ability.common"
@Builder
export function PrivacyPolicyPageBuilder(){
  PrivacyPolicyPage()
}
@ComponentV2
struct PrivacyPolicyPage{
  build() {
    NavDestination(){
      Scroll(){
        Column(){
          Column(){
            Image($r('app.media.startIcon')).width(72).height(72).margin({top:136}).borderRadius(16)
            Text('学途')
              .fontSize(30)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.font_primary'))
              .margin({top:24})
            Text('业务描述').fontSize(14).fontColor($r('app.color.font_secondary')).margin({top:2})
          }

          Column(){
            Image($r('app.media.ic_privacy')).width(24).height(24)
            Text('隐私协议'){
              Span('本应用商')
              Span('联网').fontWeight(FontWeight.Medium).fontColor($r('app.color.font_primary'))
              Span(',调用')
              Span('XX').fontWeight(FontWeight.Medium).fontColor($r('app.color.font_primary'))
              Span('、')
              Span('XX').fontWeight(FontWeight.Medium).fontColor($r('app.color.font_primary'))
              Span('权限，仅用于保障核心功能正常运行。我们承诺不收集、存储或分享任何可识别您个人身份的信息，所有权限调用均在本地完成，不会上传至服务器，确保您的隐私安全。')
            }
            .fontSize(14)
            .lineHeight(20)
            .maxLines(10)
            .margin({top:4})


            Row({space:12}) {
              Button('取消')
                .layoutWeight(1)
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor('#E84026')
                .backgroundColor($r('app.color.background_secondary'))
                .onClick(() => {
                  let context: common.UIAbilityContext = getContext(this) as common.UIAbilityContext;
                  context.terminateSelf()
                })
              Button('同意')
                .layoutWeight(1)
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.font_on_primary'))
                .backgroundColor('#E84026')
                .onClick(() => {
                  PreferenceUtil.getInstance().get(AppStorageMap.PRIVACY_POLICY_KEY,'1')
                  RouterModule.replace(RouterMap.MAIN_PAGE)
                })

            }.margin({top:16})
          }
        }.height('100%').padding({left:16,right:16}).justifyContent(FlexAlign.SpaceBetween)
      }.scrollBar(BarState.Off).edgeEffect(EdgeEffect.Spring)
    }.hideTitleBar(true).expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
  }
}