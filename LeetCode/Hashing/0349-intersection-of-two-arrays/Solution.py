class Solution:
    def intersection(self, nums1: list[int], nums2: list[int]) -> list[int]:
        seen1 = set()
        seen2 = set()

        for num in nums1:
            if num not in seen1:
                seen1.add(num)

        for num in nums2:
            if num not in seen2:
                seen2.add(num)   

        return list(seen1 & seen2)