-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.FramesPlusUpsellBar
-- Decompile time: 0.87 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local PlusSubscribeBanner = require(Parent.AvatarExperienceCommon.PlusSubscribeBanner)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)

return function(a1)
    -- Line: 20
    -- upvalues: useLocalization (val), TextKeys (val), React (val), PlusSubscribeBanner (val)
    -- types: a1: table
    local v1 = useLocalization({unlockBanner = TextKeys.ProfileFramesUnlockBanner, subscribe = TextKeys.Subscribe})
    local createElement = React.createElement
    local v2 = {showPlusIcon = true, testId = "FramesPlusUpsellBar", message = v1.unlockBanner}
    local actionText = a1.actionText or v1.subscribe
    v2.actionText = actionText
    v2.onActivated = a1.onSubscribeActivated
    v2.LayoutOrder = a1.layoutOrder

    return createElement(PlusSubscribeBanner, v2)
end