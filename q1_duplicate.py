def find_duplicates(list_a, list_b):
    return sorted(list(set(list_a).intersection(set(list_b))))

if __name__ == "__main__":
    a = [1,2,3,5,6,8,9]
    b = [3,2,1,5,6,0]
    print(f"Duplicates: {find_duplicates(a, b)}")