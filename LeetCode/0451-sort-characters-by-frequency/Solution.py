class Solution:
    def frequencySort(self, s: str) -> str:
        freq = {}

        for char in s:
            freq[char] = freq.get(char, 0) + 1
        
        sorted_freq = sorted(
            freq.items(),
            key=lambda x: x[1],
            reverse=True
        )
        result = ""
        for char, count in sorted_freq:
            result = result + char * count
        
        return result

    


