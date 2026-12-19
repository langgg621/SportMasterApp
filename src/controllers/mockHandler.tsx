import rawMockData from '../mock/mockdata.json';

export const USE_MOCK_API = true; // Đổi thành false khi gọi backend thật
export const MOCK_DELAY_MS = 200;

type AnyObj = Record<string, any>;
type HttpMethod = 'GET' | 'POST' | 'PUT' | 'DELETE';

const cloneData = (): AnyObj => JSON.parse(JSON.stringify(rawMockData ?? {}));
let db: AnyObj = cloneData();

const delay = (ms = MOCK_DELAY_MS) => new Promise((resolve) => setTimeout(resolve, ms));

const toArray = (val: any): any[] => {
  if (Array.isArray(val)) return val;
  if (Array.isArray(val?.list)) return val.list;
  if (Array.isArray(val?.items)) return val.items;
  return [];
};

const parseEndpoint = (endpoint: string) => {
  const [rawPath, queryString = ''] = endpoint.split('?');
  const path = rawPath.replace(/^\/api/, '').replace(/\/+$/, '') || '/';
  const params = new URLSearchParams(queryString);
  return { path, params };
};

const ok = (data: any, extra: AnyObj = {}) => ({
  success: true,
  data,
  ...extra,
});

const getCartItems = (): any[] => {
  db.cart = db.cart || { items: [], count: 0 };
  if (Array.isArray(db.cart)) return db.cart;
  return toArray(db.cart.items);
};

const setCartItems = (items: any[]) => {
  const count = items.reduce((sum, i) => sum + Number(i.quantity ?? i.Quantity ?? 1), 0);
  if (Array.isArray(db.cart)) {
    db.cart = items;
  } else {
    db.cart = { ...(db.cart || {}), items, count };
  }
  return items;
};

const getProductId = (p: AnyObj) => String(p?.id ?? p?.productId ?? p?.ProductID ?? '');

export const resetMockDb = () => {
  db = cloneData();
};

