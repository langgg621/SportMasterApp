import db from './mockdata.json';

export interface MockResult { status: number; body: any }

export class MockHttpError extends Error {
  status: number;
  body: any;
  constructor(status: number, message: string, extra: any = {}) {
    super(message);
    this.status = status;
    this.body = { success: false, message, ...extra };
  }
}

// ======================= Настройки =======================
const SP_ERROR_STATUS = 400;       // код HTTP для ошибок SIGNAL 45000 (OUT_OF_STOCK, CART_EMPTY ...). Проверьте errorHandler сервера.
const STRICT_AUTH = false;         
const DEFAULT_USER_EMAIL = 'test@sportmaster.com'; 
const ENRICH_LISTS = true;        

// ======================= Данные (копия дампа) =======================
const clone = <T,>(x: T): T => JSON.parse(JSON.stringify(x));
let T: Record<string, any[]> = clone(db as any);
let session = { userId: '' };
let failNext = new Set<string>();

const resetState = () => {
  T = clone(db as any);
  session.userId = T.users.find((u) => u.Email === DEFAULT_USER_EMAIL)?.UserID ?? T.users[0].UserID;
  failNext = new Set();
};
resetState();

// mockControl.failNext('POST /orders') — следующий такой запрос вернёт ошибку 500 (для демонстрации «Повторить»)
export const mockControl = {
  failNext: (key: string) => { failNext.add(key); },
  reset: resetState,
};

// ======================= Утилиты =======================
const sleep = (ms: number) => new Promise<void>((r) => setTimeout(r, ms));
const uuid = () => 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (c) => {
  const r = (Math.random() * 16) | 0;
  return (c === 'x' ? r : (r & 3) | 8).toString(16);
});
const nowIso = () => new Date().toISOString();
const num = (v: any) => (v != null ? Number(v) : null);
const round2 = (n: number) => Math.round((n + Number.EPSILON) * 100) / 100;
const norm = (s: any) => String(s ?? '').toLowerCase().replace(/ё/g, 'е'); // ai_ci коллация MySQL
const csv = (v: any): string[] => (v == null || String(v).trim() === '' ? [] : String(v).split(',')); // FIND_IN_SET: без trim
const inSet = (value: any, list: string[]) => list.includes(String(value));
const flag = (v: any) => (v === true || v === 1 || v === '1' || v === 'true' ? 1 : null);
const clamp = (n: number, lo: number, hi: number) => Math.min(Math.max(n, lo), hi);
const decode = (s: string) => { try { return decodeURIComponent(s.replace(/\+/g, ' ')); } catch { return s; } };
const parseQuery = (qs: string) => {
  const out: Record<string, string> = {};
  qs.split('&').forEach((pair) => {
    if (!pair) return;
    const i = pair.indexOf('=');
    out[decode(i < 0 ? pair : pair.slice(0, i))] = i < 0 ? '' : decode(pair.slice(i + 1));
  });
  return out;
};
const safeJson = (s: string) => { try { return JSON.parse(s); } catch { return {}; } };
const cmp = (a: any, b: any) => (a < b ? -1 : a > b ? 1 : 0);
const sortBy = <X,>(arr: X[], ...keys: Array<(x: X) => any>) =>
  [...arr].sort((a, b) => {
    for (const k of keys) {
      const x = k(a), y = k(b);
      const c = x && typeof x === 'object' && '__desc' in x ? cmp(y.__desc, x.__desc) : cmp(x, y);
      if (c) return c;
    }
    return 0;
  });
const sortDesc = <X,>(f: (x: X) => any) => (x: X) => ({ __desc: f(x) }); // ORDER BY ... DESC

// Ошибка хранимой процедуры (SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '...')
const sp = (code: string): never => { throw new MockHttpError(SP_ERROR_STATUS, code); };

const effPrice = (p: any) =>
  p.IsSale === 1 && (p.Discount || 0) > 0 ? round2((p.Price * (100 - p.Discount)) / 100) : p.Price;
const setting = (key: string, fallback: number) => {
  const r = T.app_settings.find((s) => s.SettingKey === key);
  return r ? Number(r.SettingValue) : fallback;
};
const stockOf = (productId: string) =>
  T.product_sizes.filter((s) => s.ProductID === productId).reduce((a, s) => a + (s.StockQuantity || 0), 0);
const hasStock = (productId: string) => T.product_sizes.some((s) => s.ProductID === productId && (s.StockQuantity || 0) > 0);
const brandName = (id: string) => T.brands.find((b) => b.BrandID === id)?.Name;
const categoryName = (id: string) => T.categories.find((c) => c.CategoryID === id)?.Name;
const sizesJson = (pid: string, withCm: boolean) =>
  sortBy(T.product_sizes.filter((s) => s.ProductID === pid), (s) => s.ID).map((s) => ({
    sizeID: s.ID, size: s.Size, stock: s.StockQuantity || 0, ...(withCm ? { cm: s.FootLengthCm } : {}),
  }));
const colorsJson = (pid: string) =>
  sortBy(T.product_colors.filter((c) => c.ProductID === pid), (c) => c.ColorID)
    .map((pc) => T.colors.find((c) => c.ColorID === pc.ColorID))
    .filter(Boolean)
    .map((c: any) => ({ colorID: c.ColorID, name: c.ColorName, type: c.ColorType }));
const reviewsOf = (pid: string) => T.product_reviews.filter((r) => r.ProductID === pid);

// ======================= Модели (JSON как у Express) =======================
const mapProduct = (r: any, x: any = {}) => ({
  id: r.ProductID, productName: r.ProductName, sku: r.SKU, price: num(r.Price), discount: r.Discount,
  categoryId: r.CategoryID, brandId: r.BrandID, gender: r.Gender, season: r.Season, sportType: r.SportType,
  upperMaterial: r.UpperMaterial, fastener: r.Fastener, waterProtection: r.WaterProtection, insulation: r.Insulation,
  isSale: !!r.IsSale, isBestPrice: !!r.IsBestPrice, isNewCollection: !!r.IsNewCollection, isComingSoon: !!r.IsComingSoon,
  isExclusive: !!r.IsExclusive, isPremium: !!r.IsPremium, isEco: !!r.IsEco,
  imageUrl: r.ImageUrl, description: r.Description, createdDate: r.CreatedDate,
  newPrice: effPrice(r), brandName: x.brandName ?? brandName(r.BrandID), categoryName: x.categoryName,
  totalStock: x.totalStock, sizes: x.sizes ?? [], colors: x.colors ?? [],
  avgRating: num(x.avgRating), reviewCount: x.reviewCount, bonusAmount: x.bonusAmount,
  technologies: x.technologies ?? [], characteristics: x.characteristics ?? [], collections: x.collections ?? [],
});
const enrich = (r: any) => (ENRICH_LISTS
  ? { sizes: sizesJson(r.ProductID, false), colors: colorsJson(r.ProductID), totalStock: stockOf(r.ProductID) }
  : { totalStock: stockOf(r.ProductID) });

