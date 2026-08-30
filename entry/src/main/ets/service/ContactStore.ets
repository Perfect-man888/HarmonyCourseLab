import { relationalStore } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';


export interface ContactItem {
  id: number
  name: string
  phone: string
  groupName: string
  email: string
  note: string
  createdAt: number
  isFavorite: boolean
}


export class ContactRouteParam {
  contactId: number

  constructor(contactId: number) {
    this.contactId = contactId
  }
}


export class ContactStore {
  private static store:
  relationalStore.RdbStore | undefined =
    undefined

  private static initialized: boolean = false

  private static readonly TABLE_NAME: string =
    'contacts'


  // ==========================================
  // 初始化数据库
  // ==========================================
  static async init(
    context: common.UIAbilityContext
  ): Promise<void> {

    if (
      ContactStore.initialized &&
        ContactStore.store !== undefined
    ) {
      return
    }

    const config:
      relationalStore.StoreConfig = {
      name: 'harmony_course_contacts.db',
      securityLevel:
      relationalStore.SecurityLevel.S1
    }

    const store:
      relationalStore.RdbStore =
      await relationalStore.getRdbStore(
        context,
        config
      )

    const createTableSql: string =
      'CREATE TABLE IF NOT EXISTS contacts (' +
        'id INTEGER PRIMARY KEY AUTOINCREMENT, ' +
        'name TEXT NOT NULL, ' +
        'phone TEXT NOT NULL, ' +
        'group_name TEXT NOT NULL, ' +
        'email TEXT, ' +
        'note TEXT, ' +
        'created_at INTEGER NOT NULL, ' +
        'favorite INTEGER NOT NULL DEFAULT 0' +
        ')'

    await store.executeSql(
      createTableSql
    )

    // 兼容之前已经创建过的旧数据库
    await ContactStore.ensureFavoriteColumn(
      store
    )

    ContactStore.store = store
    ContactStore.initialized = true
  }


  // ==========================================
  // 检查旧数据库是否存在 favorite 字段
  // ==========================================
  private static async ensureFavoriteColumn(
    store: relationalStore.RdbStore
  ): Promise<void> {

    const resultSet:
      relationalStore.ResultSet =
      await store.querySql(
        'PRAGMA table_info(contacts)'
      )

    let hasFavorite: boolean = false

    const nameIndex: number =
      resultSet.getColumnIndex(
        'name'
      )

    while (
      resultSet.goToNextRow()
    ) {

      const columnName: string =
        resultSet.getString(
          nameIndex
        )

      if (
        columnName === 'favorite'
      ) {
        hasFavorite = true
        break
      }
    }

    resultSet.close()

    if (!hasFavorite) {

      await store.executeSql(
        'ALTER TABLE contacts ' +
          'ADD COLUMN favorite ' +
          'INTEGER NOT NULL DEFAULT 0'
      )
    }
  }


