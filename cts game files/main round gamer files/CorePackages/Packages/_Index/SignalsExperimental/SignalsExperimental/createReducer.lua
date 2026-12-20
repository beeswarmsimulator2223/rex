-- Script path: game:GetService("CorePackages").Packages._Index.SignalsExperimental.SignalsExperimental.createReducer
-- Decompile time: 1.07 ms

local Parent_2 = script.Parent.Parent
local createComputed = require(Parent_2.Signals).createComputed

return function(a1, a2) -- Line: 8; upvalues: createComputed (val); types: a1: function
    local u2 = false
    local u3 = nil

    local function ensureInitialized() -- Line: 12; upvalues: u2 (ref), u3 (ref), a2 (val)
        if not u2 then
            u2 = true
            u3 = if typeof(a2) ~= "function" then a2 else a2()
        end
    end

    return (createComputed(function(a1_2) -- Line: 19; upvalues: u2 (ref), u3 (ref), a2 (val), a1 (val)
        if not u2 then
            u2 = true
            u3 = if typeof(a2) ~= "function" then a2 else a2()
        end

        u3 = a1(a1_2, u3)

        return u3
    end))
end