-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.useInspectAvatarTooltip
-- Decompile time: 1.25 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local u19 = require(ProfilePlatform.Stores.GetInspectAvatarTooltipStore)(false)

return function() -- Line: 11; upvalues: useSignalState (val), u19 (val), React (val)
    local v1 = useSignalState(u19.getIsOpen)
    React.useEffect(
        function() -- Line: 14; upvalues: u19 (upval)
            u19.tryShow()
            return function() -- Line: 17; upvalues: u19 (upval)
                u19.hide()
            end
        end,
        {}
    )

    return {showTooltip = v1, onDismiss = u19.permanentlyDismiss}
end