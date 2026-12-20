-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useUnifiedImpressionExposer
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local IXPUtils = require(Parent.IXPUtils)

return function(a1, a2) -- Line: 7; upvalues: React (val), IXPUtils (val); types: a1: table, a2: string
    return React.useCallback(
        function(a1_2) -- Line: 8; upvalues: a1 (val), IXPUtils (upval), a2 (val); types: a1_2: table
            local current = a1.current

            if current and a1_2.visibleInstance:IsDescendantOf(current) then
                IXPUtils.logLayerExposure(a2)
            end
        end,
        {a2}
    )
end