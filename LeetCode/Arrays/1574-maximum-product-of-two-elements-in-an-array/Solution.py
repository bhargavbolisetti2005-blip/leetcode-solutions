class Solution:
    def maxProduct(self, nums: list[int]) -> int:
        max_value = 0
        for i in range(len(nums)):
            for j in range(len(nums)):
                if i != j:
                    product = (nums[i] - 1) * (nums[j] - 1)
                    if product > max_value:
                        max_value = product
        return max_value