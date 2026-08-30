import {
  common
} from '@kit.AbilityKit';

import {
  ContactItem,
  ContactRouteParam,
  ContactStore
} from '../service/ContactStore';



@Component
export struct ContactListPage {
  @Consume('pageStack')
  pageStack: NavPathStack

  @State contacts:
    ContactItem[] = []

  @State searchText:
    string = ''

  @State selectedGroup:
    string = '全部'

  @State loading:
    boolean = true


  aboutToAppear(): void {
    this.initPage()
  }


  private async initPage():
    Promise<void> {

    const context =
      getContext(this) as
        common.UIAbilityContext

    await ContactStore.init(
      context
    )

    await this.loadContacts()
  }


  // ==========================================
  // 查询数据库
  // ==========================================
  private async loadContacts():
    Promise<void> {

    this.loading = true

    try {

      this.contacts =
        await ContactStore.getAll()

    } catch (error) {

      console.error(
        'Load contacts failed: ' +
          JSON.stringify(error)
      )

    } finally {

      this.loading = false
    }
  }


  // ==========================================
  // 搜索 + 分组过滤
  // ==========================================
  private getVisibleContacts():
    ContactItem[] {

    const result:
      ContactItem[] = []

    const keyword:
      string =
      this.searchText
        .trim()
        .toLowerCase()

    for (
      let i: number = 0;
      i < this.contacts.length;
      i++
    ) {

      const item:
        ContactItem =
        this.contacts[i]


      // 分组筛选
      // 收藏筛选
      if (
        this.selectedGroup ===
          '收藏'
      ) {

        if (!item.isFavorite) {
          continue
        }

      } else if (
        this.selectedGroup !==
          '全部' &&
          item.groupName !==
            this.selectedGroup
      ) {

        continue
      }


      // 搜索筛选
      if (
        keyword.length > 0
      ) {

        const name:
          string =
          item.name.toLowerCase()

        const phone:
          string =
          item.phone.toLowerCase()

        if (
          name.indexOf(keyword) <
            0 &&
            phone.indexOf(keyword) <
              0
        ) {
          continue
        }
      }

      result.push(item)
    }

    return result
  }


  // ==========================================
  // 分组按钮
  // ==========================================
  @Builder
  private GroupChip(
    groupName: string
  ) {
    Text(groupName)
      .fontSize(13)
      .fontWeight(
        FontWeight.Medium
      )
      .fontColor(
        this.selectedGroup ===
          groupName
          ? '#FFFFFF'
          : '#667085'
      )
      .padding({
        left: 13,
        right: 13,
        top: 7,
        bottom: 7
      })
      .backgroundColor(
        this.selectedGroup ===
          groupName
          ? '#3563E9'
          : '#FFFFFF'
      )
      .borderRadius(14)
      .onClick(() => {
        this.selectedGroup =
          groupName
      })
  }


  // ==========================================
  // 获取头像颜色
  // ==========================================
  private getAvatarColor(
    groupName: string
  ): string {

    if (groupName === '家人') {
      return '#7F56D9'
    }

    if (groupName === '同学') {
      return '#3563E9'
    }

    if (groupName === '老师') {
      return '#027A48'
    }

    return '#F79009'
  }


