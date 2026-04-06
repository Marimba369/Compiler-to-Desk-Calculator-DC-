#include "hash.h"

map *hashTable[MAX];

int hash(char *str)
{
    int sum = 0;

    for(int i = 0; str[i] != '\0'; i++){
        sum += str[i];
    }

    return sum % MAX;
}

void createHash()
{
    for(int i = 0; i < MAX; i++){
        hashTable[i] = NULL;
    }
}

int insert(char *value, char key)
{
    int h = hash(value);

    map *newNode = (map *)malloc(sizeof(map));
    if (!newNode) return 0;

    newNode->value = strdup(value);
    newNode->key = key;
    newNode->next = NULL;

    if (hashTable[h] == NULL) {
        hashTable[h] = newNode;
    } else {
        newNode->next = hashTable[h];
        hashTable[h] = newNode;
    }

    return 1;
}

char findByValue(char *value)
{
    int h = hash(value);
    
    for ( map *current = hashTable[h]; current != NULL; current = current->next ) {
        if (strcmp(current->value, value) == 0) {
            return current->key;
        }
    }

    return '\0';
}
