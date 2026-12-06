class Solution:
    def isHappy(self, n: int) -> bool:
        seen = set()

        while n != 1:
            if n in seen:
                return False
            
            else:
                ''' 
                seen.add(n)
                result = 0
                s = str(n)
                for i in s:
                    digit = int(i)
                    sqr = digit ** 2
                    result = result + sqr
                n = result
                '''

                seen.add(n)
                result = 0
                temp = n

                while temp > 0:
                    digit = temp % 10
                    sqr = digit ** 2
                    result = result + sqr
                    temp = temp // 10
                
                n = result
        return True
        
        


            