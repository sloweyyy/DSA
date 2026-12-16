#include <stdlib.h>

int longestSubarray(int* nums, int numsSize) {
    int* left = malloc(numsSize * sizeof(*left));
    int* right = malloc(numsSize * sizeof(*right));
    left[0] = 1;
    for (int i = 1; i < numsSize; ++i) {
        left[i] = nums[i - 1] <= nums[i] ? left[i - 1] + 1 : 1;
    }
    right[numsSize - 1] = 1;
    for (int i = numsSize - 2; i >= 0; --i) {
        right[i] = nums[i] <= nums[i + 1] ? right[i + 1] + 1 : 1;
    }
    int best = 1;
    for (int i = 0; i < numsSize; ++i) {
        int before = i > 0 ? left[i - 1] : 0;
        int after = i + 1 < numsSize ? right[i + 1] : 0;
        if (before + 1 > best) best = before + 1;
        if (after + 1 > best) best = after + 1;
        if (i > 0 && i + 1 < numsSize && nums[i - 1] <= nums[i + 1]) {
            int combined = before + after + 1;
            if (combined > best) best = combined;
        }
    }
    free(left);
    free(right);
    return best;
}
