-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.__testUtils__.genFuzzStrings
-- Decompile time: 0.92 ms

return {
    genFuzzStrings = function(a1) -- Line: 13; types: a1: table
        return coroutine.wrap(function() -- Line: 14; upvalues: a1 (val)
            local v1, v2, v3
            local allowedChars = a1.allowedChars
            local maxLength = a1.maxLength
            local v4 = #allowedChars
            local v5 = 0

            for i = 1, maxLength do
                v5 = v5 + v4 ^ i
            end

            coroutine.yield("")

            local v6 = v5 - 1

            for j = 0, v6 do
                v1 = ""
                v2 = j

                while v2 >= 0 do
                    v3 = v2 % v4
                    v1 = allowedChars[v3 + 1] .. v1
                    v2 = (v2 - v3) / v4 - 1
                end

                coroutine.yield(v1)
            end
        end)
    end,
}