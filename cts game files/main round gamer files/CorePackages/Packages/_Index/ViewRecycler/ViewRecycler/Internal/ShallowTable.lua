-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Internal.ShallowTable
-- Decompile time: 1.35 ms

local u0 = {}

function u0.cloneFrozen(a1) -- Line: 3
    return (table.freeze(table.clone(a1)))
end

function u0.containsEqual(a1, a2, a3) -- Line: 7; types: a3: table
    for i, j in a3 do
        if a1[j] ~= a2[j] then
            return false
        end
    end

    return true
end

function u0.optionalContainsEqual(a1, a2, a3) -- Line: 18; upvalues: u0 (val); types: a3: table
    local v1 = true

    if a1 ~= a2 then
        v1 = false

        if a1 ~= nil then
            v1 = false

            if a2 ~= nil then
                v1 = u0.containsEqual(a1, a2, a3)
            end
        end
    end

    return v1
end

function u0.equal(a1, a2) -- Line: 22
    if a1 == a2 then
        return true
    end

    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    for k, n in a2 do
        if a1[k] ~= n then
            return false
        end
    end

    return true
end

return table.freeze(u0)