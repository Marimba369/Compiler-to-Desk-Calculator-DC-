#ifndef HASH_H
#define HASH_H

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#define MAX 67

typedef struct map {
    char *value;      
    char key;        
    struct map *next; 
} map;

int hash(char *str);
void createHash();
int insert(char *value, char key);
char findByValue(char *value);

#endif