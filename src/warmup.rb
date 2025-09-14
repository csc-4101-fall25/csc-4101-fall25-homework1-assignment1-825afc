def fib(n)
    arr = []
    if(n==0)
        return arr
    elsif(n==1)
        arr.push(0)
    elsif(n==2)
        arr.push(0)
        arr.push(1)
    else
        arr.push(0)
        arr.push(1)
        i = 2
        while(i<n)
            arr.push(arr[i-2] + arr[i-1])
            i+=1
        end
    end

    return arr



end

def isPalindrome(n)
    if(n < 10)
        return true
    end
    string = n.to_s.chars

    length = string.length-1
    i = 0
    j = length
    while(i != j)
        if(string[i] == string[j])
        i += 1
        j -= 1
        else
            return false
        end
    end


    return true

end

def nthmax(n, a)
    if(n>a.length-1)
        return nil
    end

    a = a.sort
    return a[a.length-1-n]
    
end

def freq(s)
    if(s == "")
        return ""
    end

  words = s.split("")
  hash = Hash.new(0)

  words.each { |word| hash[word] += 1 }

  hash.key(hash.values.max)

end



def zipHash(arr1, arr2)
    if(arr1 == [] && arr2 == [])
        return {}
    elsif arr1.length != arr2.length
        return nil
    end

    i = 0
    hash = {}
    while i<arr1.length
        hash[arr1[i]] = arr2[i]
        i+=1
    end

    hash



end

def hashToArray(hash)
    if(hash == {})
        return []
    end

    arr= []
    for key in hash.keys
        arr.append([key, hash[key]])
    end

    arr


end
