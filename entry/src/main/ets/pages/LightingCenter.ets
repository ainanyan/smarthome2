



// LightingCenter.ets
import router from '@ohos.router';

@Entry
@Component
struct LightingCenter {
  @StorageLink('lightStatus') isLightOn: boolean = false;
  @StorageLink('lightBrightness') lightBrightness: number = 50;
  @StorageLink('motionSensor') isMotionSensor: boolean = false;

  build() {
    Column() {
      Row() {
        Text('←')
          .fontSize(28)
          .fontColor('#007AFF')
          .onClick(() => router.back())
        Text('照明中心')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 10 })
        Blank()
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 15, bottom: 10 })
      .backgroundColor('#FFFFFF')

      Column() {
        Row() {
          Column() {
            Text('客厅灯')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
            Text(this.isLightOn ? '已开启' : '已关闭')
              .fontSize(14)
              .fontColor(this.isLightOn ? '#34C759' : '#FF3B30')
          }
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.isLightOn })
            .onChange((isOn: boolean) => { this.isLightOn = isOn })
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 16 })

        Column() {
          Text('🔆 亮度调节')
            .fontSize(16)
            .margin({ bottom: 10 })
          Slider({
            value: this.lightBrightness,
            min: 0,
            max: 100,
            step: 1
          })
            .onChange((value: number) => { this.lightBrightness = value })
          Row() {
            Text('暗')
              .fontSize(12)
              .fontColor('#999999')
            Blank()
            Text(`${this.lightBrightness}%`)
              .fontSize(12)
              .fontColor('#999999')
            Blank()
            Text('亮')
              .fontSize(12)
              .fontColor('#999999')
          }
          .width('100%')
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 16 })

        Row() {
          Column() {
            Text('👤 人体感应控制')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
            Text('检测到人自动开灯')
              .fontSize(12)
              .fontColor('#999999')
          }
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.isMotionSensor })
            .onChange((isOn: boolean) => { this.isMotionSensor = isOn })
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
      }
      .padding(16)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }
}