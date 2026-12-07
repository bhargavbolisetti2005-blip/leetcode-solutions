class Solution:
    def buildArray(self, nums: list[int]) -> list[int]:
        result = []
        n = len(nums)
        for i in range(n):
            result.append(nums[nums[i]])
        
        return result
        