const mapUser = (u: any) => u && ({
  id: u.UserID, fullName: u.FullName, userName: u.UserName, email: u.Email, phone: u.Phone, address: u.Address,
  sex: u.Sex, bonusPoints: u.BonusPoints, membershipRank: u.MembershipRank, createdAt: u.CreatedDate, updatedAt: u.UpdateDate,
});
const mapPickup = (p: any) => ({
  id: p.PickupID, name: p.Name, address: p.Address, latitude: num(p.Latitude), longitude: num(p.Longitude),
  workingHours: p.WorkingHours, storageDays: p.StorageDays, isActive: !!p.IsActive, pointType: p.PointType,
  pickupFee: num(p.PickupFee), etaDaysMin: p.EtaDaysMin, etaDaysMax: p.EtaDaysMax, isInstant: !!p.IsInstant, prepayPercent: p.PrepayPercent,
});
const mapSysKey = (k: any) => ({ id: k.ID, parentId: k.ParentID, codeKey: k.CodeKey, codeValue: k.CodeValue, description: k.Description, sortOrder: k.SortOrder });
const mapSection = (s: any) => ({ id: s.ItemID, sectionType: s.SectionType, title: s.Title, imageUrl: s.ImageUrl, linkUrl: s.LinkUrl, sortOrder: s.SortOrder, isActive: false });
const mapBanner = (b: any) => b && ({ id: b.BannerID, title: b.Title, imageUrl: b.ImageUrl, linkUrl: b.LinkUrl, isActive: !!b.IsActive, displayOrder: b.DisplayOrder, type: b.Type });
const mapCategory = (c: any) => ({ id: c.CategoryID, name: c.Name, icon: c.Icon, parentId: c.ParentID, isActive: !!c.IsActive });
const mapOrderItem = (i: any, productName?: any, imageUrl?: any, sizeName?: any, colorName?: any) => ({
  id: i.ID, orderId: undefined, productId: i.ProductID, colorId: i.ColorID, sizeId: i.SizeID,
  unitPrice: num(i.UnitPrice), quantity: i.Quantity, lineTotal: num(i.LineTotal), productName, imageUrl, sizeName, colorName,
});

// ======================= Авторизация =======================
function authUser(headers?: any): any {
  const raw = headers?.Authorization ?? headers?.authorization ?? headers?.get?.('Authorization') ?? '';
  const token = String(raw).replace(/^Bearer\s+/i, '');
  if (!token) {
    if (STRICT_AUTH) throw new MockHttpError(401, 'Требуется авторизация');
    return T.users.find((u) => u.UserID === session.userId);
  }
  const id = token.startsWith('mock-token:') ? token.split(':')[1] : session.userId;
  const user = T.users.find((u) => u.UserID === id);
  if (!user) throw new MockHttpError(401, 'Требуется авторизация');
  session.userId = user.UserID;
  return user;
}

// ======================= Корзина =======================
const cartRows = (userId: string) =>
  sortBy(T.cart_items.filter((c) => c.UserID === userId && c.IsDelete === 0),
    sortDesc((c: any) => c.CreateDate), (c: any) => c.ID);

// usp_cartItems_GetByUserID: INNER JOIN products, INNER JOIN product_sizes, LEFT JOIN colors
const cartList = (userId: string) => cartRows(userId).flatMap((ci) => {
  const p = T.products.find((x) => x.ProductID === ci.ProductID);
  const ps = T.product_sizes.find((s) => s.ID === ci.SizeID);
  if (!p || !ps) return [];
  const cl = T.colors.find((c) => c.ColorID === ci.ColorID);
  const newPrice = effPrice(p);
  const stock = ps.StockQuantity || 0;
  return [{
    id: ci.ID, userId: undefined, productId: ci.ProductID, sizeId: ci.SizeID, colorId: ci.ColorID, quantity: ci.Quantity,
    productName: p.ProductName, imageUrl: p.ImageUrl, price: num(p.Price), discount: p.Discount, newPrice: num(newPrice),
    lineTotal: round2(newPrice * ci.Quantity), sizeName: ps.Size, sizeStock: stock, isOverStock: ci.Quantity > stock,
    colorName: cl?.ColorName,
  }];
});
const cartBody = (userId: string) => ({ status: 200, body: { success: true, data: cartList(userId) } });

function cartAdd(userId: string, b: any): MockResult {
  const qty = b.quantity ?? 1;
  if (qty <= 0) sp('INVALID_QUANTITY');
  const size = T.product_sizes.find((s) => s.ID === b.sizeId && s.ProductID === b.productId);
  if (!size) sp('SIZE_NOT_FOUND');
  const colorId = b.colorId ?? null;
  if (colorId !== null && !T.product_colors.some((c) => c.ProductID === b.productId && c.ColorID === colorId)) sp('COLOR_NOT_FOUND');
  const same = T.cart_items.filter((c) => c.UserID === userId && c.ProductID === b.productId && c.SizeID === b.sizeId
    && (c.ColorID ?? null) === colorId && c.IsDelete === 0);
  const existingQty = same.reduce((a, c) => a + c.Quantity, 0);
  const existing = sortBy(same, (c: any) => c.ID).pop(); // MAX(ID)
  if (existingQty + qty > (size.StockQuantity || 0)) sp('OUT_OF_STOCK');
  if (!existing) {
    T.cart_items.push({ ID: uuid(), UserID: userId, ProductID: b.productId, Quantity: qty, SizeID: b.sizeId, ColorID: colorId,
      IsDelete: 0, CreateDate: nowIso(), UpdatedDate: nowIso() });
  } else { existing.Quantity = existingQty + qty; existing.UpdatedDate = nowIso(); }
  return cartBody(userId);
}

function cartUpdate(userId: string, id: string, quantity: any): MockResult {
  if (quantity == null) sp('INVALID_QUANTITY');
  const ci = T.cart_items.find((c) => c.ID === id && c.UserID === userId && c.IsDelete === 0);
  const ps = ci && T.product_sizes.find((s) => s.ID === ci.SizeID);
  if (!ci || !ps) sp('CART_ITEM_NOT_FOUND');
  if (quantity <= 0) { ci.IsDelete = 1; ci.UpdatedDate = nowIso(); }
  else {
    if (quantity > (ps.StockQuantity || 0)) sp('OUT_OF_STOCK');
    ci.Quantity = quantity; ci.UpdatedDate = nowIso();
  }
  return cartBody(userId);
}

