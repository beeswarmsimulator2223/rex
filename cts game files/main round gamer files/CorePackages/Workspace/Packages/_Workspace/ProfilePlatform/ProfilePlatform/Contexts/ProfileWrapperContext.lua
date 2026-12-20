-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.ProfileWrapperContext
-- Decompile time: 3.28 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)

require(Parent.CurrencyTransfers)

local FFlagProfilePlatformEnableStore = require(Parent.SharedFlags).FFlagProfilePlatformEnableStore
local FFlagEnablePlatformProfileContextualMenuOption = (require(Parent.SharedFlags)).FFlagEnablePlatformProfileContextualMenuOption
local FFlagAddIEMProfilePage = require(Parent.SharedFlags).FFlagAddIEMProfilePage
local FFlagProfilePlatformEnableEditAppearanceMenu = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
local FFlagProfilePlatformEditBackgroundMenuItem = require(ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local createContext = React.createContext
local v1 = {
    profileId = "TEST_ID",
    profilePlatformId = if not FFlagEnablePlatformProfileContextualMenuOption then nil else "TEST_PLATFORM_ID",
    profileType = Enums.ProfileTypes.User,
}
local v2 = {
    qRCodePage = function() -- Line: 133
    end,
    previousView = function() -- Line: 134
    end,
    itemDetails = function() -- Line: 135
    end,
}
v2.itemOrBundleDetails = if not FFlagProfilePlatformEnableStore then
    nil
else
    function() -- Line: 136
    end

function v2.preparePurchaseItem() -- Line: 137
end

function v2.shopForMoreEmotes() -- Line: 138
end

function v2.promptR15Upgrade() -- Line: 139
end

v2.catalogSearch = if not FFlagProfilePlatformEnableStore then
    nil
else
    function() -- Line: 140
    end
v2.inspectAvatar = if not FFlagAddIEMProfilePage then
    nil
else
    function() -- Line: 141
    end
v2.editEmotes = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    function() -- Line: 142
    end
v2.switchAvatar = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    function() -- Line: 143
    end
v2.editBackground = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    if not FFlagProfilePlatformEditBackgroundMenuItem then
        nil
    else
        function() -- Line: 146
        end

function v2.editAvatar() -- Line: 148
end

function v2.editUsername() -- Line: 149
end

function v2.openLeaveRobloxAlertUIBlox() -- Line: 150
end

function v2.closeLeaveRobloxAlert() -- Line: 151
end

v2.navigateToTransfer = if not FFlagProfilePlatformEnableCurrencyTransfer then
    nil
else
    function() -- Line: 152
    end
v1.navigateTo = v2
v1.externalAnalytics = {catalogAnalytics = {}}
v1.sourceInfo = {
    isRecommendation = false,
    source = "TEST_SOURCE",
    contextualInfoType = "TEST_CONTEXTUAL_INFO_TYPE",
    friendshipOriginSourceType = "TEST_FRIENDSHIP_ORIGIN_SOURCE_TYPE",
    contextualOverride = {},
}

return createContext(v1)