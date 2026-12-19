// Коды ошибок хранимых процедур (SIGNAL ... MESSAGE_TEXT) → понятные сообщения для пользователя.
const MESSAGES: Record<string, string> = {
  OUT_OF_STOCK: 'Недостаточно товара на складе',
  SIZE_NOT_FOUND: 'Выбранный размер не найден',
  COLOR_NOT_FOUND: 'Выбранный цвет не найден',
  INVALID_QUANTITY: 'Некорректное количество',
  CART_ITEM_NOT_FOUND: 'Товар не найден в корзине',
  CART_EMPTY: 'Корзина пуста',
  CART_INVALID: 'Некоторые товары в корзине больше недоступны',
  PAYMENT_REQUIRED: 'Выберите способ оплаты',
  DELIVERY_TYPE_REQUIRED: 'Выберите способ получения',
  PICKUP_NOT_FOUND: 'Пункт выдачи не найден',
  ADDRESS_REQUIRED: 'Укажите адрес доставки',
  ORDER_NOT_FOUND: 'Заказ не найден',
  CANNOT_CANCEL: 'Этот заказ нельзя отменить',
  EMAIL_EXISTS: 'Этот email уже зарегистрирован',
  PHONE_EXISTS: 'Этот телефон уже используется',
};

export const friendlyError = (message?: string) =>
  (message && MESSAGES[message]) || message || 'Что-то пошло не так';