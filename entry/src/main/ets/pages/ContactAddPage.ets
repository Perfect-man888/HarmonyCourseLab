import {
  common
} from '@kit.AbilityKit';

import {
  ContactStore
} from '../service/ContactStore';


@Component
export struct ContactAddPage {
  @Consume('pageStack')
  pageStack: NavPathStack

  @State name: string = ''
  @State phone: string = ''
  @State email: string = ''
  @State note: string = ''

  @State groupName: string = '家人'

  @State errorText: string = ''
  @State saving: boolean = false


  aboutToAppear(): void {
    this.initStore()
  }


  private async initStore():
    Promise<void> {

    const context =
      getContext(this) as
        common.UIAbilityContext

    await ContactStore.init(
      context
    )
  }


  // ==========================================
  // 分组按钮
  // ==========================================
  @Builder
  private GroupButton(
    name: string
  ) {
    Text(name)
      .fontSize(14)
      .fontWeight(
        FontWeight.Medium
      )
      .fontColor(
        this.groupName === name
          ? '#FFFFFF'
          : '#667085'
      )
      .padding({
        left: 14,
        right: 14,
        top: 8,
        bottom: 8
      })
      .backgroundColor(
        this.groupName === name
          ? '#3563E9'
          : '#F2F4F7'
      )
      .borderRadius(15)
      .onClick(() => {
        this.groupName = name
      })
  }


