import AsyncStorage from '@react-native-async-storage/async-storage';
import { USE_MOCK } from '../config';
import { mockRequest, MockHttpError } from '../mock/mockServer';

// 10.0.2.2 — адрес компьютера из эмулятора Android (нужен только при USE_MOCK = false)
const BASE_URL = 'http://10.0.2.2:3000/api';
const TOKEN_KEY = '@SportMaster:token';

type Method = 'get' | 'post' | 'put' | 'delete';

const getHeaders = async (isFormData = false) => {
  const token = await AsyncStorage.getItem(TOKEN_KEY);
  const headers: any = {
    ...(token ? { Authorization: `Bearer ${token}` } : {}),
  };
  if (!isFormData) {
    headers['Content-Type'] = 'application/json';
  }
  return headers;
};

// Ответ настоящего сервера: ошибка → Error(message), как и раньше
const handleResponse = async (res: Response) => {
  const json = await res.json();
  if (!res.ok) {
    throw new Error(json.message || json.errors?.[0] || 'Произошла ошибка на сервере');
  }
  return json;
};

// Режим заглушек: вместо fetch вызывается поддельный сервер (src/mock/mockServer.ts).
// Ошибки имеют тот же вид, что и у настоящего сервера (Error с текстом сообщения).
const callMock = async (method: Method, endpoint: string, data?: any) => {
  try {
    const headers = await getHeaders(); // токен нужен, чтобы mock знал пользователя
    const res = await mockRequest(method, endpoint, { data, headers });
    return res.body;
  } catch (e: any) {
    if (e instanceof MockHttpError) {
      throw new Error(e.body?.message || e.body?.errors?.[0] || 'Произошла ошибка на сервере');
    }
    throw e;
  }
};

export const apiClient: any = {
  get: async (endpoint: string) => {
    if (USE_MOCK) return callMock('get', endpoint);
    const headers = await getHeaders();
    const res = await fetch(`${BASE_URL}${endpoint}`, { method: 'GET', headers });
    return handleResponse(res);
  },

  post: async (endpoint: string, body?: any) => {
    if (USE_MOCK) return callMock('post', endpoint, body);
    const isFormData = typeof FormData !== 'undefined' && body instanceof FormData;
    const headers = await getHeaders(isFormData);
    const res = await fetch(`${BASE_URL}${endpoint}`, {
      method: 'POST',
      headers,
      body: isFormData ? body : JSON.stringify(body),
    });
    return handleResponse(res);
  },

  put: async (endpoint: string, body?: any) => {
    if (USE_MOCK) return callMock('put', endpoint, body);
    const isFormData = typeof FormData !== 'undefined' && body instanceof FormData;
    const headers = await getHeaders(isFormData);
    const res = await fetch(`${BASE_URL}${endpoint}`, {
      method: 'PUT',
      headers,
      body: isFormData ? body : JSON.stringify(body),
    });
    return handleResponse(res);
  },

  delete: async (endpoint: string) => {
    if (USE_MOCK) return callMock('delete', endpoint);
    const headers = await getHeaders();
    const res = await fetch(`${BASE_URL}${endpoint}`, { method: 'DELETE', headers });
    return handleResponse(res);
  },
};