class Solution:
    def intersect(self, nums1: list[int], nums2: list[int]) -> list[int]:

        freq1 = {}
        
        for num in nums1:
            freq1[num] = freq1.get(num, 0) + 1
        
        result = []

        for num in nums2:
            if num in freq1 and freq1[num] > 0:
                result.append(num)
                freq1[num] -= 1
        
        return result
        
        