// ======================= Заказы =======================
const ORDER_STATUS_TEXT: Record<number, string> = { 1: 'Создан', 2: 'В пути', 3: 'Выполнен', 4: 'Отменён' };
const MONTHS = ['января', 'февраля', 'марта', 'апреля', 'мая', 'июня', 'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'];

function orderDetail(orderId: string, userId: string | null) {
  const o = T.orders.find((x) => x.ID === orderId && (userId == null || x.UserID === userId));
  if (!o) sp('ORDER_NOT_FOUND');
  const pp = T.pickup_points.find((p) => p.PickupID === o.PickupID);
  const items = sortBy(T.order_items.filter((i) => i.OrderID === orderId), (i: any) => i.ID).map((i) => {
    const p = T.products.find((x) => x.ProductID === i.ProductID);
    const ps = T.product_sizes.find((s) => s.ID === i.SizeID);
    const cl = T.colors.find((c) => c.ColorID === i.ColorID);
    return mapOrderItem(i, p?.ProductName, p?.ImageUrl, ps?.Size, cl?.ColorName);
  });
  return {
    id: o.ID, orderNumber: o.OrderNumber, userId: o.UserID, pickupId: o.PickupID, shippingAddress: o.ShippingAddress,
    shippingPhone: o.ShippingPhone, deliveryType: o.DeliveryType, shippingFee: num(o.ShippingFee), subtotal: num(o.Subtotal),
    paymentType: o.PaymentType, totalAmount: num(o.TotalAmount), discountAmount: num(o.DiscountAmount), status: o.Status,
    createDate: o.CreateDate, pickupName: pp?.Name, pickupAddress: pp?.Address, pickupWorkingHours: pp?.WorkingHours, items,
  };
}

function orderCreate(userId: string, b: any): MockResult {
  const deliveryType = String(b.deliveryType ?? '').trim();
  const paymentType = String(b.paymentType ?? '').trim();
  if (!deliveryType) sp('DELIVERY_TYPE_REQUIRED');
  if (!paymentType) sp('PAYMENT_REQUIRED');
  const pickupId = b.pickupId ?? null;
  const address = String(b.shippingAddress ?? '').trim();
  if (pickupId !== null) {
    if (!T.pickup_points.some((p) => p.PickupID === pickupId && (p.IsActive ?? 1) === 1)) sp('PICKUP_NOT_FOUND');
  } else if (!address) sp('ADDRESS_REQUIRED');
  const fee = Math.max(Number(b.shippingFee) || 0, 0);
  const disc = Math.max(Number(b.discountAmount) || 0, 0);

  const rows = cartRows(userId);
  if (!rows.length) sp('CART_EMPTY');
  const bad = rows.some((ci) => !T.product_sizes.some((s) => s.ID === ci.SizeID && s.ProductID === ci.ProductID)
    || !T.products.some((p) => p.ProductID === ci.ProductID));
  if (bad) sp('CART_INVALID');
  const bySize: Record<string, number> = {};
  rows.forEach((ci) => { bySize[ci.SizeID] = (bySize[ci.SizeID] || 0) + ci.Quantity; });
  if (Object.entries(bySize).some(([sid, q]) => q > (T.product_sizes.find((s) => s.ID === sid)?.StockQuantity || 0))) sp('OUT_OF_STOCK');

  const priced = rows.map((ci) => {
    const p = T.products.find((x) => x.ProductID === ci.ProductID);
    const unit = effPrice(p);
    return { ci, unit, line: round2(unit * ci.Quantity) };
  });
  const subtotal = round2(priced.reduce((a, x) => a + x.line, 0));
  const total = Math.max(subtotal + fee - disc, 0);
  const user = T.users.find((u) => u.UserID === userId);
  const phone = String(b.shippingPhone ?? '').trim() || user?.Phone || null;

  const d = new Date();
  const yymmdd = `${String(d.getFullYear()).slice(2)}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2, '0')}`;
  const id = uuid();
  T.orders.push({
    ID: id, OrderNumber: `SM${yymmdd}${uuid().replace(/-/g, '').slice(0, 6).toUpperCase()}`, UserID: userId, PickupID: pickupId,
    ShippingAddress: address || null, ShippingPhone: phone, DeliveryType: deliveryType, ShippingFee: fee, Subtotal: subtotal,
    PaymentType: paymentType, TotalAmount: total, DiscountAmount: disc, Status: 1, CreateDate: nowIso(),
  });
  priced.forEach((x) => T.order_items.push({ ID: uuid(), OrderID: id, ProductID: x.ci.ProductID, ColorID: x.ci.ColorID,
    SizeID: x.ci.SizeID, UnitPrice: x.unit, Quantity: x.ci.Quantity, LineTotal: x.line }));
  Object.entries(bySize).forEach(([sid, q]) => { const s = T.product_sizes.find((z) => z.ID === sid); s.StockQuantity = (s.StockQuantity || 0) - q; });
  rows.forEach((ci) => { ci.IsDelete = 1; ci.UpdatedDate = nowIso(); });
  return { status: 201, body: { success: true, data: orderDetail(id, userId) } };
}

function orderUpdateStatus(orderId: string, newStatus: any) {
  if (newStatus == null || !(newStatus >= 1 && newStatus <= 4)) sp('INVALID_STATUS');
  const o = T.orders.find((x) => x.ID === orderId);
  if (!o) sp('ORDER_NOT_FOUND');
  if (o.Status === 3 || o.Status === 4) sp('ORDER_FINALIZED');
  if (newStatus < o.Status) sp('INVALID_TRANSITION');
  if (newStatus === 4) {
    T.order_items.filter((i) => i.OrderID === orderId).forEach((i) => {
      const s = T.product_sizes.find((z) => z.ID === i.SizeID); if (s) s.StockQuantity = (s.StockQuantity || 0) + i.Quantity;
    });
  }
  o.Status = newStatus;
  return { ID: o.ID, OrderNumber: o.OrderNumber, Status: o.Status, TotalAmount: num(o.TotalAmount) }; // сырая строка, как в SP
}

