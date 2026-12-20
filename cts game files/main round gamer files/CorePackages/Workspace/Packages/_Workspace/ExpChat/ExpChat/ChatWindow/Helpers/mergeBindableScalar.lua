-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.Helpers.mergeBindableScalar
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

local function calculateScaled(a1, a2) -- Line: 6; types: a1: number, a2: number
    return a1 + a2 * (1 - a1)
end

return function(a1, a2) -- Line: 10; upvalues: React (val)
    local joinBindings = React.joinBindings
    return (joinBindings(
        if typeof(a1) ~= "number" then {a2, a1} else {a2}
    )):map(function(a1_2) -- Line: 15; upvalues: a1 (val)
        local v1 = a1_2[1]
        local v2 = a1_2[2] or a1

        if v2 == nil then
            return 1
        end

        return v2 + v1 * (1 - v2)
    end)
end