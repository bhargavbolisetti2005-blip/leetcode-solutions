class Solution:
    def wordPattern(self, pattern: str, s: str) -> bool:
        words = s.split()
        
        if len(pattern) != len(words):
            return False

        map1 = {}
        map2 = {}

        for i in range(len(pattern)):
            char1 = pattern[i]
            char2 = words[i]

            if char1 in map1:
                if map1[char1] != char2:
                    return False
            
            if char2 in map2:
                if map2[char2] != char1:
                    return False

            map1[char1] = char2
            map2[char2] = char1
        
        return True