  build() {
    NavDestination() {
      Column({ space: 14 }) {

        // =====================================
        // 顶部统计 + 添加
        // =====================================
        Row() {

          Column({ space: 3 }) {

            Text('我的联系人')
              .fontSize(21)
              .fontWeight(
                FontWeight.Bold
              )
              .fontColor('#182431')

            Text(
              this.contacts.length
                .toString() +
                ' 位联系人'
            )
              .fontSize(13)
              .fontColor('#98A2B3')
          }
          .alignItems(
            HorizontalAlign.Start
          )

          Blank()

          Text('+ 添加')
            .fontSize(14)
            .fontWeight(
              FontWeight.Medium
            )
            .fontColor('#FFFFFF')
            .padding({
              left: 14,
              right: 14,
              top: 9,
              bottom: 9
            })
            .backgroundColor(
              '#3563E9'
            )
            .borderRadius(16)
            .onClick(() => {
              this.pageStack
                .pushPathByName(
                  'contactAdd',
                  ''
                )
            })
        }
        .width('100%')


        // =====================================
        // 搜索
        // =====================================
        Row({ space: 8 }) {

          Text('⌕')
            .fontSize(20)
            .fontColor('#98A2B3')

          TextInput({
            placeholder:
            '搜索姓名或手机号码',
            text: this.searchText
          })
            .layoutWeight(1)
            .height(44)
            .fontSize(14)
            .backgroundColor(
              Color.Transparent
            )
            .onChange(
              (value: string) => {
                this.searchText =
                  value
              }
            )
        }
        .width('100%')
        .height(50)
        .padding({
          left: 14,
          right: 14
        })
        .backgroundColor('#FFFFFF')
        .borderRadius(17)


        // =====================================
        // 分组
        // =====================================
        Scroll() {
          Row({ space: 8 }) {
            this.GroupChip('全部')
            this.GroupChip('收藏')
            this.GroupChip('家人')
            this.GroupChip('同学')
            this.GroupChip('老师')
            this.GroupChip('其他')
          }
        }
        .scrollable(
          ScrollDirection.Horizontal
        )
        .scrollBar(
          BarState.Off
        )
        .width('100%')


        // =====================================
        // 联系人区域
        // =====================================
        if (this.loading) {

          Column({ space: 12 }) {
            Text('正在加载联系人...')
              .fontSize(15)
              .fontColor('#98A2B3')
          }
          .layoutWeight(1)
          .width('100%')
          .justifyContent(
            FlexAlign.Center
          )

        } else if (
          this.getVisibleContacts()
            .length === 0
        ) {

          Column({ space: 12 }) {

            Text('👤')
              .fontSize(48)

            Text(
              this.contacts.length === 0
                ? '暂无联系人'
                : '未找到联系人'
            )
              .fontSize(20)
              .fontWeight(
                FontWeight.Bold
              )
              .fontColor('#344054')

            Text(
              this.contacts.length === 0
                ? '点击右上角“+ 添加”创建第一个联系人'
                : '请尝试其他搜索条件或分组'
            )
              .fontSize(13)
              .fontColor('#98A2B3')
          }
          .layoutWeight(1)
          .width('100%')
          .justifyContent(
            FlexAlign.Center
          )
          .alignItems(
            HorizontalAlign.Center
          )

        } else {

          List({ space: 10 }) {

            ForEach(
              this.getVisibleContacts(),

              (
                item: ContactItem
              ) => {

                ListItem() {

                  Row({ space: 13 }) {

                    // 头像
                    Text(
                      item.name.length > 0
                        ? item.name.charAt(0)
                        : '?'
                    )
                      .width(52)
                      .height(52)
                      .textAlign(
                        TextAlign.Center
                      )
                      .fontSize(20)
                      .fontWeight(
                        FontWeight.Bold
                      )
                      .fontColor('#FFFFFF')
                      .backgroundColor(
                        this.getAvatarColor(
                          item.groupName
                        )
                      )
                      .borderRadius(26)


                    // 信息
                    Column({ space: 5 }) {

                      Row({ space: 8 }) {

                        Text(item.name)
                          .fontSize(18)
                          .fontWeight(
                            FontWeight.Bold
                          )
                          .fontColor(
                            '#182431'
                          )

                        Text(
                          item.groupName
                        )
                          .fontSize(11)
                          .fontColor(
                            '#3563E9'
                          )
                          .padding({
                            left: 8,
                            right: 8,
                            top: 3,
                            bottom: 3
                          })
                          .backgroundColor(
                            '#EEF4FF'
                          )
                          .borderRadius(10)
                      }

                      Text(item.phone)
                        .fontSize(14)
                        .fontColor(
                          '#667085'
                        )

                      if (
                        item.email.length >
                          0
                      ) {
                        Text(item.email)
                          .fontSize(12)
                          .fontColor(
                            '#98A2B3'
                          )
                          .maxLines(1)
                      }
                    }
                    .layoutWeight(1)
                    .alignItems(
                      HorizontalAlign.Start
                    )


                    // 删除
                    Column({ space: 8 }) {

                      // 收藏
                      Text(
                        item.isFavorite
                          ? '★'
                          : '☆'
                      )
                        .fontSize(23)
                        .fontColor(
                          item.isFavorite
                            ? '#F79009'
                            : '#98A2B3'
                        )
                        .onClick(() => {
                          this.toggleFavorite(
                            item.id,
                            item.isFavorite
                          )
                        })


                      // 查看详情
                      Text('详情 ›')
                        .fontSize(13)
                        .fontColor('#3563E9')
                        .padding({
                          left: 9,
                          right: 9,
                          top: 6,
                          bottom: 6
                        })
                        .backgroundColor('#EEF4FF')
                        .borderRadius(11)
                        .onClick(() => {

                          const param:
                            ContactRouteParam =
                            new ContactRouteParam(
                              item.id
                            )

                          this.pageStack
                            .pushPathByName(
                              'contactDetail',
                              param
                            )
                        })
                    }
                    .alignItems(
                      HorizontalAlign.Center
                    )
                  }
                  .width('100%')
                  .padding(15)
                  .backgroundColor(
                    '#FFFFFF'
                  )
                  .borderRadius(20)
                }
              },

              (item: ContactItem) =>
              item.id.toString() +
                '_' +
                (
                  item.isFavorite
                    ? '1'
                    : '0'
                )
            )
          }
          .layoutWeight(1)
          .width('100%')
          .scrollBar(
            BarState.Off
          )
        }
      }
      .width('100%')
      .height('100%')
      .padding({
        left: 16,
        right: 16,
        top: 14,
        bottom: 12
      })
      .backgroundColor('#F5F7FB')
    }
    .title('本地通讯录')

    // 从“添加联系人”返回时
    // 自动重新读取数据库
    .onShown(() => {
      this.loadContacts()
    })
  }

