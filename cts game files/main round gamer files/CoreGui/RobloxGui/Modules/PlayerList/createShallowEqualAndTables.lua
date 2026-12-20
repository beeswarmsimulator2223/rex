-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.createShallowEqualAndTables
-- Decompile time: 2.13 ms

return function(a1) -- Line: 2; types: a1: table
    local u1 = {}

    for i, j in a1 do
        u1[j] = true
    end

    return function(a1, a2) -- Line: 8; upvalues: u1 (val)
        local v1
        local v2 = nil
        local v3 = nil
        local v4, v5 = a2, a1

        for i, j in a1, v2, v3 do
            v1 = v4[i]

            if u1[i] then
                if typeof(j) == "table" and typeof(v1) == "table" then
                    for k, n in j do
                        if n ~= v1[k] then
                            return false
                        end
                    end

                    for m, i5 in v1 do
                        if j[m] == nil then
                            return false
                        end
                    end

                    continue
                end

                return false
            end

            if j ~= v1 then
                return false
            end
        end

        for i6, i7 in v4 do
            if v5[i6] == nil then
                return false
            end
        end

        return true
    end
end