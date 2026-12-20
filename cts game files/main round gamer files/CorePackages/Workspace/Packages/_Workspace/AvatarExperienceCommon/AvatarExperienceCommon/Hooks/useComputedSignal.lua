-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useComputedSignal
-- Decompile time: 0.55 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1, a2) -- Line: 13; upvalues: React (val), Signals (val); types: a1: function, a2: function?
    return (React.useMemo(
        function() -- Line: 14; upvalues: Signals (upval), a1 (val), a2 (val)
            return Signals.createComputed(a1, a2)
        end,
        {}
    ))
end