  private async toggleFavorite(
    id: number,
    currentFavorite: boolean
  ): Promise<void> {

    const newFavorite: boolean =
      !currentFavorite


    // ==========================================
    // 1. 先立即刷新本地 UI
    // ==========================================
    const newContacts:
      ContactItem[] = []

    for (
      let i: number = 0;
      i < this.contacts.length;
      i++
    ) {

      const oldItem:
        ContactItem =
        this.contacts[i]

      if (
        oldItem.id === id
      ) {

        const newItem:
          ContactItem = {

          id:
          oldItem.id,

          name:
          oldItem.name,

          phone:
          oldItem.phone,

          groupName:
          oldItem.groupName,

          email:
          oldItem.email,

          note:
          oldItem.note,

          createdAt:
          oldItem.createdAt,

          isFavorite:
          newFavorite
        }

        newContacts.push(
          newItem
        )

      } else {

        newContacts.push(
          oldItem
        )
      }
    }

    // 整个替换 @State 数组
    // 让 ArkUI 立即感知变化
    this.contacts =
      newContacts


    // ==========================================
    // 2. 再更新数据库
    // ==========================================
    try {

      const rows: number =
        await ContactStore
          .toggleFavorite(
            id,
            currentFavorite
          )

      if (rows > 0) {

        // 再从数据库读取一次
        // 同时实现“收藏联系人排在前面”
        const latestContacts:
          ContactItem[] =
          await ContactStore.getAll()

        this.contacts =
          latestContacts

      } else {

        // 数据库修改失败
        // 恢复真实数据
        await this.loadContacts()
      }

    } catch (error) {

      console.error(
        'Toggle favorite failed: ' +
          JSON.stringify(error)
      )

      // 出错时恢复数据库真实状态
      await this.loadContacts()
    }
  }


}