function orderConfirmation(orderId: string, userId: string) {
  const o = T.orders.find((x) => x.ID === orderId && x.UserID === userId);
  if (!o) sp('ORDER_NOT_FOUND');
  const pp = T.pickup_points.find((p) => p.PickupID === o.PickupID);
  const courierEta = Math.min(...T.delivery_options.filter((d) => d.OptionCode === 'courier' && d.IsActive === 1).map((d) => d.EtaDaysMin), Infinity);
  const etaDays = pp?.EtaDaysMin ?? (Number.isFinite(courierEta) ? courierEta : 0);
  const created = new Date(o.CreateDate);
  const base = new Date(Date.UTC(created.getUTCFullYear(), created.getUTCMonth(), created.getUTCDate() + etaDays));
  const payMin = setting('order.pay_window_minutes', 60);
  return {
    orderId: o.ID, orderNumber: o.OrderNumber, status: o.Status, statusText: ORDER_STATUS_TEXT[o.Status] ?? '',
    totalAmount: Number(o.TotalAmount), paymentType: o.PaymentType, deliveryType: o.DeliveryType, createDate: o.CreateDate,
    pickupName: pp?.Name, pickupAddress: pp?.Address ?? o.ShippingAddress,
    availableFrom: base.toISOString(), availableFromText: `${base.getUTCDate()} ${MONTHS[base.getUTCMonth()]}`,
    payBefore: new Date(created.getTime() + payMin * 60000).toISOString(),
    items: sortBy(T.order_items.filter((i) => i.OrderID === orderId), (i: any) => i.ID).map((i) => {
      const p = T.products.find((x) => x.ProductID === i.ProductID);
      return mapOrderItem({ ...i, ID: undefined, ColorID: undefined, SizeID: undefined, UnitPrice: undefined, LineTotal: undefined }, p?.ProductName, p?.ImageUrl);
    }),
  };
}

// ======================= Товары =======================
function productsList(f: Record<string, any>) {
  const pageSize = clamp(Number(f.pageSize) || 20, 1, 100);
  const page = Math.max(Number(f.page) || 1, 1);
  const sort = String(f.sortBy ?? '').trim() || 'newest';
  const kw = String(f.keyword ?? '').trim();
  const like = kw ? norm(kw) : null;

  // дерево категорий (рекурсивный CTE)
  const catId = String(f.categoryId ?? '').trim();
  const tree = new Set<string>();
  if (catId) {
    const walk = (id: string) => { tree.add(id); T.categories.filter((c) => c.ParentID === id).forEach((c) => walk(c.CategoryID)); };
    walk(catId);
  }
  const brandIds = csv(f.brandIds), sportType = csv(f.sportType), season = csv(f.season), sizes = csv(f.sizes), colorIds = csv(f.colorIds);
  const fastener = csv(f.fastener), material = csv(f.material), pronation = csv(f.pronation), training = csv(f.training);
  const soleColor = csv(f.soleColor), shoeWidth = csv(f.shoeWidth), water = csv(f.waterProtection), insulation = csv(f.insulation);
  const techs = csv(f.technologies), collections = csv(f.collectionIds);
  const gender = f.gender === undefined || f.gender === null || f.gender === '' ? null : Number(f.gender);
  const onlySale = flag(f.onlySale) ?? 0, barefoot = flag(f.isBarefoot) ?? 0, best = flag(f.isBestPrice) ?? 0, isNew = flag(f.isNew) ?? 0;
  const soon = flag(f.isComingSoon) ?? 0, excl = flag(f.isExclusive) ?? 0, prem = flag(f.isPremium) ?? 0, eco = flag(f.isEco) ?? 0;
  const min = f.minPrice === undefined || f.minPrice === '' ? null : Number(f.minPrice);
  const max = f.maxPrice === undefined || f.maxPrice === '' ? null : Number(f.maxPrice);

  const filtered = T.products.filter((p) =>
    (soon === 1 || hasStock(p.ProductID))
    && (!catId || tree.has(p.CategoryID))
    && (!brandIds.length || inSet(p.BrandID, brandIds))
    && (gender === null || p.Gender === gender || (p.Gender === 3 && (gender === 1 || gender === 2)))
    && (!sportType.length || inSet(p.SportType, sportType))
    && (!season.length || inSet(p.Season, season))
    && (!sizes.length || T.product_sizes.some((s) => s.ProductID === p.ProductID && inSet(s.Size, sizes) && (s.StockQuantity || 0) > 0))
    && (!colorIds.length || T.product_colors.some((c) => c.ProductID === p.ProductID && inSet(c.ColorID, colorIds)))
    && (!like || norm(p.ProductName).includes(like) || norm(p.SKU).includes(like) || norm(categoryName(p.CategoryID)).includes(like))
    && (!fastener.length || inSet(p.Fastener, fastener))
    && (!material.length || inSet(p.UpperMaterial, material))
    && (!pronation.length || inSet(p.Pronation, pronation))
    && (!training.length || inSet(p.TrainingType, training))
    && (!soleColor.length || inSet(p.SoleColor, soleColor))
    && (!shoeWidth.length || inSet(p.ShoeWidth, shoeWidth))
    && (!water.length || inSet(p.WaterProtection, water))
    && (!insulation.length || inSet(p.Insulation, insulation))
    && (!techs.length || T.product_technologies.some((t) => t.ProductID === p.ProductID && inSet(t.Technology, techs)))
    && (!collections.length || T.product_collections.some((c) => c.ProductID === p.ProductID && inSet(c.CollectionID, collections)))
    && (onlySale === 0 || (p.IsSale === 1 && (p.Discount || 0) > 0))
    && (barefoot === 0 || p.IsBarefoot === 1) && (best === 0 || p.IsBestPrice === 1) && (isNew === 0 || p.IsNewCollection === 1)
    && (soon === 0 || p.IsComingSoon === 1) && (excl === 0 || p.IsExclusive === 1) && (prem === 0 || p.IsPremium === 1)
    && (eco === 0 || p.IsEco === 1)
    && (min === null || effPrice(p) >= min) && (max === null || effPrice(p) <= max));

  const effDisc = (p: any) => (p.IsSale === 1 && (p.Discount || 0) > 0 ? p.Discount : 0);
  const ordered = [...filtered].sort((a, b) => {
    let c = 0;
    if (sort === 'price_asc') c = cmp(effPrice(a), effPrice(b));
    else if (sort === 'price_desc') c = cmp(effPrice(b), effPrice(a));
    else if (sort === 'discount_desc') c = cmp(effDisc(b), effDisc(a));
    else if (sort === 'name_asc') c = String(a.ProductName).localeCompare(String(b.ProductName), 'ru');
    return c || cmp(b.CreatedDate, a.CreatedDate) || cmp(a.ProductID, b.ProductID);
  });
  const total = ordered.length;
  const slice = ordered.slice((page - 1) * pageSize, page * pageSize);
  if (!slice.length) return { items: [], total: 0, page: 1, pageSize: 20, totalPages: 0 }; // Product.fromList для пустого результата
  return {
    items: slice.map((p) => mapProduct(p, {
      categoryName: categoryName(p.CategoryID), totalStock: stockOf(p.ProductID),
      sizes: sizesJson(p.ProductID, false), colors: colorsJson(p.ProductID),
    })),
    total, page, pageSize, totalPages: Math.ceil(total / pageSize),
  };
}

