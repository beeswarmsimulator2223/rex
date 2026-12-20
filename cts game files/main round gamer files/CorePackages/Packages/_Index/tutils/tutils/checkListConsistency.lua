-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.checkListConsistency
-- Decompile time: 0.75 ms

return function(a1) -- Line: 7
    local v1 = false
    local v2 = false
    local v3 = true
    local v4 = 1

    for k, v in pairs(a1) do
        if type(k) == "string" then
            if v1 then
                return false
            end

            v4 = v4 + 1
        elseif type(k) ~= "number" then
            return false
        else
            if v4 ~= k then
                v3 = false
            end

            if v2 and true then
                return false
            end

            v4 = v4 + 1
        end
    end

    if v1 then
        return v3
    end

    return true
end