-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat.warnOnce
-- Decompile time: 0.81 ms

local Parent_2 = script.Parent.Parent
local console = (require(Parent_2.Shared)).console
local u7 = {}

return function(a1, a2) -- Line: 22; upvalues: u7 (val), console (val); types: a1: string, a2: string
    if not u7[a1] then
        console.warn("The legacy Roact API '%s' is deprecated, and will be removed in a future release.\n\n%s", a1, a2)
    end

    u7[a1] = true
end