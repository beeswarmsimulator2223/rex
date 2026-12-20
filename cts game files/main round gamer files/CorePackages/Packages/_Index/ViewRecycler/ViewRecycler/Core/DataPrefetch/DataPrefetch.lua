-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataPrefetch.DataPrefetch
-- Decompile time: 1.24 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Types)

return table.freeze({
    Edge = table.freeze({Start = "start", End = "end"}),
    resolve = function(a1) -- Line: 32; types: a1: table?
        local v1 = a1 ~= nil and a1.startItems or 0
        local v2 = a1 ~= nil and a1.endItems or 0
        local v3 = false

        if v1 >= 0 then
            v3 = v1 % 1 == 0
        end

        assert(v3, "DataPrefetch: startItems must be a non-negative integer")

        v3 = false

        if v2 >= 0 then
            v3 = v2 % 1 == 0
        end

        assert(v3, "DataPrefetch: endItems must be a non-negative integer")

        return {startItems = v1, endItems = v2}
    end,
})