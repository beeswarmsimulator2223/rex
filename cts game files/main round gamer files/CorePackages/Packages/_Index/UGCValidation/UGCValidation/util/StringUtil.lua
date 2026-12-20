-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.StringUtil
-- Decompile time: 0.75 ms

return {
    keysToString = function(a1, a2, a3) -- Line: 7; types: a1: table, a2: string, a3: boolean?
        local v1 = {}

        for i in a1 do
            table.insert(v1, (tostring(i)))
        end

        if a3 then
            table.sort(v1)
        end

        return table.concat(v1, a2)
    end,
}