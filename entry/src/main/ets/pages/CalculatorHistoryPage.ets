import {
  CalculationRecord,
  CalculatorHistoryStore
} from '../service/CalculatorHistoryStore';

import { common } from '@kit.AbilityKit';

@Component
export struct CalculatorHistoryPage {
  @State records: CalculationRecord[] = []

  aboutToAppear(): void {
    const context =
      getContext(this) as
        common.UIAbilityContext

    CalculatorHistoryStore.init(
      context
    )

    this.refresh()
  }

  private refresh(): void {
    this.records =
      CalculatorHistoryStore.getAll()
  }

  build() {
    NavDestination() {
      Column({ space: 14 }) {

        Row() {
          Text('计算记录')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#182431')

          Blank()

          if (this.records.length > 0) {
            Text('清空')
              .fontSize(14)
              .fontColor('#D92D20')
              .padding({
                left: 12,
                right: 12,
                top: 7,
                bottom: 7
              })
              .backgroundColor('#FEE4E2')
              .borderRadius(14)
              .onClick(() => {
                CalculatorHistoryStore.clear()
                this.refresh()
              })
          }
        }
        .width('100%')

        if (this.records.length === 0) {
          Column({ space: 12 }) {
            Text('🧾')
              .fontSize(48)

            Text('暂无计算记录')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#344054')

            Text('完成计算后，历史记录会显示在这里')
              .fontSize(14)
              .fontColor('#98A2B3')
          }
          .width('100%')
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
        } else {
          List({ space: 10 }) {
            ForEach(
              this.records,
              (item: CalculationRecord) => {
                ListItem() {
                  Column({ space: 8 }) {

                    Row() {
                      Text(item.expression)
                        .fontSize(16)
                        .fontColor('#667085')
                        .layoutWeight(1)

                      Text('删除')
                        .fontSize(12)
                        .fontColor('#D92D20')
                        .onClick(() => {
                          CalculatorHistoryStore.remove(
                            item.id
                          )
                          this.refresh()
                        })
                    }
                    .width('100%')

                    Text('= ' + item.result)
                      .fontSize(24)
                      .fontWeight(FontWeight.Bold)
                      .fontColor('#182431')
                      .width('100%')

                    Text(item.time)
                      .fontSize(11)
                      .fontColor('#98A2B3')
                      .width('100%')
                  }
                  .width('100%')
                  .padding(16)
                  .backgroundColor('#FFFFFF')
                  .borderRadius(18)
                }
              },
              (item: CalculationRecord) =>
              item.id.toString()
            )
          }
          .width('100%')
          .layoutWeight(1)
        }
      }
      .width('100%')
      .height('100%')
      .padding({
        left: 16,
        right: 16,
        top: 16,
        bottom: 16
      })
      .backgroundColor('#F5F7FB')
    }
    .title('计算历史')
  }
}