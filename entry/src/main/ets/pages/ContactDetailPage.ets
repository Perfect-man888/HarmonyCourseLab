import {
  common
} from '@kit.AbilityKit';

import {
  ContactItem,
  ContactRouteParam,
  ContactStore
} from '../service/ContactStore';


@Component
export struct ContactDetailPage {
  @Consume('pageStack')
  pageStack: NavPathStack

  @State contactId: number = -1

  @State name: string = ''
  @State phone: string = ''
  @State groupName: string = ''
  @State email: string = ''
  @State note: string = ''
  @State isFavorite: boolean = false

  @State loading: boolean = true


  private async initStore(): Promise<void> {
    const context =
      getContext(this) as
        common.UIAbilityContext

    await ContactStore.init(
      context
    )
  }


  private async loadContact():
    Promise<void> {

    if (this.contactId < 0) {
      return
    }

    this.loading = true

    try {

      await this.initStore()

      const contact:
      ContactItem | undefined =
        await ContactStore.getById(
          this.contactId
        )

      if (contact !== undefined) {

        this.name = contact.name
        this.phone = contact.phone
        this.groupName =
          contact.groupName
        this.email = contact.email
        this.note = contact.note
        this.isFavorite =
          contact.isFavorite
      }

    } catch (error) {

      console.error(
        'Load contact detail failed: ' +
          JSON.stringify(error)
      )

    } finally {

      this.loading = false
    }
  }


  private getAvatarColor(): string {

    if (this.groupName === '家人') {
      return '#7F56D9'
    }

    if (this.groupName === '同学') {
      return '#3563E9'
    }

    if (this.groupName === '老师') {
      return '#027A48'
    }

    return '#F79009'
  }

  private async toggleFavorite():
    Promise<void> {

    if (
      this.contactId < 0
    ) {
      return
    }

    try {

      const rows: number =
        await ContactStore
          .toggleFavorite(
            this.contactId,
            this.isFavorite
          )

      if (rows > 0) {
        this.isFavorite =
          !this.isFavorite
      }

    } catch (error) {

      console.error(
        'Toggle favorite failed: ' +
          JSON.stringify(error)
      )
    }
  }


  private showDeleteDialog(): void {

    AlertDialog.show({
      title: '删除联系人',

      message:
      '确定要删除“' +
        this.name +
        '”吗？删除后无法恢复。',

      primaryButton: {
        value: '取消',
        action: () => {
        }
      },

      secondaryButton: {
        value: '删除',
        action: () => {
          this.deleteContact()
        }
      }
    })
  }


  private async deleteContact():
    Promise<void> {

    if (this.contactId < 0) {
      return
    }

    try {

      const rows: number =
        await ContactStore.deleteContact(
          this.contactId
        )

      if (rows > 0) {

        this.pageStack.pop()
      }

    } catch (error) {

      console.error(
        'Delete contact failed: ' +
          JSON.stringify(error)
      )
    }
  }


  build() {
    NavDestination() {

      if (this.loading) {

        Column() {
          Text('正在加载联系人...')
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

            // ==========================
            // 联系人头像
            // ==========================
            Column({ space: 12 }) {

              Text(
                this.name.length > 0
                  ? this.name.charAt(0)
                  : '?'
              )
                .width(86)
                .height(86)
                .textAlign(
                  TextAlign.Center
                )
                .fontSize(34)
                .fontWeight(
                  FontWeight.Bold
                )
                .fontColor('#FFFFFF')
                .backgroundColor(
                  this.getAvatarColor()
                )
                .borderRadius(43)

              Text(this.name)
                .fontSize(27)
                .fontWeight(
                  FontWeight.Bold
                )
                .fontColor('#182431')

              Text(this.groupName)
                .fontSize(13)
                .fontColor('#3563E9')
                .padding({
                  left: 12,
                  right: 12,
                  top: 5,
                  bottom: 5
                })
                .backgroundColor(
                  '#EEF4FF'
                )
                .borderRadius(13)

              Text(
                this.isFavorite
                  ? '★ 已收藏'
                  : '☆ 收藏联系人'
              )
                .fontSize(14)
                .fontWeight(
                  FontWeight.Medium
                )
                .fontColor(
                  this.isFavorite
                    ? '#F79009'
                    : '#667085'
                )
                .padding({
                  left: 13,
                  right: 13,
                  top: 7,
                  bottom: 7
                })
                .backgroundColor(
                  this.isFavorite
                    ? '#FFF4E5'
                    : '#F2F4F7'
                )
                .borderRadius(14)
                .onClick(() => {
                  this.toggleFavorite()
                })

            }
            .width('100%')
            .padding({
              top: 25,
              bottom: 25
            })
            .backgroundColor('#FFFFFF')
            .borderRadius(24)


            // ==========================
            // 联系方式
            // ==========================
            Column({ space: 18 }) {

              Text('联系方式')
                .fontSize(18)
                .fontWeight(
                  FontWeight.Bold
                )
                .fontColor('#182431')
                .width('100%')


              Column({ space: 5 }) {

                Text('手机号码')
                  .fontSize(12)
                  .fontColor('#98A2B3')
                  .width('100%')

                Text(this.phone)
                  .fontSize(17)
                  .fontWeight(
                    FontWeight.Medium
                  )
                  .fontColor('#344054')
                  .width('100%')
              }


              if (this.email.length > 0) {

                Column({ space: 5 }) {

                  Text('电子邮箱')
                    .fontSize(12)
                    .fontColor('#98A2B3')
                    .width('100%')

                  Text(this.email)
                    .fontSize(16)
                    .fontColor('#344054')
                    .width('100%')
                }
              }

            }
            .width('100%')
            .padding(18)
            .backgroundColor('#FFFFFF')
            .borderRadius(22)


            // ==========================
            // 备注
            // ==========================
            if (this.note.length > 0) {

              Column({ space: 8 }) {

                Text('备注')
                  .fontSize(18)
                  .fontWeight(
                    FontWeight.Bold
                  )
                  .fontColor('#182431')
                  .width('100%')

                Text(this.note)
                  .fontSize(15)
                  .fontColor('#667085')
                  .lineHeight(22)
                  .width('100%')
              }
              .width('100%')
              .padding(18)
              .backgroundColor('#FFFFFF')
              .borderRadius(22)
            }


            // ==========================
            // 编辑
            // ==========================
            Button('编辑联系人')
              .width('100%')
              .height(50)
              .fontSize(16)
              .backgroundColor(
                '#3563E9'
              )
              .borderRadius(16)
              .onClick(() => {

                const param: ContactRouteParam =
                  new ContactRouteParam(
                    this.contactId
                  )

                this.pageStack.pushPathByName(
                  'contactEdit',
                  param
                )
              })


            // ==========================
            // 删除
            // ==========================
            Button('删除联系人')
              .width('100%')
              .height(50)
              .fontSize(16)
              .fontColor('#D92D20')
              .backgroundColor(
                '#FEE4E2'
              )
              .borderRadius(16)
              .onClick(() => {
                this.showDeleteDialog()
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
        .width('100%')
        .height('100%')
      }
    }
    .title('联系人详情')

    // 获取列表页传来的 contactId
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

    // 从编辑页返回以后重新读取数据
    .onShown(() => {

      if (this.contactId > 0) {
        this.loadContact()
      }
    })
  }
}