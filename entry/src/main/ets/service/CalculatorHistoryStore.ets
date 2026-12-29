import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';

export interface CalculationRecord {
  id: number
  expression: string
  result: string
  time: string
}

export class CalculatorHistoryStore {
  private static records: CalculationRecord[] = []
  private static nextId: number = 1

  private static dataPreferences:
  preferences.Preferences | null = null

  private static initialized: boolean = false


  // ==========================================
  // 初始化：从磁盘读取历史记录
  // ==========================================
  static init(
    context: common.UIAbilityContext
  ): void {

    if (CalculatorHistoryStore.initialized) {
      return
    }

    try {
      CalculatorHistoryStore.dataPreferences =
        preferences.getPreferencesSync(
          context,
          {
            name: 'calculator_history'
          }
        )

      const storedValue: string =
        CalculatorHistoryStore
          .dataPreferences
          .getSync(
            'history_records',
            ''
          ) as string

      if (storedValue.length > 0) {
        const loadedRecords:
          CalculationRecord[] =
          JSON.parse(
            storedValue
          ) as CalculationRecord[]

        CalculatorHistoryStore.records =
          loadedRecords

        // 重新计算 nextId，避免重启后 ID 重复
        let maxId: number = 0

        for (
          let i: number = 0;
          i < loadedRecords.length;
          i++
        ) {
          if (
            loadedRecords[i].id >
              maxId
          ) {
            maxId =
              loadedRecords[i].id
          }
        }

        CalculatorHistoryStore.nextId =
          maxId + 1
      }

      CalculatorHistoryStore.initialized =
        true

    } catch (error) {
      console.error(
        '加载计算历史失败：' +
          JSON.stringify(error)
      )
    }
  }


  // ==========================================
  // 添加历史
  // ==========================================
  static add(
    expression: string,
    result: string
  ): void {

    const record: CalculationRecord = {
      id: CalculatorHistoryStore.nextId,
      expression: expression,
      result: result,
      time: new Date().toLocaleString()
    }

    CalculatorHistoryStore.nextId =
      CalculatorHistoryStore.nextId + 1

    CalculatorHistoryStore.records.unshift(
      record
    )

    // 最多保存 100 条
    if (
      CalculatorHistoryStore.records.length >
        100
    ) {
      CalculatorHistoryStore.records.pop()
    }

    CalculatorHistoryStore.persist()
  }


  // ==========================================
  // 获取全部
  // ==========================================
  static getAll():
    CalculationRecord[] {

    return CalculatorHistoryStore
      .records
      .slice()
  }


  // ==========================================
  // 删除单条
  // ==========================================
  static remove(
    id: number
  ): void {

    const newRecords:
      CalculationRecord[] = []

    for (
      let i: number = 0;
      i <
        CalculatorHistoryStore.records.length;
      i++
    ) {

      const item: CalculationRecord =
        CalculatorHistoryStore.records[i]

      if (item.id !== id) {
        newRecords.push(item)
      }
    }

    CalculatorHistoryStore.records =
      newRecords

    CalculatorHistoryStore.persist()
  }


  // ==========================================
  // 清空
  // ==========================================
  static clear(): void {

    CalculatorHistoryStore.records = []

    CalculatorHistoryStore.persist()
  }


  // ==========================================
  // 写入磁盘
  // ==========================================
  private static async persist(): Promise<void> {

    const pref:
    preferences.Preferences | null =
      CalculatorHistoryStore
        .dataPreferences

    if (pref === null) {
      return
    }

    try {
      const jsonData: string =
        JSON.stringify(
          CalculatorHistoryStore.records
        )

      pref.putSync(
        'history_records',
        jsonData
      )

      await pref.flush()

    } catch (error) {
      console.error(
        '保存计算历史失败：' +
          JSON.stringify(error)
      )
    }
  }
}