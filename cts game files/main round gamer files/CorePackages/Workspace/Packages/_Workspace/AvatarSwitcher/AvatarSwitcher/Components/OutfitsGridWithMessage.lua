-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitsGridWithMessage
-- Decompile time: 1.14 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarsUnsupportedMessage = require(AvatarSwitcher.Components.Messages.AvatarsUnsupportedMessage)
local PendingAvatarSwitchMessage = require(AvatarSwitcher.Components.Messages.PendingAvatarSwitchMessage)
local OutfitsGridContainer = require(AvatarSwitcher.Components.OutfitsGrid.OutfitsGridContainer)

return function()
    -- Line: 17
    -- upvalues: React (val), Foundation (val), AvatarsUnsupportedMessage (val), PendingAvatarSwitchMessage (val)
    -- upvalues: OutfitsGridContainer (val)
    return (React.createElement(
        Foundation.View,
        {tag = "size-full-full col gap-large"},
        {
            AvatarsUnsupportedMessage = React.createElement(
                AvatarsUnsupportedMessage,
                {LayoutOrder = 1}
            ),
            PendingAvatarSwitchMessage = React.createElement(
                PendingAvatarSwitchMessage,
                {LayoutOrder = 2}
            ),
            GridContainer = React.createElement(
                Foundation.View,
                {tag = "size-full-0 grow", LayoutOrder = 3},
                {OutfitsGridContainer = React.createElement(OutfitsGridContainer)}
            ),
        }
    ))
end