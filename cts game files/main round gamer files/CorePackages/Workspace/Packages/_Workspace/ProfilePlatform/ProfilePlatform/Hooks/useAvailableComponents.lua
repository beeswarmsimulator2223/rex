-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useAvailableComponents
-- Decompile time: 6.33 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)

require(Parent.SocialCommon)
require(ProfilePlatform.Types.Component)

local Enums = require(ProfilePlatform.Common.Enums)
local getAvailableUserComponents = require(ProfilePlatform.Hooks.getAvailableUserComponents)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local getAvailableContactComponents = require(ProfilePlatform.Hooks.getAvailableContactComponents)
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useAreWebViewsSupported = require(ProfilePlatform.Hooks.useAreWebViewsSupported)
local useIsProfileQrCodeEnabled = require(ProfilePlatform.Hooks.useIsProfileQrCodeEnabled)
local useCanRenderTransferOnProfile = require(ProfilePlatform.Hooks.useCanRenderTransferOnProfile)
local useCanSeeChatTab = require(ProfilePlatform.Hooks.useCanSeeChatTab)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local FFlagProfilePlatformEnableVR = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableVR)
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagLuaProfileWebParity = require(Parent.SharedFlags).FFlagLuaProfileWebParity
local FFlagAddIEMProfilePage = (require(Parent.SharedFlags)).FFlagAddIEMProfilePage

return function()
    -- Line: 24
    -- upvalues: useProfileWrapperContext (val), getDeepValue (val), useAreWebViewsSupported (val)
    -- upvalues: useIsProfileQrCodeEnabled (val), useCanRenderTransferOnProfile (val), useCanSeeChatTab (val)
    -- upvalues: useLocalUserId (val), FFlagLuaProfileWebParity (val), FFlagAddIEMProfilePage (val), Enums (val)
    -- upvalues: React (val), getAvailableUserComponents (val), FFlagProfilePlatformEnableVR (val)
    -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (val), getAvailableCommunityComponents (val)
    -- upvalues: getAvailableContactComponents (val)
    local v1 = useProfileWrapperContext()
    local profileType = v1.profileType
    local u6 = getDeepValue(v1, "sourceInfo.contextualInfoType")
    local u8 = useAreWebViewsSupported()
    local u10 = useIsProfileQrCodeEnabled()
    local u12 = useCanRenderTransferOnProfile()
    local u14 = useCanSeeChatTab()
    local v2 = useLocalUserId()
    local u24 = (tostring(v1.profileId)) == tostring(v2)
    local u36 = FFlagLuaProfileWebParity

    if u36 then
        u36 = FFlagAddIEMProfilePage

        if u36 then
            u36 = (getDeepValue(v1, "sourceInfo.source")) == Enums.Sources.InExperienceProfile
        end
    end

    return (React.useMemo(
        function()
            -- Line: 40
            -- upvalues: profileType (val), Enums (upval), getAvailableUserComponents (upval), u6 (val)
            -- upvalues: FFlagProfilePlatformEnableVR (upval), u8 (val), u10 (val)
            -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (upval), u12 (val), u14 (val), u24 (val)
            -- upvalues: FFlagLuaProfileWebParity (upval), u36 (val), getAvailableCommunityComponents (upval)
            -- upvalues: getAvailableContactComponents (upval)
            local v1

            if profileType ~= Enums.ProfileTypes.User then
                if profileType == Enums.ProfileTypes.Community then
                    return getAvailableCommunityComponents()
                end

                if profileType == Enums.ProfileTypes.Contact then
                    return getAvailableContactComponents()
                end

                return {}
            end

            local v2 = getAvailableUserComponents

            if not FFlagProfilePlatformEnableVR then
                v1 = {
                    canRenderTransferInProfile = if not FFlagProfilePlatformEnableCurrencyTransfer then false else u12,
                    canSeeChatTab = u14,
                    isSelfView = u24,
                }
            else
                v1 = {areWebViewsSupported = u8, isProfileQrCodeEnabled = u10}
                v1.canRenderTransferInProfile = if not FFlagProfilePlatformEnableCurrencyTransfer then
                    false
                else
                    u12
                v1.canSeeChatTab = u14
                v1.isSelfView = u24
            end

            v1.isInExperienceProfile = if not FFlagLuaProfileWebParity then nil else u36

            return v2(u6, v1)
        end,
        if not FFlagProfilePlatformEnableVR then
            {
                profileType,
                u6,
                u8,
                u10,
                u24,
                if not FFlagProfilePlatformEnableCurrencyTransfer then nil else u12,
                u14,
                if not FFlagLuaProfileWebParity then nil else u36,
            }
        else
            {
                profileType,
                u6,
                u24,
                if not FFlagProfilePlatformEnableCurrencyTransfer then nil else u12,
                u14,
                if not FFlagLuaProfileWebParity then nil else u36,
            }
    ))
end