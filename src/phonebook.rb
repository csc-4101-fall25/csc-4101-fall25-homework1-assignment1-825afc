class PhoneBook
    def initialize
        require 'set'
        @length = 0
        @index = 0
        @people = []


    end

    def add(name, number, is_listed)
        if(number !~/^\d{3}-\d{3}-\d{4}$/)
            return false
        end

        person = [name, number, is_listed]

        if(@people.include?(person))
            return false
        
        elsif(@people.length == 0)
            @people.push(person)
            @length += 1
            return true

        end

        #Check each case individually
        addable = false
        while(@index < @length)
            if(@people[@index][1] == number)
                if(@people[@index][2] == true && person[2] == true)
                    addable = false
                elsif(@people[@index][2] == true && person[2] == false)
                    addable = true
                else
                    addable = true
                end
            else
                addable = true
            end

            @index += 1
        end
        if(addable)
            @people.push(person)
            @length += 1
            @index = 0
            addable = false
            return true
        end

        return false

    end

    def lookup(name)
        ret = nil
        while(@index < @length)
            if(@people[@index][0] == name &&
                @people[@index][2] == true)
                ret = @people[@index][1]
            end
            @index += 1
        end
        @index = 0
        return ret
                
    end

    def lookupByNum(number)
        ret = nil
        while(@index < @length)
            if(@people[@index][1] == number &&
                @people[@index][2] == true)
                ret = @people[@index][0]
            end
            @index += 1
        end
        @index = 0
        return ret
    end

    def namesByAc(areacode)
        ret = []
        while(@index < @length)
            if(@people[@index][1].slice(0,3) == areacode)
                ret.push(@people[@index][0])
            end
            @index += 1
        end
        @index = 0
        return ret

    end
end
