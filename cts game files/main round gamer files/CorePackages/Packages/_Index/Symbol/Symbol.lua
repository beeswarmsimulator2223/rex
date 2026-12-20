-- Script path: game:GetService("CorePackages").Packages._Index.Symbol.Symbol
-- Decompile time: 1.14 ms

local Symbol = require(script.Symbol)
local v1 = require(script["Registry.global"])
local v2 = {
    __call = function(a1, a2) -- Line: 29; upvalues: Symbol (val); types: a2: string?
        return Symbol.new(a2)
    end,
}
local v3 = setmetatable(
    {},
    v2
)
v3.for_ = v1.getOrInit

return v3