// TemperatureCenter.ets
import router from '@ohos.router';

@Entry
@Component
struct TemperatureCenter {
  @StorageLink('temperature') temperature: number = 24.5;
  @StorageLink('humidity') humidity: number = 60;
  @StorageLink('acStatus') acStatus: boolean = false;
  @StorageLink('acTargetTemp') targetTemp: number = 26;
  @State selectedBrandIndex: number = 0;

  private brandOptions: SelectOption[] = [
    { value: '格力' },
    { value: '海尔' },
    { value: '美的' },
    { value: '奥克斯' }
  ];

  build() {
    Column() {
      Row() {
        Text('←')
          .fontSize(28)
          .fontColor('#007AFF')
          .onClick(() => router.back())
        Text('温湿度中心')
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
            Text('🌡️ 温度')
              .fontSize(16)
              .fontColor('#666666')
            Text(`${this.temperature}°C`)
              .fontSize(30)
              .fontWeight(FontWeight.Bold)
          }
          .width('45%')
          .padding(16)
          .backgroundColor('#FFFFFF')
          .borderRadius(16)
          .margin({ right: '5%' })

          Column() {
            Text('💧 湿度')
              .fontSize(16)
              .fontColor('#666666')
            Text(`${this.humidity}%`)
              .fontSize(30)
              .fontWeight(FontWeight.Bold)
          }
          .width('45%')
          .padding(16)
          .backgroundColor('#FFFFFF')
          .borderRadius(16)
        }
        .width('100%')
        .margin({ bottom: 16 })

        Column() {
          Row() {
            Text('❄️ 空调控制')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
            Blank()
            Toggle({ type: ToggleType.Switch, isOn: this.acStatus })
              .onChange((isOn: boolean) => { this.acStatus = isOn })
          }
          .width('100%')
          .margin({ bottom: 16 })

          Row() {
            Text('品牌：')
              .fontSize(16)
            Select(this.brandOptions)
              .selected(this.selectedBrandIndex)
              .onSelect((index: number) => { this.selectedBrandIndex = index })
              .width('60%')
              .height(40)
          }
          .width('100%')
          .margin({ bottom: 16 })

          Row() {
            Text('设定温度：')
              .fontSize(16)
            Slider({
              value: this.targetTemp,
              min: 16,
              max: 30,
              step: 1
            })
              .width('55%')
              .onChange((value: number) => { this.targetTemp = value })
            Text(`${this.targetTemp}°C`)
              .fontSize(16)
              .width('15%')
              .textAlign(TextAlign.End)
          }
          .width('100%')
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