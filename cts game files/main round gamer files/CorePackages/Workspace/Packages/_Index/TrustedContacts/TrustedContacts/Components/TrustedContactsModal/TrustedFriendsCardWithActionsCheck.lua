-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.TrustedFriendsCardWithActionsCheck
-- Decompile time: 7.72 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local useNavigation = require(Parent.Navigation).useNavigation
local TrustedContactsModalContainer = require(script.Parent.TrustedContactsModalContainer)
local useTrustedFriendAction = require(TrustedContacts.TrustedFriendActions.useTrustedFriendAction)
local TFActionsEnum = require(TrustedContacts.TrustedFriendActions.TFActionsEnum)
local Analytics = require(TrustedContacts.Analytics)
local useTCAnalytics = Analytics.useTCAnalytics
local EventNames = Analytics.EventNames
local FFlagTFUpdateAnalytics = require(TrustedContacts.Flags.FFlagTFUpdateAnalytics)
local FFlagTFPassQRCodeSource = require(TrustedContacts.Flags.FFlagTFPassQRCodeSource)

require(TrustedContacts.Common.Types)

return function(a1)
    -- Line: 33
    -- upvalues: useNavigation (val), useTrustedFriendAction (val), FFlagTFPassQRCodeSource (val)
    -- upvalues: FFlagTFUpdateAnalytics (val), useTCAnalytics (val), React (val), EventNames (val), AppPage (val)
    -- upvalues: TFActionsEnum (val), RoactUtils (val), Foundation (val), IconSize (val)
    -- upvalues: TrustedContactsModalContainer (val)
    local u2 = useNavigation()
    local userId = a1.userId
    local v1 = useTrustedFriendAction({
        userId = userId,
        tokens = a1.tokens,
        sentFromQrCode = if not FFlagTFPassQRCodeSource then nil else a1.sentFromQrCode,
    })
    local isLoading = v1.isLoading
    local enum = v1.enum
    local fireAnalyticsEvent = if not FFlagTFUpdateAnalytics then
        nil
    else
        useTCAnalytics({friendId = userId, source = a1.source, tfActionsEnum = enum}).fireAnalyticsEvent
    local useCallback = React.useCallback
    local v2 = {u2, a1.externalNavigation, fireAnalyticsEvent}
    local u36 = useCallback(
        function()
            -- Line: 54
            -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), a1 (val)
            -- upvalues: u2 (val), AppPage (upval)
            if FFlagTFUpdateAnalytics then
                fireAnalyticsEvent(EventNames.TCUpsellAgePrecheckTriggered)
            end

            a1.externalNavigation.openFacialAgeEstimationUpsell({
                onSuccess = function()
                    -- Line: 60
                    -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (upval), EventNames (upval)
                    -- upvalues: u2 (upval), AppPage (upval)
                    if FFlagTFUpdateAnalytics then
                        fireAnalyticsEvent(EventNames.TCUpsellAgePrecheckSucceeded)
                    end

                    u2.replace(
                        AppPage.TrustedFriendsUserModal,
                        {}
                    )
                end,
                onFailure = function()
                    -- Line: 66
                    -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (upval), EventNames (upval)
                    -- upvalues: a1 (upval)
                    if FFlagTFUpdateAnalytics then
                        fireAnalyticsEvent(EventNames.TCUpsellAgePrecheckFailed)
                    end

                    a1.externalNavigation.closeModal()
                end,
            })
        end,
        v2
    )
    local v3 = enum == TFActionsEnum.UnlockTrustedFriendByFAE

    RoactUtils.Hooks.useEffectOnce(
        function() -- Line: 77; upvalues: u36 (val)
            u36()
        end,
        v3
    )

    if v3 then
        return nil
    end

    if isLoading then
        return React.createElement(
            Foundation.View,
            {tag = "position-center-center auto-xy"},
            {
                LoadingIcon = React.createElement(
                    Foundation.Loading,
                    {LayoutOrder = 1, size = IconSize.Large}
                ),
            }
        )
    end

    return React.createElement(
        TrustedContactsModalContainer,
        {
            userId = a1.userId,
            source = a1.source,
            tokens = a1.tokens,
            sentFromQrCode = a1.sentFromQrCode,
            isVerticallyConstrained = a1.isVerticallyConstrained,
            onRequestSent = a1.onRequestSent,
            onRequestAccepted = a1.onRequestAccepted,
            onAcknowledged = a1.onAcknowledged,
            externalNavigation = a1.externalNavigation,
            tfActionsEnum = enum,
        }
    )
end