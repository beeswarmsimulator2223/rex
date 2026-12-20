-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.uprankContactsWithEmoji
-- Decompile time: 3.68 ms

local Parent = (script:FindFirstAncestor("ContactImporter")).Parent
local Cryo = require(Parent.Cryo)

local function isEmoji(a1) -- Line: 5; types: a1: number
    if a1 >= 9728 and a1 <= 9983 then
        return true
    end

    if a1 >= 9984 and a1 <= 10175 then
        return true
    end

    if a1 >= 127744 and a1 <= 128511 then
        return true
    end

    if a1 >= 128512 and a1 <= 128591 then
        return true
    end

    if a1 >= 128640 and a1 <= 128767 then
        return true
    end

    if a1 >= 128768 and a1 <= 128895 then
        return true
    end

    if a1 >= 129280 and a1 <= 129535 then
        return true
    end

    if a1 >= 127462 and a1 <= 127487 then
        return true
    end

    if a1 >= 127344 and a1 <= 127569 then
        return true
    end

    if a1 >= 129536 and a1 <= 129791 then
        return true
    end

    return false
end

local function getStringHasEmoji(a1) -- Line: 33; upvalues: isEmoji (val); types: a1: string
    for i, j in utf8.codes(a1) do
        if isEmoji(j) then
            return true
        end
    end

    return false
end

return function(a1) -- Line: 42; upvalues: Cryo (val), isEmoji (val)
    return Cryo.List.sort(
        a1,
        function(a1, a2) -- Line: 43; upvalues: isEmoji (upval)
            if a1.contactName and a2.contactName then
                local contactName_2, v1
                local contactName = a1.contactName

                for i, j in utf8.codes(contactName) do
                    if isEmoji(j) then
                        v1 = true
                        contactName_2 = a2.contactName

                        for k, n in utf8.codes(contactName_2) do
                            if isEmoji(n) then
                                if v1 ~= true then
                                    return v1
                                end

                                if a1.contactName ~= a2.contactName then
                                    return (string.upper(a1.contactName))
                                        < string.upper(a2.contactName)
                                end

                                return (a1.contactId or "") < (a2.contactId or "")
                            end
                        end

                        if v1 ~= false then
                            return v1
                        end

                        if a1.contactName ~= a2.contactName then
                            return (string.upper(a1.contactName))
                                < string.upper(a2.contactName)
                        end

                        return (a1.contactId or "") < (a2.contactId or "")
                    end
                end

                v1 = false
                contactName_2 = a2.contactName

                for m, i5 in utf8.codes(contactName_2) do
                    if isEmoji(i5) then
                        if v1 ~= true then
                            return v1
                        end

                        if a1.contactName ~= a2.contactName then
                            return (string.upper(a1.contactName))
                                < string.upper(a2.contactName)
                        end

                        return (a1.contactId or "") < (a2.contactId or "")
                    end
                end

                if v1 ~= false then
                    return v1
                end

                if a1.contactName ~= a2.contactName then
                    return (string.upper(a1.contactName)) < string.upper(a2.contactName)
                end
            end

            return (a1.contactId or "") < (a2.contactId or "")
        end
    )
end