import {
  CustomFunctionItem,
  CustomFunctionStore
} from '../service/CustomFunctionStore';

import {
  CalculateResult
} from '../service/CalculatorService';

import {
  common
} from '@kit.AbilityKit';

import {
  CalculatorHistoryStore
} from '../service/CalculatorHistoryStore';

@Component
export struct CustomFunctionPage {
  @State functionName: string = 'f'
  @State variable: string = 'x'
  @State functionExpression: string = 'x^2+2×x+1'

  @State xValue: string = ''
  @State output: string = ''

  @State selectedId: number = -1
  @State functions: CustomFunctionItem[] = []

  aboutToAppear(): void {
    const context =
      getContext(this) as
        common.UIAbilityContext

    CustomFunctionStore.init(
      context
    )

    CalculatorHistoryStore.init(
      context
    )

    this.refresh()
  }

  private refresh(): void {
    this.functions = CustomFunctionStore.getAll()
  }

  // =========================
  // 表达式快捷输入按钮
  // =========================
  @Builder
  private SymbolButton(text: string) {
    Text(text)
      .width(38)
      .height(36)
      .textAlign(TextAlign.Center)
      .fontSize(15)
      .fontWeight(FontWeight.Medium)
      .fontColor('#3563E9')
      .backgroundColor('#EEF4FF')
      .borderRadius(11)
      .onClick(() => {
        this.functionExpression += text
      })
  }

  private formatMathExpression(
    expression: string
  ): string {
    let result: string = ''
    let i: number = 0

    while (i < expression.length) {
      const ch: string = expression.charAt(i)

      // =====================================
      // 幂运算显示
      // x^2  → x²
      // x^10 → x¹⁰
      // x^-2 → x⁻²
      // =====================================
      if (ch === '^') {
        i++

        let exponent: string = ''

        // 只有 ^ 后第一个字符才允许是 + 或 -
        if (i < expression.length) {
          const sign: string =
            expression.charAt(i)

          if (
            sign === '+' ||
              sign === '-'
          ) {
            exponent +=
            this.toSuperscript(sign)

            i++
          }
        }

        // 后面只读取连续数字
        while (i < expression.length) {
          const exponentChar: string =
            expression.charAt(i)

          if (
            exponentChar >= '0' &&
              exponentChar <= '9'
          ) {
            exponent +=
            this.toSuperscript(
              exponentChar
            )

            i++
          } else {
            break
          }
        }

        // ^ 后如果没有合法数字，则保留 ^
        if (exponent.length === 0) {
          result += '^'
        } else {
          result += exponent
        }

        continue
      }

      // =====================================
      // 乘法显示
      // 2×x → 2x
      // 2*x → 2x
      // x×x → x·x
      // =====================================
      if (
        ch === '×' ||
          ch === '*'
      ) {
        const previous: string =
          i > 0
            ? expression.charAt(i - 1)
            : ''

        const next: string =
          i + 1 < expression.length
            ? expression.charAt(i + 1)
            : ''

        // 数字乘变量时省略乘号
        if (
          previous >= '0' &&
            previous <= '9' &&
            this.isLetter(next)
        ) {
          // 2×x → 2x
        } else {
          result += '·'
        }

        i++
        continue
      }

      // 除法显示
      if (ch === '/') {
        result += '÷'
        i++
        continue
      }

      result += ch
      i++
    }

    // =====================================
    // 运算符两侧增加空格
    // =====================================
    result = result
      .split('+').join(' + ')
      .split('-').join(' − ')

    return result
  }

  private toSuperscript(
    value: string
  ): string {
    switch (value) {
      case '0':
        return '⁰'
      case '1':
        return '¹'
      case '2':
        return '²'
      case '3':
        return '³'
      case '4':
        return '⁴'
      case '5':
        return '⁵'
      case '6':
        return '⁶'
      case '7':
        return '⁷'
      case '8':
        return '⁸'
      case '9':
        return '⁹'
      case '+':
        return '⁺'
      case '-':
        return '⁻'
      default:
        return value
    }
  }

  private isLetter(
    value: string
  ): boolean {
    return (
      (value >= 'a' && value <= 'z') ||
        (value >= 'A' && value <= 'Z')
    )
  }

