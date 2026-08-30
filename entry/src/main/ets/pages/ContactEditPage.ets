import {
  common
} from '@kit.AbilityKit';

import {
  ContactItem,
  ContactRouteParam,
  ContactStore
} from '../service/ContactStore';


@Component
export struct ContactEditPage {
  @Consume('pageStack')
  pageStack: NavPathStack

  @State contactId: number = -1

  @State name: string = ''
  @State phone: string = ''
  @State email: string = ''
  @State note: string = ''

  @State groupName: string = '其他'

  @State errorText: string = ''
  @State saving: boolean = false
  @State loading: boolean = true


  private async initStore():
    Promise<void> {

    const context =
      getContext(this) as
        common.UIAbilityContext

    await ContactStore.init(
      context
    )
  }


  private async loadContact():
    Promise<void> {

    await this.initStore()

    const item:
    ContactItem | undefined =
      await ContactStore.getById(
        this.contactId
      )

    if (item !== undefined) {

      this.name = item.name
      this.phone = item.phone
      this.email = item.email
      this.note = item.note

      this.groupName =
        item.groupName
    }

    this.loading = false
  }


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

      if (this.loading) {

        Column() {
          Text('正在加载...')
            .fontSize(15)
            .fontColor('#98A2B3')
        }
        .width('100%')
        .height('100%')
        .justifyContent(
          FlexAlign.Center
        )

      } else {

        Scroll() {

          Column({ space: 18 }) {

            Column({ space: 15 }) {

              Text('基本信息')
                .fontSize(20)
                .fontWeight(
                  FontWeight.Bold
                )
                .fontColor('#182431')
                .width('100%')


              TextInput({
                placeholder: '姓名',
                text: this.name
              })
                .height(50)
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


              TextInput({
                placeholder: '手机号码',
                text: this.phone
              })
                .type(InputType.PhoneNumber)
                .height(50)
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


              TextInput({
                placeholder: '电子邮箱',
                text: this.email
              })
                .type(InputType.Email)
                .height(50)
                .backgroundColor(
                  '#F7F8FA'
                )
                .borderRadius(14)
                .onChange(
                  (value: string) => {
                    this.email = value
                    this.errorText = ''
                  }
                )

            }
            .width('100%')
            .padding(18)
            .backgroundColor('#FFFFFF')
            .borderRadius(22)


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
                '联系人备注',
                text: this.note
              })
                .height(100)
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


            Button(
              this.saving
                ? '正在保存...'
                : '保存修改'
            )
              .width('100%')
              .height(50)
              .backgroundColor(
                '#3563E9'
              )
              .borderRadius(16)
              .enabled(!this.saving)
              .onClick(() => {
                this.saveContact()
              })
              .margin({
                bottom: 28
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
      }
    }
    .title('编辑联系人')

    .onReady(
      (
        context: NavDestinationContext
      ) => {
        const param: ContactRouteParam =
          context.pathInfo.param as ContactRouteParam

        this.contactId =
          param.contactId

        this.loadContact()
      }
    )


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
        dotIndex >
          atIndex + 1 &&
        dotIndex <
          email.length - 1
    )
  }


  private async saveContact():
    Promise<void> {

    const cleanName: string =
      this.name.trim()

    const cleanPhone: string =
      this.phone.trim()

    const cleanEmail: string =
      this.email.trim()


    if (cleanName.length === 0) {

      this.errorText =
        '联系人姓名不能为空'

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
        this.contactId
      )

    if (phoneExists) {
      this.errorText =
        '该手机号码已被其他联系人使用'

      return
    }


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

      const rows: number =
        await ContactStore
          .updateContact(
            this.contactId,
            cleanName,
            cleanPhone,
            this.groupName,
            cleanEmail,
            this.note.trim()
          )

      if (rows > 0) {

        this.pageStack.pop()

      } else {

        this.errorText =
          '联系人修改失败'
      }

    } catch (error) {

      this.errorText =
        '联系人修改失败'

    } finally {

      this.saving = false
    }
  }
}