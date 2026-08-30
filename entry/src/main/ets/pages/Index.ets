import { CalculatorPage } from './CalculatorPage';
import { ContactListPage } from './ContactListPage';
import { CalculatorHistoryPage } from './CalculatorHistoryPage';
import { CustomFunctionPage } from './CustomFunctionPage';
import { ContactAddPage } from './ContactAddPage';
import {
  ContactDetailPage
} from './ContactDetailPage';

import {
  ContactEditPage
} from './ContactEditPage';

@Entry
@Component
struct Index {
  @Provide('pageStack')
  pageStack: NavPathStack = new NavPathStack();

  @Builder
  PageMap(name: string) {
    if (name === 'calculator') {
      CalculatorPage()
    } else if (name === 'contacts') {
      ContactListPage()
    } else if (name === 'calculatorHistory') {
      CalculatorHistoryPage()
    } else if (name === 'customFunction') {
      CustomFunctionPage()
    } else if (
  name === 'contactAdd'
  ) {
  ContactAddPage()
    } else if (
      name === 'contactDetail'
    ) {

      ContactDetailPage()

    } else if (
      name === 'contactEdit'
    ) {

      ContactEditPage()
    }
  }

  @Builder
  private Tag(
    text: string,
    bgColor: string = '#EEF4FF',
    textColor: string = '#3563E9'
  ) {
    Text(text)
      .fontSize(12)
      .fontColor(textColor)
      .padding({
        left: 10,
        right: 10,
        top: 5,
        bottom: 5
      })
      .backgroundColor(bgColor)
      .borderRadius(12)
  }

  build() {
    Navigation(this.pageStack) {
      Scroll() {
        Column({ space: 18 }) {

          // ==========================================
          // 顶部品牌区域
          // ==========================================
          // ==========================================
          // 顶部简介区域
          // ==========================================
          Column({ space: 12 }) {

            // 顶部标签
            Row() {
              Text('HarmonyOS 6.1')
                .fontSize(12)
                .fontWeight(FontWeight.Medium)
                .fontColor('#3563E9')
                .padding({
                  left: 11,
                  right: 11,
                  top: 5,
                  bottom: 5
                })
                .backgroundColor('#EEF4FF')
                .borderRadius(14)

              Blank()

              Text('ArkTS + ArkUI')
                .fontSize(12)
                .fontColor('#98A2B3')
            }
            .width('100%')

            // 主标题
            Text('HarmonyOS 应用开发实践')
              .fontSize(23)
              .fontWeight(FontWeight.Bold)
              .fontColor('#182431')
              .width('100%')
              .maxLines(1)

            // 副标题
            Text('科学计算器与本地通讯录')
              .fontSize(15)
              .fontColor('#667085')
              .width('100%')

            // 简短介绍
            Text('基于 HarmonyOS 6.1 构建的操作系统课程设计实践应用')
              .fontSize(13)
              .fontColor('#98A2B3')
              .lineHeight(20)
              .width('100%')

          }
          .width('100%')
          .padding({
            left: 20,
            right: 20,
            top: 18,
            bottom: 18
          })
          .backgroundColor('#FFFFFF')
          .borderRadius(22)


          // ==========================================
          // 功能模块标题
          // ==========================================
          Row() {
            Text('功能模块')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#182431')

            Blank()

            Text('2 个应用')
              .fontSize(13)
              .fontColor('#98A2B3')
          }
          .width('100%')
          .margin({ top: 4 })


          // ==========================================
          // 科学计算器
          // ==========================================
          Column({ space: 14 }) {

            Row({ space: 14 }) {

              Text('🧮')
                .fontSize(29)
                .width(56)
                .height(56)
                .textAlign(TextAlign.Center)
                .backgroundColor('#FFF4E6')
                .borderRadius(18)

              Column({ space: 5 }) {

                Text('科学计算器')
                  .fontSize(21)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#182431')

                Text('数学运算与函数计算')
                  .fontSize(13)
                  .fontColor('#667085')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('›')
                .fontSize(30)
                .fontColor('#98A2B3')
            }
            .width('100%')
            .alignItems(VerticalAlign.Center)


            Row({ space: 7 }) {
              this.Tag(
                '基础计算',
                '#EEF4FF',
                '#3563E9'
              )

              this.Tag(
                '科学函数',
                '#EEF4FF',
                '#3563E9'
              )

              this.Tag(
                '自定义函数',
                '#FFF1F3',
                '#D9485F'
              )
            }


            Text('支持四则运算、三角函数、对数、开方、幂运算以及用户自定义函数。')
              .fontSize(14)
              .fontColor('#667085')
              .lineHeight(21)
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .onClick(() => {
            this.pageStack.pushPathByName(
              'calculator',
              ''
            )
          })


          // ==========================================
          // 本地通讯录
          // ==========================================
          Column({ space: 14 }) {

            Row({ space: 14 }) {

              Text('👤')
                .fontSize(29)
                .width(56)
                .height(56)
                .textAlign(TextAlign.Center)
                .backgroundColor('#ECFDF3')
                .borderRadius(18)

              Column({ space: 5 }) {

                Text('本地通讯录')
                  .fontSize(21)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#182431')

                Text('联系人与分组管理')
                  .fontSize(13)
                  .fontColor('#667085')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('›')
                .fontSize(30)
                .fontColor('#98A2B3')
            }
            .width('100%')
            .alignItems(VerticalAlign.Center)


            Row({ space: 7 }) {

              this.Tag(
                '联系人',
                '#ECFDF3',
                '#027A48'
              )

              this.Tag(
                '分组管理',
                '#ECFDF3',
                '#027A48'
              )

              this.Tag(
                '本地存储',
                '#FFF7ED',
                '#C4320A'
              )
            }


            Text('支持联系人添加、编辑、删除、分组、搜索以及本地数据持久化。')
              .fontSize(14)
              .fontColor('#667085')
              .lineHeight(21)
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .onClick(() => {
            this.pageStack.pushPathByName(
              'contacts',
              ''
            )
          })


          // ==========================================
          // 底部信息
          // ==========================================
          Row() {

            Text('ArkTS + ArkUI')
              .fontSize(12)
              .fontColor('#98A2B3')

            Blank()

            Text('HarmonyCourseLab · 2026')
              .fontSize(12)
              .fontColor('#98A2B3')
          }
          .width('100%')
          .padding({
            left: 4,
            right: 4,
            top: 8,
            bottom: 28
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
    .title('HarmonyCourseLab')
    .mode(NavigationMode.Stack)
    .navDestination(this.PageMap)
  }
}