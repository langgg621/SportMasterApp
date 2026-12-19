import React from 'react';
import { View, Text, Image, StyleSheet } from 'react-native';

// Экран «Ничего не найдено» (картинка из constants/search_image.png, как раньше в SearchScreen)
export function EmptyResults() {
  return (
    <View style={styles.wrap}>
      <Image source={require('../constants/search_image.png')} style={styles.img} resizeMode="contain" />
      <Text style={styles.title}>Ничего не найдено</Text>
      <Text style={styles.sub}>Попробуйте изменить запрос, сбросить фильтры или воспользуйтесь каталогом</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  wrap: { alignItems: 'center', paddingHorizontal: 24, paddingTop: 24, paddingBottom: 40 },
  img: { width: 260, height: 260 },
  title: { fontSize: 24, fontWeight: '600', color: '#111', marginTop: 16 },
  sub: { fontSize: 16, color: '#8e8e93', textAlign: 'center', marginTop: 10 },
});