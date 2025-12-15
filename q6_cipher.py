import unittest
import string

def simpleCipher(encrypted, k):
    """
    Decrypts the string by shifting characters k steps counter-clockwise on the wheel.
    Formula: New_Index = (Old_Index - k) % 26
    """
    result = []
    # Using uppercase A-Z as the wheel
    alphabet = string.ascii_uppercase
    n = len(alphabet) # 26

    for char in encrypted:
        if char in alphabet:
            old_index = alphabet.index(char)
            # Python's % operator handles negative numbers perfectly for 'counter-clockwise' logic
            # Example: If index is 0 ('A') and k is 1, (0-1)%26 = -1%26 = 25 ('Z')
            new_index = (old_index - k) % n
            result.append(alphabet[new_index])
        else:
            # Keep non-alphabet characters unchanged
            result.append(char)
    
    return "".join(result)

# ---- Unit Tests (Run this file to verify) ----
class TestCipher(unittest.TestCase):
    def test_example_case(self):
        # Requirements example: 'VTAOG', k=2 -> 'TRYME'
        self.assertEqual(simpleCipher('VTAOG', 2), 'TRYME')

    def test_wraparound(self):
        # A shifted back by 1 should be Z
        self.assertEqual(simpleCipher('A', 1), 'Z')
        # Z shifted back by 1 should be Y
        self.assertEqual(simpleCipher('Z', 1), 'Y')

    def test_full_rotation(self):
        # Shift 26 should return same text
        self.assertEqual(simpleCipher('TEST', 26), 'TEST')

if __name__ == '__main__':
    print("Running Logic Tests for Q6...")
    unittest.main(verbosity=2)