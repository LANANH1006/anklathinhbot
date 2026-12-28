import React, { useState } from 'react';
import { StyleSheet, Text, View, TextInput, TouchableOpacity, FlatList } from 'react-native';

export default function App() {
  const [note, setNote] = useState('');
  const [notes, setNotes] = useState([]);

  const addNote = () => {
    if (note.trim() === '') return;
    setNotes([...notes, { id: Date.now().toString(), text: note }]);
    setNote('');
  };

  return (
    <View style={styles.container}>
      <Text style={styles.title}>📝 Ứng Dụng Ghi Chú XXX</Text>
      <TextInput
        style={styles.input}
        placeholder="Nhập ghi chú vào đây cưng..."
        placeholderTextColor="#888"
        value={note}
        onChangeText={setNote}
      />
      <TouchableOpacity style={styles.button} onPress={addNote}>
        <Text style={styles.buttonText}>Lưu Ghi Chú</Text>
      </TouchableOpacity>
      <FlatList
        data={notes}
        keyExtractor={(item) => item.id}
        renderItem={({ item }) => (
          <View style={styles.noteItem}>
            <Text style={styles.noteText}>{item.text}</Text>
          </View>
        )}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: '#121212', padding: 20, paddingTop: 50 },
  title: { fontSize: 22, color: '#ff4081', fontWeight: 'bold', marginBottom: 20, textAlign: 'center' },
  input: { backgroundColor: '#1e1e1e', color: '#fff', padding: 15, borderRadius: 8, marginBottom: 10 },
  button: { backgroundColor: '#ff4081', padding: 15, borderRadius: 8, alignItems: 'center', marginBottom: 20 },
  buttonText: { color: '#fff', fontWeight: 'bold' },
  noteItem: { backgroundColor: '#1e1e1e', padding: 15, borderRadius: 8, marginBottom: 10 },
  noteText: { color: '#fff' }
});