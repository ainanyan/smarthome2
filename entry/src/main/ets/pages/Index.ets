// Index.ets
import router from '@ohos.router';

@Entry
@Component
struct Index {
  @State deviceCount: number = 6;

  aboutToAppear() {
    // 【重要】在这里初始化所有全局状态，确保其他页面能找到对应的key
    AppStorage.setOrCreate('lightStatus', false);
    AppStorage.setOrCreate('lightBrightness', 50);
    AppStorage.setOrCreate('motionSensor', false);
    AppStorage.setOrCreate('temperature', 24.5);
    AppStorage.setOrCreate('humidity', 60);
    AppStorage.setOrCreate('acStatus', false);
    AppStorage.setOrCreate('acTargetTemp', 26);
    AppStorage.setOrCreate('doorOpen', false);
    AppStorage.setOrCreate('doorLocked', true);
  }

  build() {
    Column() {
      Row() {
        Text('🏠 智能家居')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
        Blank()
        Text(`已接入 ${this.deviceCount} 台`)
          .fontSize(14)
          .fontColor('#999999')
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 20, bottom: 10 })

      Grid() {
        GridItem() { this.Card('🎛️ 控制中心', '#FF6B6B', () => router.pushUrl({ url: 'pages/ControlCenter' })) }
        GridItem() { this.Card('💡 照明中心', '#FECA57', () => router.pushUrl({ url: 'pages/LightingCenter' })) }
        GridItem() { this.Card('🌡️ 温湿度中心', '#54A0FF', () => router.pushUrl({ url: 'pages/TemperatureCenter' })) }
        GridItem() { this.Card('🚪 智能门禁', '#5F27CD', () => router.pushUrl({ url: 'pages/DoorAccess' })) }
      }
      .columnsTemplate('1fr 1fr')
      .rowsGap(16)
      .columnsGap(16)
      .padding(20)
      .layoutWeight(1)

      Text('OpenHarmony 智能家居 v1.0 · 分布式 · 安全')
        .fontSize(12)
        .fontColor('#CCCCCC')
        .padding(10)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }

  @Builder
  Card(title: string, color: string, action: () => void) {
    Column() {
      Circle({ width: 64, height: 64 })
        .fill(color)
        .opacity(0.85)
        .margin({ top: 16 })
      Text(title.split(' ')[0])
        .fontSize(28)
        .position({ x: 18, y: 18 })
      Text(title.split(' ')[1] || '')
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
        .margin({ top: 8, bottom: 16 })
    }
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius(16)
    .shadow({ radius: 8, color: '#00000015', offsetY: 4 })
    .onClick(action)
    .alignItems(HorizontalAlign.Center)
  }
}