  // ==========================================
  // 添加联系人
  // ==========================================
  static async addContact(
    name: string,
    phone: string,
    groupName: string,
    email: string,
    note: string
  ): Promise<number> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return -1
    }

    const values:
      relationalStore.ValuesBucket = {
      name: name,
      phone: phone,
      group_name: groupName,
      email: email,
      note: note,
      created_at: Date.now(),

      // 新联系人默认不收藏
      favorite: 0
    }

    const rowId: number =
      await store.insert(
        ContactStore.TABLE_NAME,
        values
      )

    return rowId
  }


  // ==========================================
  // 获取全部联系人
  // 收藏联系人优先显示
  // ==========================================
  static async getAll():
    Promise<ContactItem[]> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return []
    }

    const sql: string =
      'SELECT ' +
        'id, name, phone, group_name, ' +
        'email, note, created_at, favorite ' +
        'FROM contacts ' +
        'ORDER BY favorite DESC, id DESC'

    // 注意：
    // 必须先得到 resultSet，
    // 才能调用 getColumnIndex()
    const resultSet:
      relationalStore.ResultSet =
      await store.querySql(sql)

    const contacts:
      ContactItem[] = []

    const idIndex: number =
      resultSet.getColumnIndex(
        'id'
      )

    const nameIndex: number =
      resultSet.getColumnIndex(
        'name'
      )

    const phoneIndex: number =
      resultSet.getColumnIndex(
        'phone'
      )

    const groupIndex: number =
      resultSet.getColumnIndex(
        'group_name'
      )

    const emailIndex: number =
      resultSet.getColumnIndex(
        'email'
      )

    const noteIndex: number =
      resultSet.getColumnIndex(
        'note'
      )

    const createdIndex: number =
      resultSet.getColumnIndex(
        'created_at'
      )

    const favoriteIndex: number =
      resultSet.getColumnIndex(
        'favorite'
      )

    while (
      resultSet.goToNextRow()
    ) {

      const contact:
        ContactItem = {

        id:
        resultSet.getLong(
          idIndex
        ),

        name:
        resultSet.getString(
          nameIndex
        ),

        phone:
        resultSet.getString(
          phoneIndex
        ),

        groupName:
        resultSet.getString(
          groupIndex
        ),

        email:
        resultSet.getString(
          emailIndex
        ),

        note:
        resultSet.getString(
          noteIndex
        ),

        createdAt:
        resultSet.getLong(
          createdIndex
        ),

        isFavorite:
        resultSet.getLong(
          favoriteIndex
        ) === 1
      }

      contacts.push(
        contact
      )
    }

    resultSet.close()

    return contacts
  }


  // ==========================================
  // 根据 ID 查询联系人
  // ==========================================
  static async getById(
    id: number
  ): Promise<ContactItem | undefined> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return undefined
    }

    const predicates:
      relationalStore.RdbPredicates =
      new relationalStore.RdbPredicates(
        ContactStore.TABLE_NAME
      )

    predicates.equalTo(
      'id',
      id
    )

    const resultSet:
      relationalStore.ResultSet =
      await store.query(
        predicates,
        [
          'id',
          'name',
          'phone',
          'group_name',
          'email',
          'note',
          'created_at',
          'favorite'
        ]
      )

    if (
      !resultSet.goToFirstRow()
    ) {
      resultSet.close()
      return undefined
    }

    const contact:
      ContactItem = {

      id:
      resultSet.getLong(
        resultSet.getColumnIndex(
          'id'
        )
      ),

      name:
      resultSet.getString(
        resultSet.getColumnIndex(
          'name'
        )
      ),

      phone:
      resultSet.getString(
        resultSet.getColumnIndex(
          'phone'
        )
      ),

      groupName:
      resultSet.getString(
        resultSet.getColumnIndex(
          'group_name'
        )
      ),

      email:
      resultSet.getString(
        resultSet.getColumnIndex(
          'email'
        )
      ),

      note:
      resultSet.getString(
        resultSet.getColumnIndex(
          'note'
        )
      ),

      createdAt:
      resultSet.getLong(
        resultSet.getColumnIndex(
          'created_at'
        )
      ),

      // 注意：
      // isFavorite 必须属于 ContactItem 对象
      isFavorite:
      resultSet.getLong(
        resultSet.getColumnIndex(
          'favorite'
        )
      ) === 1
    }

    resultSet.close()

    return contact
  }


  // ==========================================
  // 收藏 / 取消收藏
  // ==========================================
  static async toggleFavorite(
    id: number,
    currentFavorite: boolean
  ): Promise<number> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return 0
    }

    const values:
      relationalStore.ValuesBucket = {

      favorite:
      currentFavorite
        ? 0
        : 1
    }

    const predicates:
      relationalStore.RdbPredicates =
      new relationalStore.RdbPredicates(
        ContactStore.TABLE_NAME
      )

    predicates.equalTo(
      'id',
      id
    )

    const rows: number =
      await store.update(
        values,
        predicates
      )

    return rows
  }


  // ==========================================
  // 删除联系人
  // ==========================================
  static async deleteContact(
    id: number
  ): Promise<number> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return 0
    }

    const predicates:
      relationalStore.RdbPredicates =
      new relationalStore.RdbPredicates(
        ContactStore.TABLE_NAME
      )

    predicates.equalTo(
      'id',
      id
    )

    const deletedRows: number =
      await store.delete(
        predicates
      )

    return deletedRows
  }


  // ==========================================
  // 修改联系人
  // ==========================================
  static async updateContact(
    id: number,
    name: string,
    phone: string,
    groupName: string,
    email: string,
    note: string
  ): Promise<number> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return 0
    }

    const values:
      relationalStore.ValuesBucket = {

      name: name,

      phone: phone,

      group_name: groupName,

      email: email,

      note: note

      // ⚠️ 不要修改 created_at
      // ⚠️ 不要修改 favorite
    }

    const predicates:
      relationalStore.RdbPredicates =
      new relationalStore.RdbPredicates(
        ContactStore.TABLE_NAME
      )

    predicates.equalTo(
      'id',
      id
    )

    const rows: number =
      await store.update(
        values,
        predicates
      )

    return rows
  }

  static async phoneExists(
    phone: string,
    excludeId: number
  ): Promise<boolean> {

    const store:
    relationalStore.RdbStore | undefined =
      ContactStore.store

    if (store === undefined) {
      return false
    }

    const predicates:
      relationalStore.RdbPredicates =
      new relationalStore.RdbPredicates(
        ContactStore.TABLE_NAME
      )

    predicates.equalTo(
      'phone',
      phone
    )

    const resultSet:
      relationalStore.ResultSet =
      await store.query(
        predicates,
        [
          'id'
        ]
      )

    let exists: boolean = false

    while (
      resultSet.goToNextRow()
    ) {

      const currentId: number =
        resultSet.getLong(
          resultSet.getColumnIndex(
            'id'
          )
        )

      if (
        excludeId < 0 ||
          currentId !== excludeId
      ) {
        exists = true
        break
      }
    }

    resultSet.close()

    return exists
  }
}