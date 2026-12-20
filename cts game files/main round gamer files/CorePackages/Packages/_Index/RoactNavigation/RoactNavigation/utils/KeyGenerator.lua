-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.KeyGenerator
-- Decompile time: 0.77 ms

local u7 = "id-" .. tostring((math.random(100000, 1000000)))
local u8 = 0

return {
    _TESTING_ONLY_normalize_keys = function() -- Line: 9; upvalues: u7 (ref), u8 (ref)
        u7 = "id-"
        u8 = 0
    end,
    generateKey = function() -- Line: 15; upvalues: u7 (ref), u8 (ref)
        local v1 = u7 .. tostring(u8)
        u8 = u8 + 1

        return v1
    end,
}