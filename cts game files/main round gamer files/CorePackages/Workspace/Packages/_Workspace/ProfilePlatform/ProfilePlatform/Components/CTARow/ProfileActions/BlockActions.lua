-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.BlockActions
-- Decompile time: 10.55 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Images = UIBlox.App.ImageSet.Images
local AppPage = RobloxAppEnums.AppPage
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local myUserBlockingNetworking = require(ProfilePlatform.Networking.myUserBlockingNetworking)
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local Constants = require(ProfilePlatform.Common.Constants)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfileBlockingModalAboveSplitPane = require(ProfilePlatform.Flags.FFlagProfileBlockingModalAboveSplitPane)
local SplitPane = if not FFlagProfileBlockingModalAboveSplitPane then nil else require(Parent.SplitPane)
local USER_BLOCKING_ERRORS = Constants.USER_BLOCKING_ERRORS

local function isProfileAboveSplitPane() -- Line: 26; upvalues: SplitPane (val)
    return SplitPane.SplitPaneVariant.getProfileRoutePresentation(SplitPane.SplitPaneStore.getStore().getSupportPaneModeIfActive(false)).rendersAboveSplitPane
end

local v1 = {}

v1[Enums.ProfileActions.Block] = function(a1)
    -- Line: 34
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), AppPage (val), SetCurrentToastMessage (val)
    -- upvalues: Images (val), refreshProfilePlatformActionInfo (val), FFlagProfileBlockingModalAboveSplitPane (val)
    -- upvalues: SplitPane (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.Block]}
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 38
        -- upvalues: a1 (val), EventNames (upval), AppPage (upval), SetCurrentToastMessage (upval), Images (upval)
        -- upvalues: refreshProfilePlatformActionInfo (upval), FFlagProfileBlockingModalAboveSplitPane (upval)
        -- upvalues: SplitPane (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonBlock,
            {buttonSurface = a1.buttonSurface}
        )

        a1.navigation.push(
            AppPage.BlockingModal,
            {
                navProps = {
                    userId = a1.profileId,
                    onBlockSuccess = function()
                        -- Line: 45
                        -- upvalues: a1 (upval), SetCurrentToastMessage (upval), Images (upval)
                        -- upvalues: refreshProfilePlatformActionInfo (upval)
                        a1.dispatch(
                            SetCurrentToastMessage({
                                isLocalized = true,
                                toastMessage = a1.localized.userBlockedToast,
                                toastIcon = Images["icons/actions/block"],
                            })
                        )

                        a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
                    end,
                    presentInOverlay = if not FFlagProfileBlockingModalAboveSplitPane then
                        nil
                    else
                        SplitPane.SplitPaneVariant.getProfileRoutePresentation(SplitPane.SplitPaneStore.getStore().getSupportPaneModeIfActive(false)).rendersAboveSplitPane,
                },
            }
        )
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.Unblock] = function(a1)
    -- Line: 68
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), myUserBlockingNetworking (val)
    -- upvalues: refreshProfilePlatformActionInfo (val), USER_BLOCKING_ERRORS (val), SetCurrentToastMessage (val)
    local v1 = {
        variant = ButtonVariant.Standard,
        text = a1.localized[Enums.ProfileActions.Unblock],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 73
        -- upvalues: a1 (val), EventNames (upval), myUserBlockingNetworking (upval)
        -- upvalues: refreshProfilePlatformActionInfo (upval), USER_BLOCKING_ERRORS (upval)
        -- upvalues: SetCurrentToastMessage (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonUnblock,
            {buttonSurface = a1.buttonSurface}
        )
        return ((a1.dispatch(
            (myUserBlockingNetworking.UnblockUserById.API({userId = a1.profileId, currentUserId = a1.localUserId}))
        )):andThen(function() -- Line: 82; upvalues: a1 (upval), refreshProfilePlatformActionInfo (upval)
            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end)):catch(function(a1_2)
            -- Line: 87
            -- upvalues: USER_BLOCKING_ERRORS (upval), a1 (upval), SetCurrentToastMessage (upval)
            if a1_2 ~= nil
                and (tonumber(a1_2.Body)) == USER_BLOCKING_ERRORS.PARENT_BLOCKED_TARGET_USER_ERROR then
                a1.dispatch(
                    SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = a1.localized.unblockTargetParentManagedToast,
                    })
                )
                return
            end

            if a1_2 ~= nil
                and (tonumber(a1_2.Body)) == USER_BLOCKING_ERRORS.UNBLOCK_TARGET_NOT_BLOCKED_ERROR then
                a1.dispatch(
                    SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = a1.localized.unblockTargetNotBlockedToast,
                    })
                )
                return
            end

            if a1_2 ~= nil
                and (tonumber(a1_2.Body)) == USER_BLOCKING_ERRORS.UNBLOCK_TARGET_BLOCKED_ON_PLATFORM then
                a1.dispatch(
                    SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = a1.localized.blockedOnPlatformToast,
                    })
                )
                return
            end

            a1.dispatch(
                SetCurrentToastMessage({isLocalized = true, toastMessage = a1.localized.somethingIsWrongToast})
            )
        end)
    end

    v1.onActivated = v2

    return v1
end

return v1