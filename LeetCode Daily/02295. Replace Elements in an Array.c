#include <stdlib.h>

int* arrayChange(int* nums, int numsSize, int** operations,
                 int operationsSize, int* operationsColSize, int* returnSize) {
    (void)operationsColSize;
    int* position = malloc(1000001 * sizeof(*position));
    int* result = malloc(numsSize * sizeof(*result));
    for (int i = 0; i < numsSize; ++i) {
        position[nums[i]] = i;
        result[i] = nums[i];
    }
    for (int i = 0; i < operationsSize; ++i) {
        int oldValue = operations[i][0];
        int newValue = operations[i][1];
        int index = position[oldValue];
        result[index] = newValue;
        position[newValue] = index;
    }
    free(position);
    *returnSize = numsSize;
    return result;
}