  build() {
    NavDestination() {
      Scroll() {
        Column({ space: 16 }) {

          // =====================================
          // 函数创建区域
          // =====================================
          Column({ space: 16 }) {

            Text('创建自定义函数')
              .fontSize(21)
              .fontWeight(FontWeight.Bold)
              .fontColor('#182431')
              .width('100%')

            // 函数名与变量放在同一行
            Row({ space: 12 }) {

              Column({ space: 7 }) {
                Text('函数名称')
                  .fontSize(13)
                  .fontColor('#667085')
                  .width('100%')

                TextInput({
                  placeholder: 'f',
                  text: this.functionName
                })
                  .height(44)
                  .fontSize(17)
                  .textAlign(TextAlign.Center)
                  .maxLength(1)
                  .backgroundColor('#F7F8FA')
                  .borderRadius(13)
                  .onChange((value: string) => {
                    this.functionName = value
                    this.selectedId = -1
                  })
              }
              .width('47%')

              Column({ space: 7 }) {
                Text('自变量')
                  .fontSize(13)
                  .fontColor('#667085')
                  .width('100%')

                TextInput({
                  placeholder: 'x',
                  text: this.variable
                })
                  .height(44)
                  .fontSize(17)
                  .textAlign(TextAlign.Center)
                  .maxLength(1)
                  .backgroundColor('#F7F8FA')
                  .borderRadius(13)
                  .onChange((value: string) => {
                    this.variable = value
                    this.selectedId = -1
                  })
              }
              .width('47%')
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)


            // 表达式
            Column({ space: 8 }) {
              Text('函数表达式')
                .fontSize(13)
                .fontColor('#667085')
                .width('100%')

              TextInput({
                placeholder: '例如 x^2+2×x+1',
                text: this.functionExpression
              })
                .height(50)
                .fontSize(17)
                .backgroundColor('#F7F8FA')
                .borderRadius(14)
                .padding({
                  left: 14,
                  right: 14
                })
                .onChange((value: string) => {
                  this.functionExpression = value
                  this.selectedId = -1
                })
            }
            .width('100%')


            // =====================================
            // 数学符号快捷键
            // =====================================
            Column({ space: 9 }) {
              Text('快捷输入')
                .fontSize(12)
                .fontColor('#98A2B3')
                .width('100%')

              Row() {
                this.SymbolButton(this.variable)
                this.SymbolButton('+')
                this.SymbolButton('-')
                this.SymbolButton('×')
                this.SymbolButton('÷')
                this.SymbolButton('^')
                this.SymbolButton('(')
                this.SymbolButton(')')
              }
              .width('100%')
              .justifyContent(FlexAlign.SpaceBetween)
            }
            .width('100%')


            // =====================================
            // 函数预览
            // =====================================
            Column({ space: 7 }) {
              Text('函数预览')
                .fontSize(12)
                .fontColor('#98A2B3')
                .width('100%')

              Text(
                this.functionName +
                  '(' +
                  this.variable +
                  ') = ' +
                  this.formatMathExpression(
                    this.functionExpression
                  )
              )
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .fontColor('#344054')
                .width('100%')
            }
            .width('100%')
            .padding(14)
            .backgroundColor('#F4F3FF')
            .borderRadius(14)


            Button('保存函数')
              .width('100%')
              .height(48)
              .fontSize(16)
              .backgroundColor('#3563E9')
              .borderRadius(16)
              .onClick(() => {
                const error: string =
                  CustomFunctionStore.save(
                    this.functionName,
                    this.variable,
                    this.functionExpression
                  )

                if (error.length > 0) {
                  this.output = error
                } else {
                  this.output = '函数保存成功'
                  this.refresh()
                }
              })

          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // =====================================
          // 已保存函数
          // =====================================
          Column({ space: 12 }) {

            Row() {
              Text('已保存函数')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor('#182431')

              Blank()

              Text(
                this.functions.length.toString() +
                  ' 个函数'
              )
                .fontSize(12)
                .fontColor('#98A2B3')
            }
            .width('100%')

            if (this.functions.length === 0) {

              Column({ space: 8 }) {
                Text('fx')
                  .fontSize(30)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#98A2B3')

                Text('暂无自定义函数')
                  .fontSize(14)
                  .fontColor('#98A2B3')

                Text('创建并保存函数后会显示在这里')
                  .fontSize(12)
                  .fontColor('#B2BAC7')
              }
              .width('100%')
              .padding({
                top: 20,
                bottom: 20
              })
              .alignItems(HorizontalAlign.Center)

            } else {

              ForEach(
                this.functions,
                (item: CustomFunctionItem) => {
                  Row({ space: 10 }) {

                    Column({ space: 5 }) {

                      Text(
                        item.name +
                          '(' +
                          item.variable +
                          ')'
                      )
                        .fontSize(17)
                        .fontWeight(FontWeight.Bold)
                        .fontColor('#182431')

                      Text(
                        '= ' +
                          this.formatMathExpression(
                            item.expression
                          )
                      )
                        .fontSize(14)
                        .fontColor('#667085')
                    }
                    .layoutWeight(1)
                    .alignItems(HorizontalAlign.Start)
                    .onClick(() => {
                      this.selectedId = item.id
                      this.functionName = item.name
                      this.variable = item.variable
                      this.functionExpression =
                        item.expression
                      this.output = ''
                    })

                    Text('删除')
                      .fontSize(12)
                      .fontColor('#D92D20')
                      .padding({
                        left: 9,
                        right: 9,
                        top: 5,
                        bottom: 5
                      })
                      .backgroundColor('#FEE4E2')
                      .borderRadius(10)
                      .onClick(() => {
                        CustomFunctionStore.remove(
                          item.id
                        )

                        if (
                          this.selectedId === item.id
                        ) {
                          this.selectedId = -1
                        }

                        this.refresh()
                      })
                  }
                  .width('100%')
                  .padding(14)
                  .backgroundColor(
                    this.selectedId === item.id
                      ? '#EEF4FF'
                      : '#F7F8FA'
                  )
                  .borderRadius(16)
                },
                (item: CustomFunctionItem) =>
                item.id.toString()
              )
            }

          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // =====================================
          // 函数调用
          // =====================================
          Column({ space: 14 }) {

            Text('计算函数值')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#182431')
              .width('100%')

            if (this.selectedId >= 0) {
              Text(
                this.functionName +
                  '(' +
                  this.variable +
                  ') = ' +
                  this.formatMathExpression(
                    this.functionExpression
                  )
              )
                .fontSize(14)
                .fontColor('#667085')
                .width('100%')
            } else {
              Text('请先从上方选择一个已保存函数')
                .fontSize(14)
                .fontColor('#98A2B3')
                .width('100%')
            }


            Row({ space: 10 }) {

              Text(
                this.variable +
                  ' ='
              )
                .fontSize(17)
                .fontWeight(FontWeight.Medium)
                .fontColor('#344054')

              TextInput({
                placeholder: '请输入数值',
                text: this.xValue
              })
                .layoutWeight(1)
                .height(46)
                .fontSize(16)
                .backgroundColor('#F7F8FA')
                .borderRadius(13)
                .onChange((value: string) => {
                  this.xValue = value
                })
            }
            .width('100%')


            Button('计算')
              .width('100%')
              .height(46)
              .fontSize(16)
              .backgroundColor('#7F56D9')
              .borderRadius(15)
              .onClick(() => {

                if (this.selectedId < 0) {
                  this.output =
                    '请先选择一个函数'
                  return
                }

                const value: number =
                  Number(this.xValue)

                if (!Number.isFinite(value)) {
                  this.output =
                    '请输入有效数值'
                  return
                }

                const result:
                  CalculateResult =
                  CustomFunctionStore.evaluate(
                    this.selectedId,
                    value
                  )

                if (result.success) {

                  const calculationName: string =
                    this.functionName +
                      '(' +
                      this.xValue +
                      ')'

                  // 显示结果
                  this.output =
                    calculationName +
                      ' = ' +
                      result.value

                  // 写入计算历史
                  CalculatorHistoryStore.add(
                    calculationName,
                    result.value
                  )

                } else {

                  this.output =
                    result.message
                }
              })


            if (this.output.length > 0) {
              Text(this.output)
                .fontSize(17)
                .fontWeight(FontWeight.Medium)
                .fontColor('#344054')
                .width('100%')
                .padding(14)
                .backgroundColor('#F4F3FF')
                .borderRadius(14)
            }
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)
          .margin({
            bottom: 24
          })

        }
        .width('100%')
        .padding({
          left: 16,
          right: 16,
          top: 16
        })
        .backgroundColor('#F5F7FB')
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FB')
    }
    .title('自定义函数')
  }
}