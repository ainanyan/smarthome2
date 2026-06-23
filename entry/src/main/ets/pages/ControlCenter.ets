// ControlCenter.ets
import router from '@ohos.router';

@Entry
@Component
struct ControlCenter {
  // 每个 @StorageLink 都加上默认值
  @StorageLink('lightStatus') lightOn: boolean = false;
  @StorageLink('acStatus') acOn: boolean = false;
  @StorageLink('doorOpen') doorOpen: boolean = false;

  build() {
    Column() {
      Row() {
        Text('←')
          .fontSize(28)
          .fontColor('#007AFF')
          .onClick(() => router.back())
        Text('控制中心')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 10 })
        Blank()
        Text('+ 添加')
          .fontSize(16)
          .fontColor('#007AFF')
          .onClick(() => { /* 扩展 */ })
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 15, bottom: 10 })
      .backgroundColor('#FFFFFF')

      List({ space: 12 }) {
        ListItem() {
          Row() {
            Text('客厅灯')
              .fontSize(18)
            Toggle({ type: ToggleType.Switch, isOn: this.lightOn })
              .onChange((isOn: boolean) => { this.lightOn = isOn })
          }
          .width('100%')
          .padding(16)
          .justifyContent(FlexAlign.SpaceBetween)
          .backgroundColor(Color.White)
          .borderRadius(12)
        }

        ListItem() {
          Row() {
            Text('空调')
              .fontSize(18)
            Toggle({ type: ToggleType.Switch, isOn: this.acOn })
              .onChange((isOn: boolean) => { this.acOn = isOn })
          }
          .width('100%')
          .padding(16)
          .justifyContent(FlexAlign.SpaceBetween)
          .backgroundColor(Color.White)
          .borderRadius(12)
        }

        ListItem() {
          Row() {
            Text('智能门禁')
              .fontSize(18)
            Toggle({ type: ToggleType.Switch, isOn: this.doorOpen })
              .onChange((isOn: boolean) => { this.doorOpen = isOn })
          }
          .width('100%')
          .padding(16)
          .justifyContent(FlexAlign.SpaceBetween)
          .backgroundColor(Color.White)
          .borderRadius(12)
        }
      }
      .width('100%')
      .padding(16)
      .layoutWeight(1)

      Column() {
        Text('🔗 联动规则')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .margin({ bottom: 8 })
        Row() {
          Text('当 人体感应 触发 → 打开客厅灯')
            .fontSize(14)
            .fontColor('#666666')
          Text('→')
            .fontSize(18)
            .fontColor('#007AFF')
            .margin({ left: 8 })
        }
        .padding(12)
        .backgroundColor('#F0F4FF')
        .borderRadius(8)
        .width('100%')
      }
      .padding(16)
      .backgroundColor(Color.White)
      .borderRadius(16)
      .margin(16)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }
}