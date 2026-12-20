-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.TrustedConnectionActions
-- Decompile time: 15.56 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local UIBlox = require(Parent.UIBlox)
local SharedFlags = require(Parent.SharedFlags)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local DataHydration = require(Parent.DataHydration)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Images = UIBlox.App.ImageSet.Images
local AppPage = RobloxAppEnums.AppPage
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfilePlatformAddTC = SharedFlags.FFlagProfilePlatformAddTC
local FFlagProfileTFCardUseQrScanContext = SharedFlags.FFlagProfileTFCardUseQrScanContext
local u56 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()
local v1 = {}

v1[Enums.ProfileActions.RemoveTrustedConnection] = function(a1)
    -- Line: 27
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), u56 (val), SetCurrentToastMessage (val)
    -- upvalues: Images (val), refreshProfilePlatformActionInfo (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.RemoveTrustedConnection]}
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 31
        -- upvalues: a1 (val), EventNames (upval), u56 (upval), SetCurrentToastMessage (upval), Images (upval)
        -- upvalues: refreshProfilePlatformActionInfo (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonRemoveTrustedConnection,
            {buttonSurface = a1.buttonSurface}
        )
        return (u56.removeTrustedConnectionRequest(a1.profileId)):andThen(function()
            -- Line: 35
            -- upvalues: a1 (upval), SetCurrentToastMessage (upval), Images (upval)
            -- upvalues: refreshProfilePlatformActionInfo (upval)
            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.trustedConnectionRemovedToast,
                    toastIcon = Images["icons/actions/friends/friendRemove"],
                })
            )
            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end)
    end

    v1.onActivated = v2

    return v1
end

local AddTrustedConnection = Enums.ProfileActions.AddTrustedConnection
v1[AddTrustedConnection] = if not FFlagProfilePlatformAddTC then
    nil
else
    function(a1)
        -- Line: 51
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), Sources (val)
        -- upvalues: refreshProfilePlatformActionInfo (val), FFlagProfileTFCardUseQrScanContext (val), AppPage (val)
        local v1 = {text = a1.localized[Enums.ProfileActions.AddTrustedConnection]}
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 55
            -- upvalues: a1 (val), EventNames (upval), Sources (upval), refreshProfilePlatformActionInfo (upval)
            -- upvalues: FFlagProfileTFCardUseQrScanContext (upval), Enums (upval), AppPage (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.ContextualMenuButtonAddTrustedConnection,
                {buttonSurface = a1.buttonSurface}
            )

            local v1 = {
                userId = a1.profileId,
                source = Sources.ProfilePlatform,
                onRequestSent = function() -- Line: 62; upvalues: a1 (upval), refreshProfilePlatformActionInfo (upval)
                    return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
                end,
            }

            if FFlagProfileTFCardUseQrScanContext
                and a1.profileWrapperContext.sourceInfo.source == Enums.Sources.QrCode then
                v1.sentFromQrCode = true
            end

            a1.navigation.push(
                AppPage.TrustedContactsModal,
                {props = v1}
            )
        end

        v1.onActivated = v2

        return v1
    end
local AddTrustedConnectionViaLink = Enums.ProfileActions.AddTrustedConnectionViaLink
v1[AddTrustedConnectionViaLink] = if not FFlagProfilePlatformAddTC then
    nil
else
    function(a1)
        -- Line: 83
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), Sources (val)
        -- upvalues: refreshProfilePlatformActionInfo (val), FFlagProfileTFCardUseQrScanContext (val), AppPage (val)
        local v1 = {text = a1.localized[Enums.ProfileActions.AddTrustedConnection]}
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 87
            -- upvalues: a1 (val), EventNames (upval), Sources (upval), refreshProfilePlatformActionInfo (upval)
            -- upvalues: FFlagProfileTFCardUseQrScanContext (upval), Enums (upval), AppPage (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.ContextualMenuButtonAddTrustedConnection,
                {
                    buttonSurface = a1.buttonSurface,
                    modalVariantOverride = Sources.ShareLinkSender,
                }
            )

            local v1 = {
                userId = a1.profileId,
                source = Sources.ProfilePlatform,
                modalVariantOverride = Sources.ShareLinkSender,
                onRequestSent = function() -- Line: 96; upvalues: a1 (upval), refreshProfilePlatformActionInfo (upval)
                    return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
                end,
            }

            if FFlagProfileTFCardUseQrScanContext
                and a1.profileWrapperContext.sourceInfo.source == Enums.Sources.QrCode then
                v1.sentFromQrCode = true
            end

            a1.navigation.push(
                AppPage.TrustedContactsModal,
                {props = v1}
            )
        end

        v1.onActivated = v2

        return v1
    end
local AddIncomingTrustedConnection = Enums.ProfileActions.AddIncomingTrustedConnection
v1[AddIncomingTrustedConnection] = if not FFlagProfilePlatformAddTC then
    nil
else
    function(a1)
        -- Line: 117
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), AppPage (val)
        -- upvalues: refreshProfilePlatformActionInfo (val)
        local v1 = {text = a1.localized[Enums.ProfileActions.AddIncomingTrustedConnection]}
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 121
            -- upvalues: a1 (val), EventNames (upval), AppPage (upval), refreshProfilePlatformActionInfo (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.ContextualMenuButtonAddIncomingTrustedConnection,
                {buttonSurface = a1.buttonSurface}
            )

            a1.navigation.push(
                AppPage.TrustedContactsModal,
                {
                    props = {
                        userId = a1.profileId,
                        onRequestAccepted = function() -- Line: 131; upvalues: a1 (upval), refreshProfilePlatformActionInfo (upval)
                            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
                        end,
                    },
                }
            )
        end

        v1.onActivated = v2

        return v1
    end
local PendingTrustedConnection = Enums.ProfileActions.PendingTrustedConnection
v1[PendingTrustedConnection] = if not FFlagProfilePlatformAddTC then
    nil
else
    function(a1) -- Line: 148; upvalues: Enums (val), ProfileTypes (val)
        local v1 = {
            isDisabled = true,
            text = a1.localized[Enums.ProfileActions.AddTrustedConnection],
        }
        local v2 = {}

        v2[ProfileTypes.User] = function() -- Line: 153
        end

        v1.onActivated = v2

        return v1
    end

v1[Enums.ProfileActions.PendingIncomingTrustedConnection] = function(a1)
    -- Line: 159
    -- upvalues: Enums (val), ProfileTypes (val)
    local v1 = {
        isDisabled = true,
        text = a1.localized[Enums.ProfileActions.AddIncomingTrustedConnection],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function() -- Line: 164
    end

    v1.onActivated = v2

    return v1
end

return v1