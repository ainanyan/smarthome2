// common/DeviceSimulator.ets
import { AppKeys } from './AppKeys'; // 如果你创建了AppKeys，否则直接用字符串

export class DeviceSimulator {
  private static timerId: number = -1;

  // 启动模拟（在首页 aboutToAppear 中调用）
  static start() {
    // 先停止旧模拟，防止重复
    this.stop();

    console.log('✅ [模拟器] 已启动，开始模拟环境数据...');

    // 每 2.5 秒更新一次温湿度和随机设备状态
    this.timerId = setInterval(() => {
      // 1. 模拟温度波动 (22°C ~ 28°C)
      const currentTemp = AppStorage.get<number>('temperature') ?? 24;
      const deltaTemp = (Math.random() - 0.5) * 0.6; // -0.3 ~ +0.3
      let newTemp = Math.min(28, Math.max(22, currentTemp + deltaTemp));
      AppStorage.set('temperature', Math.round(newTemp * 10) / 10);

      // 2. 模拟湿度波动 (45% ~ 75%)
      const currentHum = AppStorage.get<number>('humidity') ?? 60;
      const deltaHum = (Math.random() - 0.5) * 4; // -2 ~ +2
      let newHum = Math.min(75, Math.max(45, currentHum + deltaHum));
      AppStorage.set('humidity', Math.round(newHum));

      // 3. 模拟“人体感应”随机触发（每10秒有20%概率触发，展示联动效果）
      if (Math.random() < 0.05) { // 5%概率触发
        const currentMotion = AppStorage.get<boolean>('motionSensor') ?? false;
        // 模拟人在感应区活动，短暂触发后自动恢复
        AppStorage.set('motionSensor', true);
        console.log('🚨 [模拟器] 检测到人体移动！');
        // 3秒后自动关闭感应（模拟人离开）
        setTimeout(() => {
          AppStorage.set('motionSensor', false);
          console.log('🚨 [模拟器] 人体离开，感应关闭');
        }, 3000);
      }

    }, 2500);
  }

  // 停止模拟（页面销毁时调用）
  static stop() {
    if (this.timerId !== -1) {
      clearInterval(this.timerId);
      this.timerId = -1;
      console.log('⏹️ [模拟器] 已停止');
    }
  }
}