function productDetail(id: string) {
  const p = T.products.find((x) => x.ProductID === id);
  if (!p || !T.brands.some((b) => b.BrandID === p.BrandID) || !T.categories.some((c) => c.CategoryID === p.CategoryID)) return null;
  const rv = reviewsOf(id);
  return mapProduct(p, {
    categoryName: categoryName(p.CategoryID), totalStock: stockOf(id), sizes: sizesJson(id, true), colors: colorsJson(id),
    technologies: T.product_technologies.filter((t) => t.ProductID === id).map((t) => t.Technology),
    characteristics: T.product_characteristics.filter((c) => c.ProductID === id).map((c) => ({ key: c.CharKey, value: c.CharValue })),
    collections: T.product_collections.filter((c) => c.ProductID === id)
      .map((c) => T.collections.find((x) => x.CollectionID === c.CollectionID)?.CollectionName).filter(Boolean),
    avgRating: rv.length ? Math.round((rv.reduce((a, r) => a + r.Rating, 0) / rv.length) * 10) / 10 : null,
    reviewCount: rv.length,
    bonusAmount: Math.floor((effPrice(p) * setting('bonus.earn_percent.1', 0)) / 100),
  });
}

const byNewest = (a: any, b: any) => cmp(b.CreatedDate, a.CreatedDate) || cmp(a.ProductID, b.ProductID);

function productsByFlag(fl: string, limit: any) {
  const lim = clamp(Number(limit) || 10, 1, 50);
  const ok = (p: any) =>
    (fl === 'best_price' && p.IsBestPrice === 1) || (fl === 'new_collection' && p.IsNewCollection === 1)
    || (fl === 'coming_soon' && p.IsComingSoon === 1) || (fl === 'exclusive' && p.IsExclusive === 1)
    || (fl === 'premium' && p.IsPremium === 1) || (fl === 'eco' && p.IsEco === 1)
    || (fl === 'sale' && p.IsSale === 1 && (p.Discount || 0) > 0);
  return T.products.filter((p) => T.brands.some((b) => b.BrandID === p.BrandID) && ok(p) && (fl === 'coming_soon' || hasStock(p.ProductID)))
    .sort(byNewest).slice(0, lim).map((p) => mapProduct(p, enrich(p)));
}

function productsRelated(id: string, limit: any) {
  const lim = clamp(Number(limit) || 10, 1, 50);
  const base = T.products.find((p) => p.ProductID === id);
  if (!base) return [];
  return T.products.filter((p) => p.CategoryID === base.CategoryID && p.ProductID !== id && hasStock(p.ProductID)
    && T.brands.some((b) => b.BrandID === p.BrandID))
    .sort((a, b) => cmp(Number(b.BrandID === base.BrandID), Number(a.BrandID === base.BrandID)) || byNewest(a, b))
    .slice(0, lim).map((p) => mapProduct(p, enrich(p)));
}

function productsFrequentlyBought(id: string, limit: any) {
  const lim = clamp(Number(limit) || 10, 1, 50);
  const score = new Map<string, { pri: number; score: number }>();
  const upsert = (pid: string, pri: number, sc: number) => {
    const cur = score.get(pid);
    score.set(pid, { pri: Math.min(cur?.pri ?? 9, pri), score: Math.max(cur?.score ?? 0, sc) });
  };
  const orderIds = T.order_items.filter((i) => i.ProductID === id)
    .filter((i) => (T.orders.find((o) => o.ID === i.OrderID)?.Status ?? 0) !== 4).map((i) => i.OrderID);
  const counts = new Map<string, number>();
  orderIds.forEach((oid) => T.order_items.filter((i) => i.OrderID === oid && i.ProductID !== id)
    .forEach((i) => counts.set(i.ProductID, (counts.get(i.ProductID) || 0) + 1)));
  counts.forEach((c, pid) => upsert(pid, 1, c));
  const base = T.products.find((p) => p.ProductID === id);
  if (base) T.products.filter((p) => p.CategoryID === base.CategoryID && p.ProductID !== id).forEach((p) => upsert(p.ProductID, 2, 0));
  return [...score.entries()]
    .map(([pid, k]) => ({ p: T.products.find((x) => x.ProductID === pid), k }))
    .filter((x) => x.p && T.brands.some((b) => b.BrandID === x.p.BrandID) && hasStock(x.p.ProductID))
    .sort((a, b) => a.k.pri - b.k.pri || b.k.score - a.k.score || byNewest(a.p, b.p))
    .slice(0, lim).map(({ p }) => {
      const rv = reviewsOf(p.ProductID);
      return mapProduct(p, { ...enrich(p), avgRating: rv.length ? Math.round((rv.reduce((a, r) => a + r.Rating, 0) / rv.length) * 10) / 10 : null, reviewCount: rv.length });
    });
}

function productSections(id: string) {
  const rows: any[] = T.product_sections.filter((s) => s.ProductID === id)
    .map((s) => ({ sectionKey: s.SectionKey, title: s.Title, body: s.Body, sort: s.SortOrder }));
  const techs = T.product_technologies.filter((t) => t.ProductID === id).map((t) => t.Technology).sort((a, b) => String(a).localeCompare(String(b), 'ru'));
  if (techs.length && !rows.some((r) => r.sectionKey === 'technology')) rows.push({ sectionKey: 'technology', title: 'Технологии', body: techs.join(', '), sort: 40 });
  const withComment = reviewsOf(id).filter((r) => String(r.comment ?? '').trim() !== '');
  if (withComment.length && !rows.some((r) => r.sectionKey === 'reviews')) {
    const best = [...withComment].sort((a, b) => b.Rating - a.Rating || cmp(b.CreateDate, a.CreateDate))[0];
    rows.push({ sectionKey: 'reviews', title: 'Отзывы', body: best.comment, sort: 50 });
  }
  return sortBy(rows, (r: any) => r.sort, (r: any) => r.sectionKey).map(({ sectionKey, title, body }) => ({ sectionKey, title, body }));
}

