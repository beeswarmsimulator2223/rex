-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.verifySummaryFormat
-- Decompile time: 0.79 ms

return function(a1, a2) -- Line: 1
    if a1 ~= nil and typeof(a1) == "table" then
        local v1 = {}

        for i, j in a2 do
            v1[j] = true
        end

        for k, n in a2 do
            if a1[n] ~= nil and typeof(a1[n]) == "number" then
                continue
            end

            return false
        end

        for m, i5 in a1 do
            if not v1[m] then
                return false
            end
        end

        return true
    end

    return false
end