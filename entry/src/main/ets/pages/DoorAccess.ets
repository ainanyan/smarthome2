// DoorAccess.ets
import router from '@ohos.router';

@Entry
@Component
struct DoorAccess {
  @StorageLink('doorOpen') doorOpen: boolean = false;
  @StorageLink('doorLocked') isLocked: boolean = true;

  build() {
    Column() {
      Row() {
        Text('←')
          .fontSize(28)
          .fontColor('#007AFF')
          .onClick(() => router.back())
        Text('智能门禁')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 10 })
        Blank()
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 15, bottom: 10 })
      .backgroundColor('#FFFFFF')

      Column() {
        Column() {
          Text(this.doorOpen ? '🚪 门已开启' : '🚪 门已关闭')
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor(this.doorOpen ? '#34C759' : '#FF3B30')
          Text(this.isLocked ? '🔒 已锁定' : '🔓 已解锁')
            .fontSize(16)
            .fontColor('#666666')
            .margin({ top: 6 })
        }
        .width('100%')
        .padding(32)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })

        Button(this.doorOpen ? '关 门' : '开 门')
          .width('80%')
          .height(50)
          .fontSize(20)
          .backgroundColor(this.doorOpen ? '#FF3B30' : '#34C759')
          .borderRadius(25)
          .onClick(() => { this.doorOpen = !this.doorOpen })

        Row() {
          Text('🔐 锁定状态')
            .fontSize(16)
          Toggle({ type: ToggleType.Switch, isOn: this.isLocked })
            .onChange((isOn: boolean) => { this.isLocked = isOn })
        }
        .width('100%')
        .padding(16)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ top: 20 })
        .justifyContent(FlexAlign.SpaceBetween)

        Column() {
          Text('📋 最近记录')
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .margin({ bottom: 8 })
          Text('2026-06-22 14:30  远程开门')
            .fontSize(14)
            .fontColor('#666666')
          Divider().margin(4)
          Text('2026-06-22 13:15  指纹开门')
            .fontSize(14)
            .fontColor('#666666')
        }
        .width('100%')
        .padding(16)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ top: 20 })
        .alignItems(HorizontalAlign.Start)
      }
      .padding(16)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }
}