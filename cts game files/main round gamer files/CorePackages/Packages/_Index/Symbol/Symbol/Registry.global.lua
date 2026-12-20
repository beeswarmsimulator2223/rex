-- Script path: game:GetService("CorePackages").Packages._Index.Symbol.Symbol["Registry.global"]
-- Decompile time: 0.56 ms

local Symbol = require(script.Parent.Symbol)
local u5 = {}

return {
    getOrInit = function(a1) -- Line: 20; upvalues: u5 (ref), Symbol (val); types: a1: string
        if u5[a1] == nil then
            u5[a1] = (Symbol.new(a1))
        end

        return u5[a1]
    end,
    __clear = function() -- Line: 28; upvalues: u5 (ref)
        u5 = {}
    end,
}