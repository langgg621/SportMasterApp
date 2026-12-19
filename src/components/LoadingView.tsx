import React from 'react';
import { View, Text, ActivityIndicator, StyleSheet } from 'react-native';

export function LoadingView({ text = 'Загрузка…' }: { text?: string }) {
  return (
    <View style={styles.wrap}>
      <ActivityIndicator size="large" color="#005bff" />
      <Text style={styles.text}>{text}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  wrap: { minHeight: 320, alignItems: 'center', justifyContent: 'center', paddingVertical: 40 },
  text: { marginTop: 14, fontSize: 16, color: '#8e8e93' },
});