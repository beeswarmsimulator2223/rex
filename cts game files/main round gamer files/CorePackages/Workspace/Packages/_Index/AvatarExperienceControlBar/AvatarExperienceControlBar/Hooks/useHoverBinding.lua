-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Hooks.useHoverBinding
-- Decompile time: 0.85 ms

local Parent = script:FindFirstAncestor("AvatarExperienceControlBar").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function() -- Line: 7; upvalues: React (val), Foundation (val)
    local v1, u4 = React.useBinding(false)
    return v1,
        (React.useCallback(
            function(a1) -- Line: 11; upvalues: Foundation (upval), u4 (val)
                if a1 == Foundation.Enums.ControlState.Default then
                    u4(false)
                    return
                end

                if a1 == Foundation.Enums.ControlState.Hover then
                    u4(true)
                end
            end,
            {}
        ))
end