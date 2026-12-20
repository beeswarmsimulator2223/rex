-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AnimatedVisibilityStore.useAnimatedVisibility
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)
local AnimatedVisibilityContext = require(script.Parent.AnimatedVisibilityContext)

return function() -- Line: 11; upvalues: React (val), AnimatedVisibilityContext (val)
    local v1 = React.useContext(AnimatedVisibilityContext)

    if v1 then
        return v1
    end

    warn("useAnimatedVisibility must be used within a AnimatedVisibilityProvider")

    return nil
end