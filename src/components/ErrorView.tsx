import React from 'react';
import { View, Text, TouchableOpacity, StyleSheet } from 'react-native';
import { Ionicons } from '@expo/vector-icons';

export function ErrorView({ message, onRetry }: { message?: string; onRetry: () => void }) {
  return (
    <View style={styles.wrap}>
      <Ionicons name="cloud-offline-outline" size={72} color="#005bff" />
      <Text style={styles.title}>Что-то пошло не так</Text>
      <Text style={styles.sub}>{message || 'Не удалось загрузить данные'}</Text>
      <TouchableOpacity style={styles.btn} onPress={onRetry}>
        <Text style={styles.btnText}>Повторить</Text>
      </TouchableOpacity>
    </View>
  );
}

const styles = StyleSheet.create({
  wrap: { minHeight: 320, alignItems: 'center', justifyContent: 'center', paddingHorizontal: 24, paddingVertical: 40 },
  title: { fontSize: 20, fontWeight: '700', color: '#111', marginTop: 16 },
  sub: { fontSize: 15, color: '#666', textAlign: 'center', marginTop: 8, marginBottom: 24 },
  btn: { backgroundColor: '#005bff', paddingHorizontal: 40, paddingVertical: 14, borderRadius: 12 },
  btnText: { color: '#fff', fontSize: 16, fontWeight: '700' },
});