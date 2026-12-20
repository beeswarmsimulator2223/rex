-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.ConfirmationModalRoot
-- Decompile time: 1.79 ms

local Parent = script:FindFirstAncestor("SocialContextToasts").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local React = require(Parent.React)
local DeeplinkConfirmationModal = (require(Parent.NotificationsCommon)).DeeplinkConfirmationModal

return function() -- Line: 10; upvalues: useSelector (val), React (val), DeeplinkConfirmationModal (val)
    local v1 = useSelector(function(a1) -- Line: 11
        return a1.ConfirmationModal
    end)
    return {
        DeeplinkConfirmationModal = v1 and v1.isOpen
            and React.createElement(
                DeeplinkConfirmationModal,
                {closeCallback = v1.closeCallback}
            ),
    }
end