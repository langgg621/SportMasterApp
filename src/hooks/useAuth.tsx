import { useState, useEffect, useCallback } from 'react';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { userController } from '../controllers/userController';
import { User } from '../models';
import { USE_MOCK, DEV_AUTO_LOGIN } from '../config';

const TOKEN_KEY = '@SportMaster:token';

// Глобальное состояние (общее для всех экранов)
let globalUser: User | null = null;
let listeners: ((state: User | null) => void)[] = [];
let restored = false;                       // сессия уже восстановлена при запуске
let restoring: Promise<void> | null = null; // восстановление идёт прямо сейчас (чтобы не вызывать API много раз)
let manualLogout = false;                   // пользователь сам нажал «Выйти» → не входить автоматически

const setGlobalUser = (u: User | null) => {
  globalUser = u;
  listeners.forEach((l) => l(u));
};

// Запускается один раз при открытии приложения
async function restoreSession(): Promise<void> {
  try {
    let token = await AsyncStorage.getItem(TOKEN_KEY);

    // Режим mock: автоматически «входим» под демо-пользователем
    if (!token && USE_MOCK && !manualLogout) {
      token = 'mock-token';
      await AsyncStorage.setItem(TOKEN_KEY, token);
    }

    if (!token) {
      // Настоящий сервер + тестовый аккаунт, только в режиме разработки
      if (!USE_MOCK && __DEV__ && DEV_AUTO_LOGIN && !manualLogout) {
        const res = await userController.login(DEV_AUTO_LOGIN.email, DEV_AUTO_LOGIN.password);
        setGlobalUser(res.data);
        return;
      }
      setGlobalUser(null);
      return;
    }

    const me = await userController.getMe();
    setGlobalUser(me);
  } catch (error: any) {
    // Токен недействителен (например, остался 'mock-token' от режима mock) → удалить
    if (error?.response?.status === 401) await AsyncStorage.removeItem(TOKEN_KEY);
    setGlobalUser(null);
  } finally {
    restored = true;
  }
}

const ensureRestored = (): Promise<void> => {
  if (!restoring) restoring = restoreSession().finally(() => { restoring = null; });
  return restoring;
};

export const useAuth = () => {
  const [user, setUser] = useState<User | null>(globalUser);
  const [loading, setLoading] = useState(!restored);

  useEffect(() => {
    const listener = (u: User | null) => setUser(u);
    listeners.push(listener);

    if (!restored) ensureRestored().finally(() => setLoading(false));
    else setLoading(false);

    return () => {
      listeners = listeners.filter((l) => l !== listener);
    };
  }, []);

  const refreshUser = useCallback(async () => {
    restored = false;
    await ensureRestored();
  }, []);

  const login = async (email: string, pass: string) => {
    manualLogout = false;
    const res = await userController.login(email, pass);
    setGlobalUser(res.data); // res.data — пользователь из ответа API
  };

  const register = async (data: any) => {
    manualLogout = false;
    const res = await userController.register(data);
    setGlobalUser(res.data);
  };

  const logout = async () => {
    manualLogout = true;
    await userController.logout();
    setGlobalUser(null);
  };

  return { user, loading, login, register, logout, refreshUser };
};