  build() {
    NavDestination() {
      Scroll() {
        Column({ space: 18 }) {

          // =====================================
          // 基本信息
          // =====================================
          Column({ space: 15 }) {

            Text('联系人信息')
              .fontSize(21)
              .fontWeight(
                FontWeight.Bold
              )
              .fontColor('#182431')
              .width('100%')


            // 姓名
            Column({ space: 7 }) {
              Text('姓名 *')
                .fontSize(13)
                .fontColor('#667085')
                .width('100%')

              TextInput({
                placeholder:
                '请输入联系人姓名',
                text: this.name
              })
                .height(50)
                .fontSize(16)
                .backgroundColor(
                  '#F7F8FA'
                )
                .borderRadius(14)
                .onChange(
                  (value: string) => {
                    this.name = value
                    this.errorText = ''
                  }
                )
            }
            .width('100%')


            // 手机号
            Column({ space: 7 }) {
              Text('手机号码 *')
                .fontSize(13)
                .fontColor('#667085')
                .width('100%')

              TextInput({
                placeholder:
                '请输入手机号码',
                text: this.phone
              })
                .type(InputType.PhoneNumber)
                .height(50)
                .fontSize(16)
                .backgroundColor(
                  '#F7F8FA'
                )
                .borderRadius(14)
                .onChange(
                  (value: string) => {
                    this.phone = value
                    this.errorText = ''
                  }
                )
            }
            .width('100%')


            // 邮箱
            Column({ space: 7 }) {
              Text('电子邮箱')
                .fontSize(13)
                .fontColor('#667085')
                .width('100%')

              TextInput({
                placeholder:
                '选填，例如 user@example.com',
                text: this.email
              })
                .type(InputType.Email)
                .height(50)
                .fontSize(16)
                .backgroundColor(
                  '#F7F8FA'
                )
                .borderRadius(14)
                .onChange(
                  (value: string) => {
                    this.email = value
                  }
                )
            }
            .width('100%')

          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // =====================================
          // 联系人分组
          // =====================================
          Column({ space: 13 }) {

            Text('联系人分组')
              .fontSize(18)
              .fontWeight(
                FontWeight.Bold
              )
              .fontColor('#182431')
              .width('100%')

            Row({ space: 8 }) {
              this.GroupButton('家人')
              this.GroupButton('同学')
              this.GroupButton('老师')
              this.GroupButton('其他')
            }
            .width('100%')

          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // =====================================
          // 备注
          // =====================================
          Column({ space: 10 }) {

            Text('备注')
              .fontSize(18)
              .fontWeight(
                FontWeight.Bold
              )
              .fontColor('#182431')
              .width('100%')

            TextArea({
              placeholder:
              '可填写联系人备注信息',
              text: this.note
            })
              .width('100%')
              .height(100)
              .fontSize(15)
              .backgroundColor(
                '#F7F8FA'
              )
              .borderRadius(14)
              .onChange(
                (value: string) => {
                  this.note = value
                }
              )
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // 错误信息
          if (
            this.errorText.length > 0
          ) {
            Text(this.errorText)
              .width('100%')
              .fontSize(14)
              .fontColor('#D92D20')
              .padding(13)
              .backgroundColor(
                '#FEE4E2'
              )
              .borderRadius(13)
          }


          // 保存
          Button(
            this.saving
              ? '正在保存...'
              : '保存联系人'
          )
            .width('100%')
            .height(50)
            .fontSize(16)
            .backgroundColor(
              '#3563E9'
            )
            .borderRadius(16)
            .enabled(
              !this.saving
            )
            .onClick(() => {
              this.saveContact()
            })
            .margin({
              bottom: 26
            })
        }
        .width('100%')
        .padding({
          left: 16,
          right: 16,
          top: 16
        })
        .backgroundColor(
          '#F5F7FB'
        )
      }
      .width('100%')
      .height('100%')
      .backgroundColor(
        '#F5F7FB'
      )
    }
    .title('添加联系人')
  }

  private isValidPhone(
    phone: string
  ): boolean {

    if (phone.length !== 11) {
      return false
    }

    if (phone.charAt(0) !== '1') {
      return false
    }

    for (
      let i: number = 0;
      i < phone.length;
      i++
    ) {

      const ch: string =
        phone.charAt(i)

      if (
        ch < '0' ||
          ch > '9'
      ) {
        return false
      }
    }

    return true
  }


  private isValidEmail(
    email: string
  ): boolean {

    if (email.length === 0) {
      return true
    }

    const atIndex: number =
      email.indexOf('@')

    const dotIndex: number =
      email.lastIndexOf('.')

    return (
      atIndex > 0 &&
        dotIndex > atIndex + 1 &&
        dotIndex < email.length - 1
    )
  }


  // ==========================================
  // 保存
  // ==========================================
  private async saveContact():
    Promise<void> {

    const cleanName: string =
      this.name.trim()

    const cleanPhone: string =
      this.phone.trim()

    if (
      cleanName.length === 0
    ) {
      this.errorText =
        '请输入联系人姓名'
      return
    }

    if (
      cleanPhone.length === 0
    ) {
      this.errorText =
        '请输入手机号码'
      return
    }

    if (
      !this.isValidPhone(
        cleanPhone
      )
    ) {
      this.errorText =
        '请输入正确的 11 位手机号码'

      return
    }

    const phoneExists: boolean =
      await ContactStore.phoneExists(
        cleanPhone,
        -1
      )

    if (phoneExists) {
      this.errorText =
        '该手机号码已经存在于通讯录中'

      return
    }

    const cleanEmail: string =
      this.email.trim()

    if (
      !this.isValidEmail(
        cleanEmail
      )
    ) {
      this.errorText =
        '请输入正确的电子邮箱'

      return
    }

    this.saving = true
    this.errorText = ''

    try {

      const rowId: number =
        await ContactStore.addContact(
          cleanName,
          cleanPhone,
          this.groupName,
          cleanEmail,
          this.note.trim()
        )

      if (rowId > 0) {

        // 返回上一页
        // ContactListPage 的 onShown
        // 会自动重新查询数据库
        this.pageStack.pop()

      } else {

        this.errorText =
          '联系人保存失败'
      }

    } catch (error) {

      this.errorText =
        '联系人保存失败'

      console.error(
        'Add contact failed: ' +
          JSON.stringify(error)
      )

    } finally {

      this.saving = false
    }
  }
}