function productSpecs(id: string) {
  const p = T.products.find((x) => x.ProductID === id);
  const out: any[] = [];
  const add = (g: string, label: string, v: any, so: number) => { if (String(v ?? '').trim() !== '') out.push({ groupTitle: g, label, value: v, sortOrder: so }); };
  if (p) {
    add('Конструктивные особенности', 'Материал верха', p.UpperMaterial, 10);
    add('Конструктивные особенности', 'Застежка', p.Fastener, 11);
    add('Функциональные особенности', 'Защита от влаги', p.WaterProtection, 20);
    add('Функциональные особенности', 'Утеплитель', p.Insulation, 21);
  }
  T.product_characteristics.filter((c) => c.ProductID === id).forEach((c) => out.push({ groupTitle: c.GroupTitle ?? 'Характеристики', label: c.CharKey, value: c.CharValue, sortOrder: 100 + (c.SortOrder || 0) }));
  return sortBy(out, (x: any) => x.sortOrder, (x: any) => x.label);
}

// ======================= Основной маршрутизатор =======================
export async function mockRequest(
  method: string,
  rawUrl: string,
  opts: { params?: Record<string, any>; data?: any; headers?: any } = {},
): Promise<MockResult> {
  const m = method.toUpperCase();
  const url = rawUrl.replace(/^https?:\/\/[^/]+/, '').replace(/^\/api(?=\/|\?|$)/, '');
  const [pathRaw, qs = ''] = url.split('?');
  const path = pathRaw.replace(/\/+$/, '') || '/';
  const q: Record<string, any> = { ...parseQuery(qs), ...(opts.params || {}) };
  const body: any = typeof opts.data === 'string' ? safeJson(opts.data) : opts.data || {};
  const key = `${m} ${path}`;
  const ok = (b: any, status = 200): MockResult => ({ status, body: { success: true, ...b } });

  await sleep(path === '/products' ? 800 : 400); // видно состояние загрузки
  if (failNext.has(key)) { failNext.delete(key); throw new MockHttpError(500, 'Внутренняя ошибка сервера'); }

  let r: RegExpMatchArray | null;

  // ---------------- /users ----------------
  if (key === 'POST /users/register') {
    const errors: string[] = [];
    if (!body.fullName || String(body.fullName).trim().length < 2) errors.push('Họ tên phải từ 2 ký tự');
    if (!body.email || !/^\S+@\S+\.\S+$/.test(body.email)) errors.push('Email không hợp lệ');
    if (!body.password || String(body.password).length < 6) errors.push('Mật khẩu phải từ 6 ký tự');
    if (body.sex != null && ![0, 1].includes(Number(body.sex))) errors.push('Giới tính phải là 0 hoặc 1');
    if (errors.length) throw new MockHttpError(400, '', { errors }); // как на сервере: только errors, без message
    const email = String(body.email).trim().toLowerCase();
    const phone = String(body.phone ?? '').trim() || null;
    const userName = String(body.userName ?? '').trim() || null;
    if (T.users.some((u) => u.Email === email)) sp('EMAIL_EXISTS');
    if (phone && T.users.some((u) => u.Phone === phone)) sp('PHONE_EXISTS');
    if (userName && T.users.some((u) => u.UserName === userName)) sp('USERNAME_EXISTS');
    const u = { UserID: uuid(), FullName: String(body.fullName).trim(), UserName: userName, Password: 'mock', Email: email, Phone: phone,
      BonusPoints: 0, Address: String(body.address ?? '').trim() || null, Sex: body.sex ?? null, UpdateDate: null,
      CreatedDate: nowIso(), MembershipRank: 1 };
    T.users.push(u); session.userId = u.UserID;
    return { status: 201, body: { success: true, token: `mock-token:${u.UserID}`, data: mapUser(u) } };
  }
  if (key === 'POST /users/login') {
    const u = T.users.find((x) => x.Email === String(body.email ?? '').trim().toLowerCase());
    if (!u || !body.password) throw new MockHttpError(401, 'Неверный email или пароль'); // пароль в mock не проверяется
    session.userId = u.UserID;
    return { status: 200, body: { success: true, token: `mock-token:${u.UserID}`, data: mapUser(u) } };
  }
  if (key === 'GET /users/me') return ok({ data: mapUser(authUser(opts.headers)) });
  if (key === 'PUT /users/me') {
    const u = authUser(opts.headers);
    const phone = String(body.phone ?? '').trim() || null, userName = String(body.userName ?? '').trim() || null;
    if (body.sex != null && ![0, 1].includes(Number(body.sex))) sp('INVALID_SEX');
    if (phone && T.users.some((x) => x.Phone === phone && x.UserID !== u.UserID)) sp('PHONE_EXISTS');
    if (userName && T.users.some((x) => x.UserName === userName && x.UserID !== u.UserID)) sp('USERNAME_EXISTS');
    u.FullName = String(body.fullName ?? '').trim() || u.FullName; u.UserName = userName ?? u.UserName; u.Phone = phone ?? u.Phone;
    u.Address = String(body.address ?? '').trim() || u.Address; u.Sex = body.sex ?? u.Sex; u.UpdateDate = nowIso();
    return ok({ data: mapUser(u) });
  }
  if (key === 'PUT /users/change-password') {
    authUser(opts.headers);
    if (!body.newPassword || String(body.newPassword).length < 6) throw new MockHttpError(400, 'Пароль должен состоять минимум из 6 символов');
    return { status: 200, body: { success: true, message: 'Пароль успешно изменен' } };
  }

  // ---------------- /products ----------------
  if (key === 'GET /products') return ok(productsList(q));
  if ((r = path.match(/^\/products\/flag\/(.+)$/)) && m === 'GET') return ok({ data: productsByFlag(r[1], q.limit) });
  if ((r = path.match(/^\/products\/([^/]+)(?:\/(related|frequently-bought|sections|specs|view))?$/))) {
    const [, id, sub] = r;
    if (m === 'POST' && sub === 'view') {
      const u = authUser(opts.headers);
      if (!T.products.some((p) => p.ProductID === id)) sp('PRODUCT_NOT_FOUND');
      const v = T.product_views.find((x) => x.UserID === u.UserID && x.ProductID === id);
      if (v) v.ViewedAt = nowIso(); else T.product_views.push({ UserID: u.UserID, ProductID: id, ViewedAt: nowIso() });
      return ok({});
    }
    if (m === 'GET') {
      if (!sub) {
        const p = productDetail(id);
        if (!p) throw new MockHttpError(404, 'Товар не найден');
        return ok({ data: p });
      }
      if (sub === 'related') return ok({ data: productsRelated(id, q.limit) });
      if (sub === 'frequently-bought') return ok({ data: productsFrequentlyBought(id, q.limit) });
      if (sub === 'sections') return ok({ data: productSections(id) });
      if (sub === 'specs') return ok({ data: productSpecs(id) });
    }
  }

  // ---------------- /cart ----------------
  if (path === '/cart' || path.startsWith('/cart/')) {
    const u = authUser(opts.headers);
    if (key === 'GET /cart') return cartBody(u.UserID);
    if (key === 'GET /cart/count') return ok({ data: cartRows(u.UserID).reduce((a, c) => a + c.Quantity, 0) });
    if (key === 'POST /cart') {
      if (!body.productId || !body.sizeId) throw new MockHttpError(400, 'Отсутствует productId или sizeId');
      return cartAdd(u.UserID, body);
    }
    if ((r = path.match(/^\/cart\/([^/]+)$/)) && m === 'PUT') return cartUpdate(u.UserID, r[1], body.quantity);
    if (r && m === 'DELETE') {
      const ci = T.cart_items.find((c) => c.ID === r![1] && c.UserID === u.UserID && c.IsDelete === 0);
      if (!ci) sp('CART_ITEM_NOT_FOUND');
      ci.IsDelete = 1; ci.UpdatedDate = nowIso();
      return cartBody(u.UserID);
    }
    if (key === 'DELETE /cart') {
      T.cart_items.filter((c) => c.UserID === u.UserID && c.IsDelete === 0).forEach((c) => { c.IsDelete = 1; c.UpdatedDate = nowIso(); });
      return { status: 200, body: { success: true, message: 'Корзина очищена' } };
    }
  }

  // ---------------- /orders ----------------
  if (path === '/orders' || path.startsWith('/orders/')) {
    const u = authUser(opts.headers);
    if (key === 'POST /orders') return orderCreate(u.UserID, body);
    if (key === 'GET /orders') {
      const status = q.status ? Number(q.status) : null;
      const pageSize = clamp(q.pageSize ? Number(q.pageSize) : 10, 1, 50);
      const page = Math.max(q.page ? Number(q.page) : 1, 1);
      const list = sortBy(T.orders.filter((o) => o.UserID === u.UserID && (status === null || o.Status === status)),
        sortDesc((o: any) => o.CreateDate), (o: any) => o.ID);
      if (!list.length) return ok({ items: [], total: 0 });
      const items = list.slice((page - 1) * pageSize, page * pageSize).map((o) => {
        const its = sortBy(T.order_items.filter((i) => i.OrderID === o.ID), (i: any) => i.ID);
        return {
          id: o.ID, orderNumber: o.OrderNumber, userId: undefined, pickupId: undefined, shippingAddress: undefined, shippingPhone: undefined,
          deliveryType: o.DeliveryType, shippingFee: num(o.ShippingFee), subtotal: num(o.Subtotal), paymentType: o.PaymentType,
          totalAmount: num(o.TotalAmount), discountAmount: num(o.DiscountAmount), status: o.Status, createDate: o.CreateDate,
          itemCount: its.reduce((a, i) => a + i.Quantity, 0),
          firstImageUrl: its.length ? T.products.find((p) => p.ProductID === its[0].ProductID)?.ImageUrl ?? null : null,
          totalCount: list.length,
        };
      });
      return ok({ items, total: list.length });
    }
    if ((r = path.match(/^\/orders\/([^/]+)(?:\/(confirmation|cancel|status))?$/))) {
      const [, id, sub] = r;
      if (m === 'GET' && !sub) return ok({ data: orderDetail(id, u.UserID) });
      if (m === 'GET' && sub === 'confirmation') return ok({ data: orderConfirmation(id, u.UserID) });
      if (m === 'PUT' && sub === 'cancel') {
        const o = T.orders.find((x) => x.ID === id && x.UserID === u.UserID);
        if (!o) sp('ORDER_NOT_FOUND');
        if (o.Status !== 1) sp('CANNOT_CANCEL');
        orderUpdateStatus(id, 4);
        return { status: 200, body: { success: true, message: 'Заказ успешно отменен' } };
      }
      if (m === 'PUT' && sub === 'status') return ok({ data: orderUpdateStatus(id, body.status) });
    }
  }

  // ---------------- /reviews ----------------
  if ((r = path.match(/^\/reviews\/product\/([^/]+)$/))) {
    if (m === 'GET') {
      const pageSize = clamp(Number(q.pageSize) || 10, 1, 50), page = Math.max(Number(q.page) || 1, 1);
      const all = sortBy(reviewsOf(r[1]), sortDesc((x: any) => x.CreateDate), (x: any) => x.ReviewID);
      const dist = Object.entries(all.reduce((a: Record<number, number>, x) => { a[x.Rating] = (a[x.Rating] || 0) + 1; return a; }, {}))
        .map(([rating, total]) => ({ rating: Number(rating), total })).sort((a, b) => b.rating - a.rating);
      return ok({
        items: all.slice((page - 1) * pageSize, page * pageSize).map((x) => ({
          id: x.ReviewID, productId: x.ProductID, userId: x.UserID, fullName: T.users.find((u) => u.UserID === x.UserID)?.FullName,
          rating: x.Rating, comment: x.comment, createDate: x.CreateDate, totalCount: all.length })),
        ratingDistribution: dist, total: all.length,
      });
    }
    if (m === 'POST') {
      const u = authUser(opts.headers);
      if (body.rating == null || !(body.rating >= 1 && body.rating <= 5)) sp('INVALID_RATING');
      if (!T.products.some((p) => p.ProductID === r![1])) sp('PRODUCT_NOT_FOUND');
      const comment = String(body.comment ?? '').trim() || null;
      let rev = T.product_reviews.find((x) => x.ProductID === r![1] && x.UserID === u.UserID);
      if (!rev) { rev = { ReviewID: uuid(), ProductID: r[1], UserID: u.UserID, Rating: body.rating, comment, CreateDate: nowIso() }; T.product_reviews.push(rev); }
      else { rev.Rating = body.rating; rev.comment = comment; rev.CreateDate = nowIso(); }
      return ok({ data: { id: rev.ReviewID, productId: rev.ProductID, userId: rev.UserID, rating: rev.Rating, comment: rev.comment, createDate: rev.CreateDate } });
    }
  }
  if ((r = path.match(/^\/reviews\/([^/]+)$/)) && m === 'DELETE') {
    const u = authUser(opts.headers);
    const i = T.product_reviews.findIndex((x) => x.ReviewID === r![1] && x.UserID === u.UserID);
    if (i < 0) sp('REVIEW_NOT_FOUND');
    T.product_reviews.splice(i, 1);
    return { status: 200, body: { success: true, message: 'Отзыв успешно удален' } };
  }

  // ---------------- /catalog, /banners, /pickup-points, /system-keys ----------------
  if (key === 'GET /catalog/categories') {
    const parentId = q.parentId || null; // как в catalogController: parentId !== undefined всегда true
    return ok({ data: sortBy(T.categories.filter((c) => c.IsActive === 1 && (c.ParentID ?? null) === parentId), (c: any) => norm(c.Name)).map(mapCategory) });
  }
  if (key === 'GET /catalog/brands') return ok({ data: sortBy(T.brands, (b: any) => norm(b.Name)).map((b) => ({ id: b.BrandID, name: b.Name, logoUrl: b.logo_url })) });
  if (key === 'GET /catalog/colors') return ok({ data: sortBy(T.colors, (c: any) => norm(c.ColorName)).map((c) => ({ id: c.ColorID, colorName: c.ColorName, colorType: c.ColorType })) });
  if (key === 'GET /catalog/collections') return ok({ data: sortBy(T.collections, (c: any) => norm(c.CollectionName)).map((c) => ({ id: c.CollectionID, collectionName: c.CollectionName })) });
  if (key === 'GET /catalog/sections') {
    const rows = sortBy(T.catalog_sections.filter((s) => s.IsActive === 1), (s: any) => s.SortOrder, (s: any) => s.ItemID);
    if (q.grouped === 'true') {
      const g: Record<string, any[]> = { service: [], gender: [], category: [], sport: [] };
      rows.forEach((s) => { if (g[s.SectionType]) g[s.SectionType].push(mapSection(s)); });
      return ok({ data: g });
    }
    return ok({ data: rows.map(mapSection) });
  }
  if (key === 'GET /banners') {
    const type = q.type ? Number(q.type) : null;
    return ok({ data: sortBy(T.banners.filter((b) => b.IsActive === 1 && (type === null || b.Type === type)), (b: any) => b.DisplayOrder, (b: any) => b.BannerID).map(mapBanner) });
  }
  if (key === 'GET /banners/single') {
    const b = sortBy(T.banners.filter((x) => x.IsActive === 1 && x.Type === 3), (x: any) => x.DisplayOrder, (x: any) => x.BannerID)[0];
    return ok({ data: b ? mapBanner(b) : null });
  }
  if (key === 'GET /banners/daily-deals') {
    const lim = clamp(Number(q.limit) || 20, 1, 100);
    const now = Date.now();
    const deals = sortBy(T.daily_deals.filter((d) => d.IsActive === 1 && now >= Date.parse(d.StartAt) && now <= Date.parse(d.EndAt)),
      (d: any) => d.SortOrder, (d: any) => d.EndAt);
    const data = deals.flatMap((d) => {
      const p = T.products.find((x) => x.ProductID === d.ProductID);
      return p ? [mapProduct(p, { brandName: undefined, ...enrich(p) })] : []; // JOIN products
    }).slice(0, lim);
    return ok({ data });
  }
  if (key === 'GET /pickup-points') {
    const t = q.pointType || null;
    return ok({ data: sortBy(T.pickup_points.filter((p) => (p.IsActive ?? 1) === 1 && (t === null || p.PointType === t)),
      sortDesc((p: any) => p.IsInstant), (p: any) => norm(p.Name)).map(mapPickup) });
  }
  if ((r = path.match(/^\/pickup-points\/([^/]+)$/)) && m === 'GET') {
    const p = T.pickup_points.find((x) => x.PickupID === r![1]);
    if (!p) throw new MockHttpError(404, 'Пункт выдачи не найден');
    return ok({ data: mapPickup(p) });
  }
  if (key === 'GET /system-keys/groups') {
    return ok({ data: sortBy(T.system_key.filter((k) => k.IsDelete === 0), (k: any) => k.ParentID, (k: any) => k.SortOrder, (k: any) => k.ID).map(mapSysKey) });
  }
  if (key === 'GET /system-keys') {
    const pid = Number(q.parentId);
    if (!pid) throw new MockHttpError(400, 'Thiếu parentId');
    return ok({ data: sortBy(T.system_key.filter((k) => k.ParentID === pid && k.IsDelete === 0), (k: any) => k.SortOrder, (k: any) => k.ID).map(mapSysKey) });
  }

  // ---------------- /chat, /profile ----------------
  if (key === 'GET /profile/menu') {
    authUser(opts.headers);
    return ok({ data: sortBy(T.profile_menu_items.filter((x) => x.IsActive === 1), (x: any) => x.SortOrder, (x: any) => x.MenuID)
      .map((x) => ({ id: x.MenuID, title: x.Title, icon: x.Icon, badgeText: x.BadgeText, isNew: !!x.IsNew, sortOrder: x.SortOrder, isActive: false })) });
  }
  if (path === '/chat' || path.startsWith('/chat/')) {
    const u = authUser(opts.headers);
    if (key === 'GET /chat/unread-count') return ok({ data: T.chat_messages.filter((c) => c.UserID === u.UserID && c.IsRead === 0 && c.Sender !== 'user').length });
    if (key === 'GET /chat') {
      const lim = clamp(Number(q.limit) || 50, 1, 200);
      return ok({ data: sortBy(T.chat_messages.filter((c) => c.UserID === u.UserID), sortDesc((c: any) => c.CreateDate), (c: any) => c.MessageID)
        .slice(0, lim).map((c) => ({ id: c.MessageID, userId: c.UserID, sender: c.Sender, body: c.Body, isRead: !!c.IsRead, createDate: c.CreateDate })) });
    }
    if (key === 'POST /chat') {
      if (!body.body || !String(body.body).trim()) throw new MockHttpError(400, 'Сообщение не может быть пустым');
      const msg = { MessageID: uuid(), UserID: u.UserID, Sender: 'user', Body: String(body.body).trim(), IsRead: 0, CreateDate: nowIso() };
      T.chat_messages.push(msg);
      return ok({ data: { id: msg.MessageID, userId: msg.UserID, sender: msg.Sender, body: msg.Body, isRead: false, createDate: msg.CreateDate } });
    }
  }

  throw new MockHttpError(404, `Mock: маршрут не найден — ${key}`);
}