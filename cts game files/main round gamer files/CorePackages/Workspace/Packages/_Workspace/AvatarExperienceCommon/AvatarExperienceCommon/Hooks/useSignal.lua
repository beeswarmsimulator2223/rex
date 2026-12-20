-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useSignal
-- Decompile time: 0.54 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1, a2) -- Line: 13; upvalues: React (val), Signals (val); types: a2: function?
    local v1, v2 = React.useMemo(
        function() -- Line: 14; upvalues: Signals (upval), a1 (val), a2 (val)
            return Signals.createSignal(a1, a2)
        end,
        {}
    )
    return v1, v2
end