export const handleMockRequest = async (
  method: HttpMethod,
  endpoint: string,
  body?: any
): Promise<any> => {
  await delay();
  const { path, params } = parseEndpoint(endpoint);

  // ==================== Auth & Users ====================
  if (method === 'POST' && path === '/users/login') {
    const profile = db.user?.profile ?? {
      id: 'u1111111-1111-1111-1111-111111111111',
      email: body?.email ?? 'demo@sportmaster.local',
      fullName: 'Demo User',
    };
    return {
      success: true,
      token: 'mock-jwt-token',
      data: profile,
    };
  }

  if (method === 'POST' && path === '/users/register') {
    const newUser = {
      id: `u_${Date.now()}`,
      fullName: body?.fullName ?? 'New User',
      email: body?.email ?? '',
      phone: body?.phone ?? '',
    };
    db.user = { ...(db.user || {}), profile: newUser };
    return {
      success: true,
      token: 'mock-jwt-token',
      data: newUser,
    };
  }
  if (method === 'GET' && /^\/chat\/[^/]+\/unread$/.test(path)) {
  return ok({ count: Number(db.chat?.unreadCount ?? 0) });
}

  if (method === 'GET' && (path === '/users/me' || /^\/users\/[^/]+$/.test(path))) {
    return ok(db.user?.profile ?? null);
  }

  if (method === 'PUT' && /^\/users\/[^/]+$/.test(path)) {
    db.user = db.user || {};
    db.user.profile = { ...(db.user.profile || {}), ...(body || {}) };
    return ok(db.user.profile);
  }

  if (method === 'GET' && path === '/profile/menu') {
    return ok(toArray(db.user?.menu));
  }

  // ==================== Catalog ====================
  if (method === 'GET' && path === '/catalog/categories') {
    const parentId = params.get('parentId');
    if (parentId && db.catalog?.categories?.byParent?.[parentId]) {
      return ok(toArray(db.catalog.categories.byParent[parentId]));
    }
    return ok(toArray(db.catalog?.categories?.all ?? db.catalog?.categories));
  }

  if (method === 'GET' && path === '/catalog/brands') {
    return ok(toArray(db.catalog?.brands));
  }

  if (method === 'GET' && path === '/catalog/colors') {
    return ok(toArray(db.catalog?.colors));
  }

  if (method === 'GET' && path === '/catalog/collections') {
    return ok(toArray(db.catalog?.collections));
  }

  if (method === 'GET' && path === '/catalog/sections') {
    return ok(toArray(db.catalog?.sections?.list ?? db.catalog?.sections));
  }

  if (method === 'GET' && path === '/catalog/daily-deals') {
    const limit = Number(params.get('limit') || 20);
    const deals = toArray(db.catalog?.dailyDeals ?? db.banners?.dailyDeals ?? db.products);
    return ok(deals.slice(0, limit));
  }

  // ==================== System Keys ====================
  if (method === 'GET' && path === '/system-keys/groups') {
    return ok(toArray(db.systemKeys?.groups));
  }

  if (method === 'GET' && path === '/system-keys') {
    const parentId = params.get('parentId') ?? '';
    const byParent = db.systemKeys?.byParent ?? {};
    if (parentId && byParent[parentId]) {
      return ok(toArray(byParent[parentId]));
    }
    const allGroups = toArray(db.systemKeys?.groups);
    return ok(allGroups);
  }

  // ==================== Banners & Home ====================
  if (method === 'GET' && path === '/banners') {
    const type = params.get('type');
    const banners = db.banners ?? {};
    if (type === '1') return ok(toArray(banners.main ?? banners.all));
    if (type === '2') return ok(toArray(banners.discount ?? banners.all));
    if (type === '3') return ok(toArray(banners.single ? [banners.single] : banners.all));
    return ok(toArray(banners.all));
  }

  if (method === 'GET' && path === '/banners/single') {
    return ok(db.banners?.single ?? null);
  }

  if (method === 'GET' && path === '/banners/daily-deals') {
    const limit = Number(params.get('limit') || 10);
    const deals = toArray(db.banners?.dailyDeals ?? db.products);
    return ok(deals.slice(0, limit));
  }

  // ==================== Products ====================
  if (method === 'GET' && path === '/products') {
    let list = toArray(db.products);
    const keyword = params.get('keyword')?.trim().toLowerCase();
    const categoryId = params.get('categoryId');
    const page = Math.max(1, Number(params.get('page') || 1));
    const pageSize = Math.max(1, Number(params.get('pageSize') || list.length || 20));

    if (keyword && keyword !== 'string') {
      list = list.filter((p) => JSON.stringify(p).toLowerCase().includes(keyword));
    }
    if (categoryId && !categoryId.startsWith('c1111111')) {
      list = list.filter((p) => String(p.categoryId ?? p.CategoryID ?? '') === categoryId);
    }

    const total = list.length;
    const start = (page - 1) * pageSize;
    const items = list.slice(start, start + pageSize);
    return ok(items, { items, total, page, pageSize });
  }

  const flagMatch = path.match(/^\/products\/flag\/([^/]+)$/);
  if (method === 'GET' && flagMatch) {
    const limit = Number(params.get('limit') || 10);
    const list = toArray(db.products);
    return ok(list.slice(0, limit));
  }

  const productSubMatch = path.match(/^\/products\/([^/]+)\/(related|frequently-bought|sections|specs)$/);
  if (method === 'GET' && productSubMatch) {
    const sub = productSubMatch[2];
    const id = productSubMatch[1];
    const list = toArray(db.products);
    const product = list.find((p) => getProductId(p) === id);
    if (sub === 'specs') {
      return ok(toArray(product?.specs ?? db.productSpecs?.[id] ?? []));
    }
    if (sub === 'sections') {
      return ok(toArray(product?.sections ?? db.catalog?.sections?.list ?? []));
    }
    return ok(list.filter((p) => getProductId(p) !== id).slice(0, 10));
  }

  const productDetailMatch = path.match(/^\/products\/([^/]+)$/);
  if (method === 'GET' && productDetailMatch) {
    const id = productDetailMatch[1];
    const list = toArray(db.products);
    const found = list.find((p) => getProductId(p) === id) ?? null;
    if (!found) throw new Error('Товар не найден');
    return ok(found);
  }

  if (method === 'POST' && /^\/products\/[^/]+\/view$/.test(path)) {
    return ok({ viewed: true });
  }

  // ==================== Reviews ====================
  const reviewByProductMatch = path.match(/^\/reviews\/product\/([^/]+)$/);
  if (method === 'GET' && reviewByProductMatch) {
    const productId = reviewByProductMatch[1];
    const page = Math.max(1, Number(params.get('page') || 1));
    const pageSize = Math.max(1, Number(params.get('pageSize') || 10));
    const all = toArray(db.reviews?.byProduct?.[productId]);
    const items = all.slice((page - 1) * pageSize, page * pageSize);
    return ok(items, { items, total: all.length, page, pageSize });
  }

  if (method === 'POST' && path === '/reviews') {
    const productId = String(body?.productId || 'p01');
    db.reviews = db.reviews || { byProduct: {} };
    const list = toArray(db.reviews.byProduct[productId]);
    const created = { id: `rev_${Date.now()}`, ...body };
    list.unshift(created);
    db.reviews.byProduct[productId] = list;
    return ok(created);
  }

  // ==================== Pickup Points ====================
  if (method === 'GET' && path === '/pickup-points') {
    const pointType = params.get('pointType');
    let list = toArray(db.pickupPoints?.all ?? db.pickupPoints);
    if (pointType) {
      list = list.filter((pt) => String(pt.pointType ?? pt.PointType ?? '') === pointType);
    }
    return ok(list);
  }

  const pickupMatch = path.match(/^\/pickup-points\/([^/]+)$/);
  if (method === 'GET' && pickupMatch) {
    const id = pickupMatch[1];
    const list = toArray(db.pickupPoints?.all ?? db.pickupPoints);
    return ok(list.find((pt) => String(pt.id ?? pt.pickupId ?? pt.PickupID) === id) ?? null);
  }

  // ==================== Cart ====================
  if (method === 'GET' && path === '/cart') {
    return ok(getCartItems());
  }

  if (method === 'GET' && path === '/cart/count') {
    const count = getCartItems().reduce((sum, i) => sum + Number(i.quantity ?? i.Quantity ?? 1), 0);
    return ok(count);
  }

  if (method === 'POST' && (path === '/cart' || path === '/cart/add')) {
    const items = getCartItems();
    const qty = Number(body?.quantity ?? 1);
    const idx = items.findIndex(
      (i) =>
        String(i.productId ?? i.ProductID) === String(body?.productId) &&
        String(i.sizeId ?? i.SizeID ?? '') === String(body?.sizeId ?? '') &&
        String(i.colorId ?? i.ColorID ?? '') === String(body?.colorId ?? '')
    );

    if (idx >= 0) {
      items[idx] = {
        ...items[idx],
        quantity: Number(items[idx].quantity ?? items[idx].Quantity ?? 1) + qty,
      };
    } else {
      items.push({
        id: `ci_${Date.now()}`,
        productId: body?.productId,
        sizeId: body?.sizeId ?? null,
        colorId: body?.colorId ?? null,
        quantity: qty,
        ...body,
      });
    }

    return ok(setCartItems(items));
  }

  const cartItemMatch = path.match(/^\/cart\/([^/]+)$/);
  if (method === 'PUT' && cartItemMatch) {
    const cartItemId = cartItemMatch[1];
    const nextQty = Number(body?.quantity ?? 1);
    const items = getCartItems()
      .map((i) =>
        String(i.id ?? i.cartItemId ?? i.CartItemID) === cartItemId
          ? { ...i, quantity: nextQty }
          : i
      )
      .filter((i) => Number(i.quantity ?? 1) > 0);
    return ok(setCartItems(items));
  }

  if (method === 'DELETE' && cartItemMatch) {
    const target = cartItemMatch[1];
    if (target === 'count') return ok(0);
    // Hỗ trợ cả DELETE /cart/:cartItemId lẫn DELETE /cart/:userId cũ
    const items = getCartItems();
    const filtered = items.filter((i) => String(i.id ?? i.cartItemId ?? i.CartItemID) !== target);
    if (filtered.length === items.length) {
      setCartItems([]);
      return ok([]);
    }
    return ok(setCartItems(filtered));
  }

  if (method === 'DELETE' && path === '/cart') {
    setCartItems([]);
    return ok([], { success: true });
  }

  // ==================== Orders ====================
  if (method === 'GET' && (path === '/orders' || /^\/orders\/user\/[^/]+$/.test(path))) {
    const statusFilter = params.get('status');
    const page = Math.max(1, Number(params.get('page') || 1));
    const pageSize = Math.max(1, Number(params.get('pageSize') || 10));
    db.orders = db.orders || { byUser: [], details: {}, confirmations: {} };

    let list = toArray(db.orders.byUser);
    if (statusFilter) {
      list = list.filter((o) => String(o.status ?? o.Status ?? '') === statusFilter);
    }
    const total = list.length;
    const items = list.slice((page - 1) * pageSize, page * pageSize);
    return ok(items, { items, total, page, pageSize });
  }

  const orderConfirmMatch = path.match(/^\/orders\/([^/]+)\/confirmation$/);
  if (method === 'GET' && orderConfirmMatch) {
    const orderId = orderConfirmMatch[1];
    return ok(db.orders?.confirmations?.[orderId] ?? db.orders?.details?.[orderId] ?? null);
  }

  const orderStatusMatch = path.match(/^\/orders\/([^/]+)\/status$/);
  if (method === 'PUT' && orderStatusMatch) {
    const orderId = orderStatusMatch[1];
    db.orders = db.orders || { byUser: [], details: {}, confirmations: {} };
    const updated = {
      ...(db.orders.details?.[orderId] || { orderId }),
      status: body?.status,
    };
    db.orders.details[orderId] = updated;
    db.orders.byUser = toArray(db.orders.byUser).map((o) =>
      String(o.orderId ?? o.id) === orderId ? { ...o, status: body?.status } : o
    );
    return ok(updated);
  }

  const orderCancelMatch = path.match(/^\/orders\/([^/]+)\/cancel$/);
  if (method === 'PUT' && orderCancelMatch) {
    const orderId = orderCancelMatch[1];
    db.orders = db.orders || { byUser: [], details: {}, confirmations: {} };
    if (db.orders.details?.[orderId]) {
      db.orders.details[orderId].status = 'CANCELLED';
    }
    db.orders.byUser = toArray(db.orders.byUser).map((o) =>
      String(o.orderId ?? o.id) === orderId ? { ...o, status: 'CANCELLED' } : o
    );
    return ok({ cancelled: true });
  }

  const orderDetailMatch = path.match(/^\/orders\/([^/]+)$/);
  if (method === 'GET' && orderDetailMatch) {
    const orderId = orderDetailMatch[1];
    const found =
      db.orders?.details?.[orderId] ??
      toArray(db.orders?.byUser).find((o) => String(o.orderId ?? o.id) === orderId) ??
      null;
    return ok(found);
  }

  if (method === 'POST' && path === '/orders') {
    const items = getCartItems();
    if (!items.length) {
      throw new Error('Корзина пуста');
    }
    const orderId = `ord_${Date.now()}`;
    const newOrder = {
      id: orderId,
      orderId,
      orderNumber: `SM${Date.now()}`,
      status: 'CREATED',
      createdAt: new Date().toISOString(),
      items,
      ...body,
    };
    db.orders = db.orders || { byUser: [], details: {}, confirmations: {} };
    db.orders.byUser = [newOrder, ...toArray(db.orders.byUser)];
    db.orders.details[orderId] = newOrder;
    db.orders.confirmations[orderId] = newOrder;
    setCartItems([]);
    return ok(newOrder);
  }

  throw new Error(`Mock route not found: ${method} ${endpoint}`);
};