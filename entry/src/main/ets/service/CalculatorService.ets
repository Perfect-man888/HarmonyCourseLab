export interface CalculateResult {
  success: boolean
  value: string
  message: string
}

class ExpressionParser {
  private expression: string = ''
  private index: number = 0

  constructor(expression: string) {
    this.expression = expression
  }

  parse(): number {
    this.index = 0

    const value: number = this.parseExpression()

    this.skipSpaces()

    if (this.index !== this.expression.length) {
      throw new Error('表达式格式错误')
    }

    return value
  }

  private parseExpression(): number {
    let value: number = this.parseTerm()

    while (true) {
      this.skipSpaces()

      if (this.match('+')) {
        value += this.parseTerm()
      } else if (this.match('-')) {
        value -= this.parseTerm()
      } else {
        break
      }
    }

    return value
  }

  private parseTerm(): number {
    let value: number = this.parseUnary()

    while (true) {
      this.skipSpaces()

      if (this.match('*')) {
        value *= this.parseUnary()
      } else if (this.match('/')) {
        const divisor: number = this.parseUnary()

        if (Math.abs(divisor) < 1e-15) {
          throw new Error('除数不能为 0')
        }

        value /= divisor
      } else {
        break
      }
    }

    return value
  }

  private parseUnary(): number {
    this.skipSpaces()

    if (this.match('+')) {
      return this.parseUnary()
    }

    if (this.match('-')) {
      return -this.parseUnary()
    }

    return this.parsePower()
  }

  private parsePower(): number {
    let value: number = this.parsePrimary()

    this.skipSpaces()

    // 幂运算采用右结合
    // 例如 2^3^2 = 2^(3^2) = 512
    if (this.match('^')) {
      const exponent: number = this.parseUnary()
      value = Math.pow(value, exponent)
    }

    return value
  }

  private parsePrimary(): number {
    this.skipSpaces()

    if (this.match('(')) {
      const value: number = this.parseExpression()

      this.skipSpaces()

      if (!this.match(')')) {
        throw new Error('括号不匹配')
      }

      return value
    }

    return this.parseNumber()
  }

  private parseNumber(): number {
    this.skipSpaces()

    const start: number = this.index
    let hasDigit: boolean = false
    let hasDot: boolean = false

    while (this.index < this.expression.length) {
      const ch: string = this.expression.charAt(this.index)

      if (ch >= '0' && ch <= '9') {
        hasDigit = true
        this.index++
      } else if (ch === '.' && !hasDot) {
        hasDot = true
        this.index++
      } else {
        break
      }
    }

    // 支持科学计数法，例如 1.2e-10
    if (
      this.index < this.expression.length &&
        (
          this.expression.charAt(this.index) === 'e' ||
            this.expression.charAt(this.index) === 'E'
        )
    ) {
      this.index++

      if (this.index < this.expression.length) {
        const sign: string = this.expression.charAt(this.index)

        if (sign === '+' || sign === '-') {
          this.index++
        }
      }

      let exponentDigit: boolean = false

      while (this.index < this.expression.length) {
        const ch: string = this.expression.charAt(this.index)

        if (ch >= '0' && ch <= '9') {
          exponentDigit = true
          this.index++
        } else {
          break
        }
      }

      if (!exponentDigit) {
        throw new Error('科学计数法格式错误')
      }
    }

    if (!hasDigit) {
      throw new Error('请输入有效数字')
    }

    const numberText: string = this.expression.substring(start, this.index)
    const value: number = Number(numberText)

    if (!Number.isFinite(value)) {
      throw new Error('数字超出计算范围')
    }

    return value
  }

  private match(target: string): boolean {
    if (
      this.index < this.expression.length &&
        this.expression.charAt(this.index) === target
    ) {
      this.index++
      return true
    }

    return false
  }

  private skipSpaces(): void {
    while (
      this.index < this.expression.length &&
        this.expression.charAt(this.index) === ' '
    ) {
      this.index++
    }
  }
}

export class CalculatorService {
  static evaluate(expression: string): CalculateResult {
    if (expression.trim().length === 0) {
      return {
        success: false,
        value: '',
        message: '请输入表达式'
      }
    }

    try {
      const normalized: string = CalculatorService.normalize(expression)
      const parser: ExpressionParser = new ExpressionParser(normalized)

      const result: number = parser.parse()

      if (!Number.isFinite(result)) {
        return {
          success: false,
          value: '',
          message: '计算结果超出范围'
        }
      }

      return {
        success: true,
        value: CalculatorService.formatNumber(result),
        message: ''
      }
    } catch (error) {
      let message: string = '表达式错误'

      if (error instanceof Error) {
        message = error.message
      }

      return {
        success: false,
        value: '',
        message: message
      }
    }
  }

