/*
 * Include the provided hash table library.
 */
#include "hashtable.h"

/*
 * Include the header file.
 */
#include "philspel.h"

/*
 * Standard IO and file routines.
 */
#include <stdio.h>

/*
 * General utility routines (including malloc()).
 */
#include <stdlib.h>

/*
 * Character utility routines.
 */
#include <ctype.h>

/*
 * String utility routines.
 */
#include <string.h>

#define var __auto_type

/*
 * This hash table stores the dictionary.
 */
HashTable *dictionary;

/*
 * The MAIN routine.  You can safely print debugging information
 * to standard error (stderr) as shown and it will be ignored in 
 * the grading process.
 */
int main(int argc, char **argv) {
  if (argc != 2) {
    fprintf(stderr, "Specify a dictionary\n");
    return 0;
  }
  /*
   * Allocate a hash table to store the dictionary.
   */
  fprintf(stderr, "Creating hashtable\n");
  dictionary = createHashTable(2255, &stringHash, &stringEquals);

  fprintf(stderr, "Loading dictionary %s\n", argv[1]);
  readDictionary(argv[1]);
  fprintf(stderr, "Dictionary loaded\n");

  fprintf(stderr, "Processing stdin\n");
  processInput();

  /*
   * The MAIN function in C should always return 0 as a way of telling
   * whatever program invoked this that everything went OK.
   */
  return 0;
}

/*
 * This should hash a string to a bucket index.  Void *s can be safely cast
 * to a char * (null terminated string) and is already done for you here 
 * for convenience.
 */
unsigned int stringHash(void *s) {
  char *string = (char *)s;
  // -- TODO --
  var M = 2255;
  var B = 255;
  var len = strlen(string);
  var res = 0;
  for (var i = 0; i < len; i += 1) {
    res = (res * B + string[i]) % M;
  }
  return res;
}

/*
 * This should return a nonzero value if the two strings are identical 
 * (case sensitive comparison) and 0 otherwise.
 */
int stringEquals(void *s1, void *s2) {
  char *string1 = (char *)s1;
  char *string2 = (char *)s2;
  // -- TODO --
  var len1 = strlen(string1);
  var len2 = strlen(string2);
  if (len1 != len2) {
    return 0;
  }
  for (var i = 0; i < len1; i += 1) {
    if (string1[i] != string2[i]) {
      return 0;
    }
  }
  return 1;
}

/*
 * This function should read in every word from the dictionary and
 * store it in the hash table.  You should first open the file specified,
 * then read the words one at a time and insert them into the dictionary.
 * Once the file is read in completely, return.  You will need to allocate
 * (using malloc()) space for each word.  As described in the spec, you
 * can initially assume that no word is longer than 60 characters.  However,
 * for the final 20% of your grade, you cannot assumed that words have a bounded
 * length.  You CANNOT assume that the specified file exists.  If the file does
 * NOT exist, you should print some message to standard error and call exit(1)
 * to cleanly exit the program.
 *
 * Since the format is one word at a time, with new lines in between,
 * you can safely use fscanf() to read in the strings until you want to handle
 * arbitrarily long dictionary chacaters.
 */
void readDictionary(char *dictName) {
  // -- TODO --
  var fp = fopen(dictName, "r");
  if (!fp) {
    fprintf(stderr, "Cannot open file!\n");
    exit(1);
  }

  char buffer[10240];
  while (fscanf(fp, "%s", buffer) != EOF) {
    var str = (char*)malloc(sizeof(char) * strlen(buffer) + 1);
    var len = strlen(buffer);
    for (var i = 0; i < len; i += 1) {
      str[i] = buffer[i];
    }
    str[len] = '\0';
    // printf("%s\n", str);
    insertData(dictionary, (void*)str, (void*)str);
  }

  // fclose(stdin);
}

/*
 * This should process standard input (stdin) and copy it to standard
 * output (stdout) as specified in the spec (e.g., if a standard 
 * dictionary was used and the string "this is a taest of  this-proGram" 
 * was given to stdin, the output to stdout should be 
 * "this is a teast [sic] of  this-proGram").  All words should be checked
 * against the dictionary as they are input, then with all but the first
 * letter converted to lowercase, and finally with all letters converted
 * to lowercase.  Only if all 3 cases are not in the dictionary should it
 * be reported as not found by appending " [sic]" after the error.
 *
 * Since we care about preserving whitespace and pass through all non alphabet
 * characters untouched, scanf() is probably insufficent (since it only considers
 * whitespace as breaking strings), meaning you will probably have
 * to get characters from stdin one at a time.
 *
 * Do note that even under the initial assumption that no word is longer than 60
 * characters, you may still encounter strings of non-alphabetic characters (e.g.,
 * numbers and punctuation) which are longer than 60 characters. Again, for the 
 * final 20% of your grade, you cannot assume words have a bounded length.
 */
void processInput() {
  // -- TODO --
  var c = (char)0;
  char buffer[10240];
  var index = 0;
  var isEndOfWord = 0;
  var isPrinted = 0;
  while ((c = getchar()) != EOF) {
final:
    buffer[index] = c;
    if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')) { // is letter
      index += 1;
      putchar(c);
      continue;
    } else {
      var word = (char*)malloc(sizeof(char) * index + 1 + 1);
      var lower_word = (char*)malloc(sizeof(char) * index + 1 + 1);
      var lower_but_word = (char*)malloc(sizeof(char) * index + 1 + 1);
      isEndOfWord = 0;
      isPrinted = 0;
      for (var i = 0; i < index; i += 1) {
        word[i] = buffer[i];
        if ((word[i] >= 'a' && word[i] <= 'z') || 
            (word[i] >= 'A' && word[i] <= 'Z')) {
          isEndOfWord = 1;
        }
      }
      word[index] = '\0';
      for (var i = 0; i < index; i += 1) {
        lower_word[i] = tolower(word[i]);
        if (i == 0) {
          lower_but_word[i] = word[i];
        } else {
          lower_but_word[i] = lower_word[i];
        }
      }
      lower_but_word[index] = '\0';
      lower_word[index] = '\0';

      if (findData(dictionary, (void*)word) || // word it self
          findData(dictionary, (void*)lower_word) ||
          findData(dictionary, (void*)lower_but_word)) {
      } else if (isEndOfWord) {
        printf(" [sic]");
      }
    if (c != EOF) putchar(c);
      index = 0;
    }
  }

  if (index != 0) {
    goto final;
  }
}
