class Solution:
    def canConstruct(self, ransomNote: str, magazine: str) -> bool:

        freq1 = {}
        freq2 = {}

        # Count ransomNote characters
        for char in ransomNote:
            freq1[char] = freq1.get(char, 0) + 1

        # Count magazine characters
        for char in magazine:
            freq2[char] = freq2.get(char, 0) + 1

        # Compare frequencies
        for char in freq1:
            if freq1[char] > freq2.get(char, 0):
                return False

        return True