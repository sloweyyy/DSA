from typing import List


class Solution:
    def maxProduct(self, nums: List[int]) -> int:
        largest = 0
        second = 0
        for value in nums:
            magnitude = abs(value)
            if magnitude >= largest:
                second = largest
                largest = magnitude
            elif magnitude > second:
                second = magnitude
        return largest * second * 100000
