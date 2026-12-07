class Solution:
    def dominantIndex(self, nums: list[int]) -> int:
        largest = nums[0]
        index = 0

        # Step 1: Find largest number
        for i in range(len(nums)):
            if nums[i] > largest:
                largest = nums[i]
                index = i

        # Step 2: Check other numbers
        for j in range(len(nums)):
            if j != index:
                if largest < nums[j] * 2:
                    return -1

        return index