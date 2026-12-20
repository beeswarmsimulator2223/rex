-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetItemContainer
-- Decompile time: 1.95 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Foundation = require(Parent.Foundation)
local FriendsCommon = require(Parent.FriendsCommon)
local React = require(Parent.React)
local SocialCommon = require(Parent.SocialCommon)
local FFlagShareSheetDesktopReadiness = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)
local ShareSheetItemView = require(script.Parent.ShareSheetItemView)
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
local convertToFoundationPresenceEnum = SocialCommon.Utils.convertToFoundationPresenceEnum

return function(a1)
    -- Line: 27
    -- upvalues: useGetPresenceByUserId (val), convertToFoundationPresenceEnum (val), Foundation (val), React (val)
    -- upvalues: ShareSheetItemView (val), FFlagShareSheetDesktopReadiness (val)
    -- types: a1: table
    local v1 = useGetPresenceByUserId(a1.primaryUserId)
    return React.createElement(
        ShareSheetItemView,
        {
            icon = a1.icon,
            isSelected = a1.isSelected,
            primaryUserId = a1.primaryUserId,
            secondUserId = a1.secondUserId,
            label = a1.label,
            onActivated = a1.onActivated,
            shouldAnimate = a1.shouldAnimate,
            userPresence = if not v1 then
                Foundation.Enums.UserPresence.None
            else
                if not v1.userPresenceType then
                    Foundation.Enums.UserPresence.None
                else
                    convertToFoundationPresenceEnum(v1.userPresenceType),
            width = if not FFlagShareSheetDesktopReadiness then nil else a1.width,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end