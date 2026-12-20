-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.deepEqual
-- Decompile time: 0.86 ms

local deepEqual

function deepEqual(a1, a2) -- Line: 3; upvalues: deepEqual (val)
    if a1 == a2 then
        return true
    end

    if type(a1) == "table" and type(a2) == "table" then
        for i, j in a1 do
            if not deepEqual(j, a2[i]) then
                return false
            end
        end

        for k in a2 do
            if a1[k] == nil then
                return false
            end
        end

        return true
    end

    return false
end

return deepEqual