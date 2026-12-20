-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.warnOnce
-- Decompile time: 0.39 ms

local u0 = {}
return function(a1) -- Line: 5; upvalues: u0 (val); types: a1: string
    if not u0[a1] then
        u0[a1] = true
        warn(a1)
    end
end