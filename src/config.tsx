// true — приложение работает на заглушках (APK, защита, видео).
// false — приложение обращается к настоящему серверу.
export const USE_MOCK = true;

// Автовход ТОЛЬКО для разработки с настоящим сервером (в release-сборке не работает).
// Используйте тестовый аккаунт, не свой настоящий пароль. null — отключить.
export const DEV_AUTO_LOGIN: { email: string, password: string } | null = null;
// Пример: { email: 'demo@test.com', password: 'demo123' };