  static scientific(
    expression: string,
    functionName: string,
    angleMode: string
  ): CalculateResult {
    const baseResult: CalculateResult =
      CalculatorService.evaluate(expression)

    if (!baseResult.success) {
      return baseResult
    }

    const value: number = Number(baseResult.value)
    let result: number = 0

    switch (functionName) {
      case 'sin':
        result = Math.sin(
          CalculatorService.toRadian(value, angleMode)
        )
        break

      case 'cos':
        result = Math.cos(
          CalculatorService.toRadian(value, angleMode)
        )
        break

      case 'tan': {
        const radian: number =
          CalculatorService.toRadian(value, angleMode)

        const cosine: number = Math.cos(radian)

        if (Math.abs(cosine) < 1e-12) {
          return {
            success: false,
            value: '',
            message: '该角度下 tan 无定义'
          }
        }

        result = Math.tan(radian)
        break
      }

      case 'sqrt':
        if (value < 0) {
          return {
            success: false,
            value: '',
            message: '负数不能进行实数平方根运算'
          }
        }

        result = Math.sqrt(value)
        break

      case 'ln':
        if (value <= 0) {
          return {
            success: false,
            value: '',
            message: 'ln 的参数必须大于 0'
          }
        }

        result = Math.log(value)
        break

      case 'log':
        if (value <= 0) {
          return {
            success: false,
            value: '',
            message: 'log 的参数必须大于 0'
          }
        }

        result = Math.log(value) / Math.LN10
        break

      case 'square':
        result = value * value
        break

      case 'reciprocal':
        if (Math.abs(value) < 1e-15) {
          return {
            success: false,
            value: '',
            message: '0 没有倒数'
          }
        }

        result = 1 / value
        break

      case 'abs':
        result = Math.abs(value)
        break

      case 'factorial':
        if (
          value < 0 ||
            Math.floor(value) !== value
        ) {
          return {
            success: false,
            value: '',
            message: '阶乘仅支持非负整数'
          }
        }

        if (value > 170) {
          return {
            success: false,
            value: '',
            message: '阶乘结果过大'
          }
        }

        result = CalculatorService.factorial(value)
        break

      default:
        return {
          success: false,
          value: '',
          message: '未知科学函数'
        }
    }

    if (!Number.isFinite(result)) {
      return {
        success: false,
        value: '',
        message: '计算结果超出范围'
      }
    }

    return {
      success: true,
      value: CalculatorService.formatNumber(result),
      message: ''
    }
  }

  static formatNumber(value: number): string {
    if (Math.abs(value) < 1e-12) {
      return '0'
    }

    const absoluteValue: number = Math.abs(value)

    if (
      absoluteValue >= 1e12 ||
        absoluteValue < 1e-9
    ) {
      return value.toExponential(8)
    }

    return Number(value.toFixed(10)).toString()
  }

  private static normalize(expression: string): string {
    const source: string = expression
      .split('×').join('*')
      .split('÷').join('/')
      .split('−').join('-')
      .split(' ').join('')

    let result: string = ''

    for (let i: number = 0; i < source.length; i++) {
      const current: string = source.charAt(i)

      if (i > 0) {
        const previous: string = source.charAt(i - 1)

        // =========================================
        // 自动补充省略的乘号
        //
        // 2(3)       → 2*(3)
        // (2)(3)     → (2)*(3)
        // (2)3       → (2)*3
        // =========================================

        const previousIsNumber: boolean =
          CalculatorService.isDigitCharacter(previous) ||
            previous === '.'

        const currentIsNumber: boolean =
          CalculatorService.isDigitCharacter(current) ||
            current === '.'

        if (
        // 2(
          previousIsNumber &&
            current === '('
        ) {
          result += '*'
        } else if (
        // )(
          previous === ')' &&
            current === '('
        ) {
          result += '*'
        } else if (
        // )3
          previous === ')' &&
            currentIsNumber
        ) {
          result += '*'
        }
      }

      result += current
    }

    return result
  }

  private static isDigitCharacter(
    value: string
  ): boolean {
    return (
      value >= '0' &&
        value <= '9'
    )
  }

  private static toRadian(
    value: number,
    angleMode: string
  ): number {
    if (angleMode === 'DEG') {
      return value * Math.PI / 180
    }

    return value
  }

  private static factorial(value: number): number {
    let result: number = 1

    for (let i: number = 2; i <= value; i++) {
      result *= i
    }

    return result
  }
}