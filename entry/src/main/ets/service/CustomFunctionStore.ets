import {
  preferences
} from '@kit.ArkData';

import {
  common
} from '@kit.AbilityKit';

import {
  CalculateResult,
  CalculatorService
} from './CalculatorService';


export interface CustomFunctionItem {
  id: number
  name: string
  variable: string
  expression: string
}


export class CustomFunctionStore {
  private static functions:
    CustomFunctionItem[] = []

  private static nextId: number = 1

  private static dataPreferences:
  preferences.Preferences | null = null

  private static initialized:
    boolean = false


  // ==========================================
  // 初始化
  // ==========================================
  static init(
    context: common.UIAbilityContext
  ): void {

    if (
      CustomFunctionStore.initialized
    ) {
      return
    }

    try {

      CustomFunctionStore.dataPreferences =
        preferences.getPreferencesSync(
          context,
          {
            name: 'calculator_functions'
          }
        )

      const storedValue: string =
        CustomFunctionStore
          .dataPreferences
          .getSync(
            'custom_functions',
            ''
          ) as string

      if (storedValue.length > 0) {

        const loadedFunctions:
          CustomFunctionItem[] =
          JSON.parse(
            storedValue
          ) as CustomFunctionItem[]

        CustomFunctionStore.functions =
          loadedFunctions

        // 恢复 nextId
        let maxId: number = 0

        for (
          let i: number = 0;
          i <
            loadedFunctions.length;
          i++
        ) {

          if (
            loadedFunctions[i].id >
              maxId
          ) {
            maxId =
              loadedFunctions[i].id
          }
        }

        CustomFunctionStore.nextId =
          maxId + 1
      }

      CustomFunctionStore.initialized =
        true

    } catch (error) {

      console.error(
        '加载自定义函数失败：' +
          JSON.stringify(error)
      )
    }
  }


  static getAll():
    CustomFunctionItem[] {

    return CustomFunctionStore
      .functions
      .slice()
  }


  static getById(
    id: number
  ): CustomFunctionItem | undefined {

    for (
      let i: number = 0;
      i <
        CustomFunctionStore.functions.length;
      i++
    ) {

      const item:
        CustomFunctionItem =
        CustomFunctionStore.functions[i]

      if (item.id === id) {
        return item
      }
    }

    return undefined
  }


  // ==========================================
  // 保存 / 更新函数
  // ==========================================
  static save(
    name: string,
    variable: string,
    expression: string
  ): string {

    const cleanName: string =
      name.trim()

    const cleanVariable: string =
      variable.trim()

    const cleanExpression: string =
      expression.trim()


    if (cleanName.length === 0) {
      return '请输入函数名称'
    }

    if (
      cleanVariable.length !== 1
    ) {
      return '自变量请输入一个字母，例如 x'
    }

    if (
      cleanExpression.length === 0
    ) {
      return '请输入函数表达式'
    }


    // 用变量 = 1 测试表达式是否合法
    const testExpression: string =
      CustomFunctionStore
        .replaceVariable(
          cleanExpression,
          cleanVariable,
          1
        )

    const testResult:
      CalculateResult =
      CalculatorService.evaluate(
        testExpression
      )

    if (!testResult.success) {
      return (
        '函数表达式无效：' +
          testResult.message
      )
    }


    let existingIndex:
      number = -1

    for (
      let i: number = 0;
      i <
        CustomFunctionStore.functions.length;
      i++
    ) {

      const item:
        CustomFunctionItem =
        CustomFunctionStore.functions[i]

      if (
        item.name === cleanName
      ) {
        existingIndex = i
        break
      }
    }


    // 同名函数 → 更新
    if (existingIndex >= 0) {

      const oldItem:
        CustomFunctionItem =
        CustomFunctionStore
          .functions[
          existingIndex
          ]

      CustomFunctionStore
        .functions[
        existingIndex
        ] = {
        id: oldItem.id,
        name: cleanName,
        variable: cleanVariable,
        expression: cleanExpression
      }

    } else {

      // 新函数
      const newItem:
        CustomFunctionItem = {

        id:
        CustomFunctionStore.nextId,

        name:
        cleanName,

        variable:
        cleanVariable,

        expression:
        cleanExpression
      }

      CustomFunctionStore.nextId =
        CustomFunctionStore.nextId + 1

      CustomFunctionStore
        .functions
        .push(newItem)
    }


    // 保存到磁盘
    CustomFunctionStore.persist()

    return ''
  }


  // ==========================================
  // 删除
  // ==========================================
  static remove(
    id: number
  ): void {

    const newFunctions:
      CustomFunctionItem[] = []

    for (
      let i: number = 0;
      i <
        CustomFunctionStore.functions.length;
      i++
    ) {

      const item:
        CustomFunctionItem =
        CustomFunctionStore.functions[i]

      if (item.id !== id) {
        newFunctions.push(item)
      }
    }

    CustomFunctionStore.functions =
      newFunctions

    CustomFunctionStore.persist()
  }


  // ==========================================
  // 计算自定义函数
  // ==========================================
  static evaluate(
    id: number,
    value: number
  ): CalculateResult {

    const item:
    CustomFunctionItem | undefined =
      CustomFunctionStore.getById(
        id
      )

    if (item === undefined) {

      return {
        success: false,
        value: '',
        message: '函数不存在'
      }
    }


    const expression: string =
      CustomFunctionStore
        .replaceVariable(
          item.expression,
          item.variable,
          value
        )

    return CalculatorService.evaluate(
      expression
    )
  }


  // ==========================================
  // 替换变量
  // ==========================================
  private static replaceVariable(
    expression: string,
    variable: string,
    value: number
  ): string {

    return expression
      .split(variable)
      .join(
        '(' +
          value.toString() +
          ')'
      )
  }


  // ==========================================
  // 写入磁盘
  // ==========================================
  private static async persist(): Promise<void> {

    const pref:
    preferences.Preferences | null =
      CustomFunctionStore
        .dataPreferences

    if (pref === null) {
      return
    }


    try {

      const jsonData: string =
        JSON.stringify(
          CustomFunctionStore
            .functions
        )

      pref.putSync(
        'custom_functions',
        jsonData
      )

      await pref.flush()

    } catch (error) {

      console.error(
        '保存自定义函数失败：' +
          JSON.stringify(error)
      )
    }
  }
}