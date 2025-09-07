array = [1,2,1,4,8,9,0,7,4]

# 1. Find maximum element
max=array[0]
for arr in array:
    if(arr) > max:
        max = arr
print("Max:", max)

# 2. Find minimum element
min= array[0]
for arr in array:
    if(arr < min):
        min = arr
print("Min: ", min)

# 3. Sum of all elements
sum = 0
for arr in array:
    sum+=arr
print("Sum: ",sum)

# 4. Count even and odd numbers
even = 0
odd = 0
for arr in array:
    if(arr%2==0):
        even+=1
    else:
        odd+=1
print("Even count: ",even)
print("Odd count: ",odd)

# 5. Reverse the array
revArray=[1,2,3,4,5,6,7,8,9]
first=0
last=len(revArray)-1
temp=0

while(first<last):
    temp=revArray[first]
    revArray[first]=revArray[last]
    revArray[last]=temp
    first+=1
    last-=1

print("Reversed Array: ", revArray)


# 6. Check if a number exists
check= 90
isExist=False
for arr in revArray:
    if (arr == check):
        isExist= True
        break
print("Is Exist: ",isExist)

# 7. Sum of elements at even indices
even_sum = 0
for i in range(len(array)):
    if(i%2==0):
        even_sum+=array[i]
    else:
        continue
print("Sum at Even: ",even_sum)

# 8. Find the second largest number
unSorted=[4,1,3,2,5,6,0,90,103,11]
t=None
for i in range(0,len(unSorted)-1):
    for j in range(0, len(unSorted)-1):
        if(unSorted[j]<unSorted[j+1]):
            t= unSorted[j]
            unSorted[j]=unSorted[j+1]
            unSorted[j+1]=t
secondLargest = unSorted[1]
print("Second Largest: ", secondLargest)

# Remove duplicates
duplicate = [1,2,1,2,4,3,2,7]
seen = set()
unique=[]
for arr in duplicate:
    if arr not in seen:
        seen.add(arr)
        unique.append(arr)
print(unique)

# Rotate array by one
array = [1,2,3]
soln=  array[1:]+array[:1]
print(soln)