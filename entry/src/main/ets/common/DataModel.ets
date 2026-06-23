// common/DataModel.ets
export class DeviceData {
  // 照明
  static lightOn: boolean = false;
  static brightness: number = 50;
  static motion: boolean = false;

  // 温湿度
  static temp: number = 24.5;
  static humi: number = 60;
  static acOn: boolean = false;
  static acTemp: number = 26;

  // 门禁
  static doorOpen: boolean = false;
  static locked: boolean = true;
}