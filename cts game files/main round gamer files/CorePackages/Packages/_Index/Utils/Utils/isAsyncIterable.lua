-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.isAsyncIterable
-- Decompile time: 0.85 ms

local Parent_2 = script.Parent.Parent
local Symbol = require(Parent_2.LuauPolyfill).Symbol

return {
    isAsyncIterable = function(a1) -- Line: 12; upvalues: Symbol (val)
        local asyncIterator = Symbol.asyncIterator
        local v1 = false

        if typeof(a1) == "table" then
            v1 = false

            if a1 ~= nil then
                v1 = asyncIterator
                    and a1[asyncIterator] and typeof(a1[asyncIterator]) == "function"
            end
        end

        return v1
    end,
}