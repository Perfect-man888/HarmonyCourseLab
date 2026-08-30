import {
  CalculatorService,
  CalculateResult
} from '../service/CalculatorService';

import {
  CalculatorHistoryStore
} from '../service/CalculatorHistoryStore';

import { common } from '@kit.AbilityKit';

@Component
export struct CalculatorPage {

  aboutToAppear(): void {
    const context =
      getContext(this) as
        common.UIAbilityContext

    CalculatorHistoryStore.init(
      context
    )
  }

  @Consume('pageStack')
  pageStack: NavPathStack
  @State expression: string = ''
  @State result: string = '0'
  @State historyText: string = ''
  @State angleMode: string = 'DEG'
  @State hasError: boolean = false
  @State justEvaluated: boolean = false

  // ==========================
  // UI Builder
  // ==========================

  @Builder
  private CalcButton(
    text: string,
    backgroundColor: string = '#FFFFFF',
    textColor: string = '#182431'
  ) {
    Text(text)
      .width('22%')
      .height(54)
      .textAlign(TextAlign.Center)
      .fontSize(19)
      .fontWeight(FontWeight.Medium)
      .fontColor(textColor)
      .backgroundColor(backgroundColor)
      .borderRadius(17)
      .onClick(() => {
        this.handleButton(text)
      })
  }

  @Builder
  private ScienceButton(
    text: string,
    functionName: string
  ) {
    Text(text)
      .width('22%')
      .height(42)
      .textAlign(TextAlign.Center)
      .fontSize(14)
      .fontWeight(FontWeight.Medium)
      .fontColor('#3563E9')
      .backgroundColor('#EEF4FF')
      .borderRadius(14)
      .onClick(() => {
        this.applyScientific(functionName)
      })
  }

