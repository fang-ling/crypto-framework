#include "hashtable.h"
#include <stdio.h>
#include <stdlib.h>

#define var __auto_type

/*
 * This creates a new hash table of the specified size and with
 * the given hash function and comparison function.
 */
HashTable *createHashTable(int size, unsigned int (*hashFunction)(void *),
                           int (*equalFunction)(void *, void *)) {
  int i = 0;
  HashTable *newTable = malloc(sizeof(HashTable));
  newTable->size = size;
  newTable->data = malloc(sizeof(struct HashBucket *) * size);
  for (i = 0; i < size; ++i) {
    newTable->data[i] = NULL;
  }
  newTable->hashFunction = hashFunction;
  newTable->equalFunction = equalFunction;
  return newTable;
}

/*
 * This inserts a key/data pair into a hash table.  To use this
 * to store strings, simply cast the char * to a void * (e.g., to store
 * the string referred to by the declaration char *string, you would
 * call insertData(someHashTable, (void *) string, (void *) string).
 * Because we only need a set data structure for this spell checker,
 * we can use the string as both the key and data.
 */
void insertData(HashTable *table, void *key, void *data) {
  // -- TODO --
  // HINT:
  // 1. Find the right hash bucket location with table->hashFunction.
  // 2. Allocate a new hash bucket struct.
  // 3. Append to the linked list or create it if it does not yet exist. 
  var hash_val = table -> hashFunction(key);
  // printf("insert: %u\n", hash_val);
  // printf("=======%u\n", hash_val);
  var new_hash_bucket = (struct HashBucket*)malloc(sizeof(struct HashBucket));
  new_hash_bucket -> key = key;
  new_hash_bucket -> data = data;
  if (table -> data[hash_val] == NULL) {
    table -> data[hash_val] = new_hash_bucket;
  } else {
    var node = table -> data[hash_val];
    while (node -> next != NULL) {
      node = node -> next;
    }
    node -> next = new_hash_bucket;
  }
}

/*
 * This returns the corresponding data for a given key.
 * It returns NULL if the key is not found. 
 */
void *findData(HashTable *table, void *key) {
  // -- TODO --
  // HINT:
  // 1. Find the right hash bucket with table->hashFunction.
  // 2. Walk the linked list and check for equality with table->equalFunction.
  var hash_val = table -> hashFunction(key);
  // printf("find: %u\n", hash_val);
  // printf("%d\n", table -> data[855]);
  if (table -> data[hash_val] == NULL) {
    return NULL;
  } else {
    var node = table -> data[hash_val];
    if (table -> equalFunction(node -> key, key)) {
      return node -> data;
    }
    while (node -> next != NULL) {
      if (table -> equalFunction(node -> key, key)) {
        return node -> data;
      }
      node = node -> next;
    }
  }
  return NULL;
}
