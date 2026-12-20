-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.isPageAvailable
-- Decompile time: 2.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local isPlacementInExperience = (require(AppChat.Contexts.ChatPlacementContext)).isPlacementInExperience
local FFlagAppChatOnConsoles = (require(Parent.SharedFlags)).FFlagAppChatOnConsoles
local FFlagAppChatHidePrivacySettingsWithoutWebView = require(AppChat.Flags.FFlagAppChatHidePrivacySettingsWithoutWebView)
local u22 = {
    [EnumScreens.AddFriends] = true,
    [EnumScreens.PrivacySettings] = true,
    [EnumScreens.GameDetail] = true,
    [EnumScreens.ViewUserProfile] = true,
    [EnumScreens.Groups] = true,
}
local u33 = {
    [EnumScreens.Groups] = true,
    [EnumScreens.PrivacySettings] = FFlagAppChatHidePrivacySettingsWithoutWebView,
}

return function(a1, a2, a3)
    -- Line: 24
    -- upvalues: isPlacementInExperience (val), u22 (val), FFlagAppChatOnConsoles (val), u33 (val)
    -- types: a1: string, a3: boolean?
    if isPlacementInExperience(a2) and u22[a1] then
        return false
    end

    if FFlagAppChatOnConsoles and a3 == false and u33[a1] then
        return false
    end

    return true
end