  build() {
    NavDestination() {
      Scroll() {
        Column({ space: 16 }) {

          // ==========================
          // 快捷功能栏
          // ==========================
          Row({ space: 8 }) {

            // 历史记录
            Text('历史')
              .fontSize(13)
              .fontWeight(FontWeight.Medium)
              .fontColor('#3563E9')
              .padding({
                left: 12,
                right: 12,
                top: 7,
                bottom: 7
              })
              .backgroundColor('#EEF4FF')
              .borderRadius(14)
              .onClick(() => {
                this.pageStack.pushPathByName(
                  'calculatorHistory',
                  ''
                )
              })

            // 自定义函数


            Blank()

            // DEG / RAD
            Row({ space: 4 }) {
              Text('DEG')
                .fontSize(12)
                .fontWeight(FontWeight.Medium)
                .fontColor(
                  this.angleMode === 'DEG'
                    ? '#FFFFFF'
                    : '#667085'
                )
                .padding({
                  left: 11,
                  right: 11,
                  top: 7,
                  bottom: 7
                })
                .backgroundColor(
                  this.angleMode === 'DEG'
                    ? '#3563E9'
                    : '#F2F4F7'
                )
                .borderRadius(12)
                .onClick(() => {
                  this.angleMode = 'DEG'
                })

              Text('RAD')
                .fontSize(12)
                .fontWeight(FontWeight.Medium)
                .fontColor(
                  this.angleMode === 'RAD'
                    ? '#FFFFFF'
                    : '#667085'
                )
                .padding({
                  left: 11,
                  right: 11,
                  top: 7,
                  bottom: 7
                })
                .backgroundColor(
                  this.angleMode === 'RAD'
                    ? '#3563E9'
                    : '#F2F4F7'
                )
                .borderRadius(12)
                .onClick(() => {
                  this.angleMode = 'RAD'
                })
            }
          }
          .width('100%')
          .alignItems(VerticalAlign.Center)


          // ==========================
          // 显示区域
          // ==========================
          // ==========================
          // 计算显示区域
          // ==========================
          Column({ space: 8 }) {

            // 上一次正式计算
            if (this.historyText.length > 0) {
              Text(this.historyText)
                .width('100%')
                .fontSize(13)
                .fontColor('#98A2B3')
                .textAlign(TextAlign.End)
                .maxLines(1)
            }

            // 当前正在输入的表达式
            if (
              this.expression.length > 0 &&
                !this.justEvaluated
            ) {
              Text(this.expression)
                .width('100%')
                .fontSize(22)
                .fontColor('#667085')
                .textAlign(TextAlign.End)
                .maxLines(2)
            }

            // 错误状态
            if (this.hasError) {
              Column({ space: 6 }) {
                Text('计算错误')
                  .width('100%')
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#D92D20')
                  .textAlign(TextAlign.End)

                Text(this.result)
                  .width('100%')
                  .fontSize(14)
                  .fontColor('#F04438')
                  .textAlign(TextAlign.End)
                  .maxLines(2)
              }
              .width('100%')

            } else {

              // 正常结果
              Text(this.result)
                .width('100%')
                .fontSize(
                  this.result.length > 14
                    ? 28
                    : 38
                )
                .fontWeight(FontWeight.Bold)
                .fontColor('#182431')
                .textAlign(TextAlign.End)
                .maxLines(2)
            }
          }
          .width('100%')
          .height(150)
          .justifyContent(FlexAlign.End)
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)


          // ==========================
          // 科学函数
          // ==========================
          Column({ space: 10 }) {

            Row() {
              Text('科学函数')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
                .fontColor('#344054')

              Blank()

              Text(this.angleMode === 'DEG'
                ? '角度制'
                : '弧度制')
                .fontSize(12)
                .fontColor('#98A2B3')
            }
            .width('100%')

            Row() {
              this.ScienceButton('sin', 'sin')
              this.ScienceButton('cos', 'cos')
              this.ScienceButton('tan', 'tan')
              this.ScienceButton('√x', 'sqrt')
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)

            Row() {
              this.ScienceButton('ln', 'ln')
              this.ScienceButton('log', 'log')
              this.ScienceButton('x²', 'square')
              this.ScienceButton('1/x', 'reciprocal')
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)

            Row() {
              this.ScienceButton('|x|', 'abs')
              this.ScienceButton('n!', 'factorial')

              Text('π')
                .width('22%')
                .height(42)
                .textAlign(TextAlign.Center)
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#7F56D9')
                .backgroundColor('#F4F3FF')
                .borderRadius(14)
                .onClick(() => {
                  this.appendConstant(
                    CalculatorService.formatNumber(
                      Math.PI
                    )
                  )
                })

              Text('e')
                .width('22%')
                .height(42)
                .textAlign(TextAlign.Center)
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#7F56D9')
                .backgroundColor('#F4F3FF')
                .borderRadius(14)
                .onClick(() => {
                  this.appendConstant(
                    CalculatorService.formatNumber(
                      Math.E
                    )
                  )
                })
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .width('100%')
          .padding(14)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // ==========================
          // 基础键盘
          // ==========================
          Column({ space: 10 }) {

            Row() {
              this.CalcButton(
                'AC',
                '#FEE4E2',
                '#D92D20'
              )

              this.CalcButton(
                '⌫',
                '#F2F4F7',
                '#344054'
              )

              this.CalcButton(
                '(',
                '#F2F4F7',
                '#3563E9'
              )

              this.CalcButton(
                ')',
                '#F2F4F7',
                '#3563E9'
              )
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)


            Row() {
              this.CalcButton('7')
              this.CalcButton('8')
              this.CalcButton('9')

              this.CalcButton(
                '÷',
                '#FFF4E6',
                '#C4320A'
              )
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)


            Row() {
              this.CalcButton('4')
              this.CalcButton('5')
              this.CalcButton('6')

              this.CalcButton(
                '×',
                '#FFF4E6',
                '#C4320A'
              )
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)


            Row() {
              this.CalcButton('1')
              this.CalcButton('2')
              this.CalcButton('3')

              this.CalcButton(
                '-',
                '#FFF4E6',
                '#C4320A'
              )
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)


            Row() {
              this.CalcButton('±')
              this.CalcButton('0')
              this.CalcButton('.')

              this.CalcButton(
                '+',
                '#FFF4E6',
                '#C4320A'
              )
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)


            Row() {
              this.CalcButton(
                '%',
                '#F2F4F7',
                '#475467'
              )

              this.CalcButton(
                'xʸ',
                '#F4F3FF',
                '#7F56D9'
              )

              this.CalcButton(
                '=',
                '#3563E9',
                '#FFFFFF'
              )

              Text('fx')
                .width('22%')
                .height(54)
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor('#7F56D9')
                .backgroundColor('#F4F3FF')
                .borderRadius(17)
                .onClick(() => {
                  this.pageStack.pushPathByName(
                    'customFunction',
                    ''
                  )
                })
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .width('100%')
          .padding(14)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .margin({ bottom: 24 })
        }
        .width('100%')
        .padding({
          left: 14,
          right: 14,
          top: 14
        })
        .backgroundColor('#F5F7FB')
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FB')
    }
    .title('科学计算器')
  }


  // ==========================
  // 点击事件总入口
  // ==========================

  private handleButton(text: string): void {
    if (
      text >= '0' &&
        text <= '9'
    ) {
      this.appendDigit(text)
      return
    }

    switch (text) {
      case '+':
      case '-':
      case '×':
      case '÷':
        this.appendOperator(text)
        break

      case '.':
        this.appendDecimal()
        break

      case '(':
        this.appendLeftBracket()
        break

      case ')':
        this.appendRightBracket()
        break

      case 'AC':
        this.clearAll()
        break

      case '⌫':
        this.backspace()
        break

      case '=':
        this.calculate()
        break

      case '±':
        this.toggleSign()
        break

      case '%':
        this.applyPercent()
        break

      case 'xʸ':
        this.appendPower()
        break
    }
  }


  // ==========================
  // 基础输入
  // ==========================

  private appendPower(): void {
    if (this.hasError) {
      return
    }

    // 如果刚计算结束：
    // 例如 5+5=10
    // 再点击 xʸ
    // 就变成 10^
    if (this.justEvaluated) {
      this.expression = this.result
      this.historyText = ''
      this.justEvaluated = false
    }

    if (this.expression.length === 0) {
      return
    }

    const last: string =
      this.expression.charAt(
        this.expression.length - 1
      )

    // 运算符后不能直接继续输入 ^
    if (
      this.isOperator(last) ||
        last === '('
    ) {
      return
    }

    this.expression += '^'
  }

  private appendDigit(digit: string): void {
    if (
      this.hasError ||
        this.justEvaluated
    ) {
      this.expression = ''
      this.historyText = ''
      this.result = '0'
      this.hasError = false
      this.justEvaluated = false
    }

    this.expression += digit

    this.previewResult()
  }

  private appendDecimal(): void {
    if (
      this.hasError ||
        this.justEvaluated
    ) {
      this.expression = '0'
      this.result = '0'
      this.historyText = ''
      this.hasError = false
      this.justEvaluated = false
    }

    let start: number =
      this.expression.length - 1

    while (start >= 0) {
      const ch: string =
        this.expression.charAt(start)

      if (
        ch === '+' ||
          ch === '-' ||
          ch === '×' ||
          ch === '÷' ||
          ch === '(' ||
          ch === ')'
      ) {
        break
      }

      start--
    }

    const currentNumber: string =
      this.expression.substring(
        start + 1
      )

    if (currentNumber.indexOf('.') >= 0) {
      return
    }

    if (
      currentNumber.length === 0
    ) {
      this.expression += '0.'
    } else {
      this.expression += '.'
    }
  }

  private appendOperator(
    operator: string
  ): void {
    if (this.hasError) {
      return
    }

    if (this.justEvaluated) {
      this.expression = this.result
      this.justEvaluated = false
    }

    if (this.expression.length === 0) {
      if (operator === '-') {
        this.expression = '-'
      } else if (
        this.result !== '0'
      ) {
        this.expression =
          this.result + operator
      }

      return
    }

    const last: string =
      this.expression.charAt(
        this.expression.length - 1
      )

    if (this.isOperator(last)) {
      this.expression =
        this.expression.substring(
          0,
          this.expression.length - 1
        ) + operator
    } else if (last !== '(') {
      this.expression += operator
    }
  }

  private appendLeftBracket(): void {
    if (
      this.hasError ||
        this.justEvaluated
    ) {
      this.expression = ''
      this.result = '0'
      this.historyText = ''
      this.hasError = false
      this.justEvaluated = false
    }

    if (this.expression.length === 0) {
      this.expression = '('
      return
    }

    const last: string =
      this.expression.charAt(
        this.expression.length - 1
      )

    if (
      this.isDigit(last) ||
        last === ')'
    ) {
      this.expression += '×('
    } else {
      this.expression += '('
    }
  }

  private appendRightBracket(): void {
    if (
      this.expression.length === 0 ||
        this.hasError
    ) {
      return
    }

    let leftCount: number = 0
    let rightCount: number = 0

    for (
      let i: number = 0;
      i < this.expression.length;
      i++
    ) {
      const ch: string =
        this.expression.charAt(i)

      if (ch === '(') {
        leftCount++
      } else if (ch === ')') {
        rightCount++
      }
    }

    const last: string =
      this.expression.charAt(
        this.expression.length - 1
      )

    if (
      leftCount > rightCount &&
        !this.isOperator(last) &&
        last !== '('
    ) {
      this.expression += ')'

      this.previewResult()
    }
  }

  private backspace(): void {
    if (
      this.hasError ||
        this.justEvaluated
    ) {
      this.clearAll()
      return
    }

    if (
      this.expression.length > 0
    ) {
      this.expression =
        this.expression.substring(
          0,
          this.expression.length - 1
        )
    }

    if (
      this.expression.length === 0
    ) {
      this.result = '0'
    } else {
      this.previewResult()
    }
  }

  private clearAll(): void {
    this.expression = ''
    this.result = '0'
    this.historyText = ''
    this.hasError = false
    this.justEvaluated = false
  }


  // ==========================
  // 计算
  // ==========================

  private calculate(): void {

    if (this.justEvaluated) {
      return
    }

    if (this.expression.length === 0) {
      return
    }

    const oldExpression: string =
      this.expression

    const calculateResult: CalculateResult =
      CalculatorService.evaluate(
        oldExpression
      )

    if (calculateResult.success) {

      // ==========================
      // 写入历史记录
      // ==========================
      CalculatorHistoryStore.add(
        oldExpression,
        calculateResult.value
      )

      this.result =
        calculateResult.value

      this.historyText =
        oldExpression + ' ='

      this.expression =
        calculateResult.value

      this.hasError = false
      this.justEvaluated = true

    } else {

      this.result =
        calculateResult.message

      this.hasError = true
      this.justEvaluated = false
    }
  }

  private previewResult(): void {
    if (
      this.expression.length === 0
    ) {
      this.result = '0'
      return
    }

    const last: string =
      this.expression.charAt(
        this.expression.length - 1
      )

    if (
      this.isOperator(last) ||
        last === '('
    ) {
      return
    }

    const calculateResult: CalculateResult =
      CalculatorService.evaluate(
        this.expression
      )

    if (calculateResult.success) {
      this.result =
        calculateResult.value

      this.hasError = false
    }
  }


  // ==========================
  // 科学计算
  // ==========================

  private applyScientific(
    functionName: string
  ): void {
    if (this.hasError) {
      return
    }

    let source: string =
      this.expression

    if (
      source.length === 0
    ) {
      source = this.result
    }

    const calculateResult: CalculateResult =
      CalculatorService.scientific(
        source,
        functionName,
        this.angleMode
      )

    if (!calculateResult.success) {
      this.result =
        calculateResult.message

      this.hasError = true
      return
    }

    const label: string =
      this.getScientificLabel(
        functionName,
        source
      )

    this.historyText = label

    // 写入历史记录
    CalculatorHistoryStore.add(
      label,
      calculateResult.value
    )

    this.result =
      calculateResult.value

    this.expression =
      calculateResult.value

    this.justEvaluated = true
    this.hasError = false
  }

  private getScientificLabel(
    functionName: string,
    source: string
  ): string {
    switch (functionName) {
      case 'sqrt':
        return '√(' + source + ')'

      case 'square':
        return '(' + source + ')²'

      case 'reciprocal':
        return '1/(' + source + ')'

      case 'abs':
        return '|' + source + '|'

      case 'factorial':
        return '(' + source + ')!'

      default:
        return (
          functionName +
            '(' +
            source +
            ')'
        )
    }
  }


  // ==========================
  // 辅助操作
  // ==========================

  private toggleSign(): void {
    if (
      this.expression.length === 0 ||
        this.hasError
    ) {
      return
    }

    if (this.justEvaluated) {
      const value: number =
        Number(this.result)

      const changed: number =
        -value

      this.result =
        CalculatorService.formatNumber(
          changed
        )

      this.expression = this.result
      return
    }

    let end: number =
      this.expression.length

    let start: number = end

    while (start > 0) {
      const ch: string =
        this.expression.charAt(
          start - 1
        )

      if (
        this.isDigit(ch) ||
          ch === '.'
      ) {
        start--
      } else {
        break
      }
    }

    if (start === end) {
      return
    }

    const hasUnaryMinus: boolean =
      start > 0 &&
        this.expression.charAt(
          start - 1
        ) === '-' &&
        (
          start - 1 === 0 ||
            this.isOperator(
              this.expression.charAt(
                start - 2
              )
            ) ||
            this.expression.charAt(
              start - 2
            ) === '('
        )

    if (hasUnaryMinus) {
      this.expression =
        this.expression.substring(
          0,
          start - 1
        ) +
          this.expression.substring(start)
    } else {
      this.expression =
        this.expression.substring(
          0,
          start
        ) +
          '-' +
          this.expression.substring(start)
    }

    this.previewResult()
  }

  private applyPercent(): void {
    if (
      this.expression.length === 0 ||
        this.hasError
    ) {
      return
    }

    let end: number =
      this.expression.length

    let start: number = end

    while (start > 0) {
      const ch: string =
        this.expression.charAt(
          start - 1
        )

      if (
        this.isDigit(ch) ||
          ch === '.'
      ) {
        start--
      } else {
        break
      }
    }

    if (start === end) {
      return
    }

    const numberText: string =
      this.expression.substring(
        start,
        end
      )

    const value: number =
      Number(numberText)

    const percentValue: string =
      CalculatorService.formatNumber(
        value / 100
      )

    this.expression =
      this.expression.substring(
        0,
        start
      ) +
        percentValue

    this.previewResult()
  }


  private appendConstant(
    value: string
  ): void {
    if (
      this.hasError ||
        this.justEvaluated
    ) {
      this.expression = ''
      this.historyText = ''
      this.result = '0'
      this.hasError = false
      this.justEvaluated = false
    }

    if (
      this.expression.length === 0
    ) {
      this.expression = value
    } else {
      const last: string =
        this.expression.charAt(
          this.expression.length - 1
        )

      if (
        this.isDigit(last) ||
          last === ')' ||
          last === '.'
      ) {
        this.expression +=
        '×' + value
      } else {
        this.expression += value
      }
    }

    this.previewResult()
  }

  private isOperator(
    ch: string
  ): boolean {
    return (
      ch === '+' ||
        ch === '-' ||
        ch === '×' ||
        ch === '÷' ||
        ch === '^'
    )
  }

  private isDigit(
    ch: string
  ): boolean {
    return (
      ch >= '0' &&
        ch <= '9'
    )
  }
}