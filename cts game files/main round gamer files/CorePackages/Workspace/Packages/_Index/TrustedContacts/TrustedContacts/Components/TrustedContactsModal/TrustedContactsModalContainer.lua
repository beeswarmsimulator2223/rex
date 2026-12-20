-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.TrustedContactsModalContainer
-- Decompile time: 9.66 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Sources = require(Parent.SocialLuaAnalytics).Analytics.Enums.Sources
local TrustedConnectionStatus = require(TrustedContacts.Enums).TrustedConnectionStatus
local useModalTexts = require(script.Parent.useModalTexts)
local useModalButtonActions = require(script.Parent.useModalButtonActions)

require(TrustedContacts.TrustedFriendActions.TFActionsEnum)

local Analytics = require(script.Parent.Parent.Parent.Analytics)
local useTCAnalytics = Analytics.useTCAnalytics
local EventNames = Analytics.EventNames
local TrustedContactsModal = require(script.Parent.TrustedContactsModal)
local normalizeTFActionsEnumToModalVariant = require(TrustedContacts.TrustedFriendActions.normalizeTFActionsEnumToModalVariant)
local FFlagTCLearnMoreLink = require(TrustedContacts.Flags.FFlagTCLearnMoreLink)
local FFlagTFUpdateAnalytics = require(TrustedContacts.Flags.FFlagTFUpdateAnalytics)
local FFlagEnableTrustedFriendsWizardVPCPrologue = require(TrustedContacts.Flags.FFlagEnableTrustedFriendsWizardVPCPrologue)
local FFlagLuaAppTrustedContactsVpcUseUfo = require(TrustedContacts.Flags.FFlagLuaAppTrustedContactsVpcUseUfo)

require(TrustedContacts.Common.Types)

local u84 = game:DefineFastString("TrustedConnectionsLearnMoreLink", "https://help.roblox.com/hc/articles/37725513985812")
local u85 = {
    TrustedConnectionStatus.Friends,
    TrustedConnectionStatus.RequestReceived,
    TrustedConnectionStatus.TrustedFriends,
}

return function(a1)
    -- Line: 50
    -- upvalues: React (val), normalizeTFActionsEnumToModalVariant (val), useTCAnalytics (val)
    -- upvalues: FFlagTFUpdateAnalytics (val), EventNames (val), useLocalization (val), FFlagTCLearnMoreLink (val)
    -- upvalues: u85 (val), RoactUtils (val), useModalTexts (val), useModalButtonActions (val), Sources (val)
    -- upvalues: FFlagEnableTrustedFriendsWizardVPCPrologue (val), FFlagLuaAppTrustedContactsVpcUseUfo (val), u84 (val)
    -- upvalues: TrustedContactsModal (val)
    local v1
    local tfActionsEnum = a1.tfActionsEnum
    local v2 = {tfActionsEnum}
    local u10 = React.useMemo(
        function() -- Line: 53; upvalues: tfActionsEnum (ref), normalizeTFActionsEnumToModalVariant (upval)
            if tfActionsEnum then
                return (normalizeTFActionsEnumToModalVariant(tfActionsEnum))
            end

            return nil
        end,
        v2
    )
    local fireAnalyticsEvent = useTCAnalytics({
        friendId = a1.userId,
        modalVariant = u10,
        source = a1.source,
        tfActionsEnum = if not FFlagTFUpdateAnalytics then nil else tfActionsEnum,
    }).fireAnalyticsEvent
    local useCallback = React.useCallback
    local v3 = {fireAnalyticsEvent, a1.externalNavigation}
    local u30 = useCallback(
        function() -- Line: 64; upvalues: fireAnalyticsEvent (val), EventNames (upval), a1 (val)
            fireAnalyticsEvent(EventNames.TCUpsellCloseClicked)
            a1.externalNavigation.closeModal()
        end,
        v3
    )
    local u39 = useLocalization({
        somethingIsWrongToast = "Feature.Toast.NetworkingError.SomethingIsWrong",
        linkCopiedToast = "Feature.Catalog.Toast.LinkCopied",
        learnMoreText = if not FFlagTCLearnMoreLink then nil else "Feature.Friends.LinkText.LearnMore",
    })
    local v4 = {u10, fireAnalyticsEvent}

    React.useEffect(
        function() -- Line: 75; upvalues: u10 (ref), fireAnalyticsEvent (val), EventNames (upval)
            if u10 then
                fireAnalyticsEvent(EventNames.TCUpsellModalSeen)
            end
        end,
        v4
    )

    local useCallback_2 = React.useCallback
    v4 = {u39.somethingIsWrongToast, a1.externalNavigation}
    local u57 = useCallback_2(
        function() -- Line: 81; upvalues: a1 (val), u39 (val)
            a1.externalNavigation.showToast(u39.somethingIsWrongToast)
        end,
        v4
    )
    v4 = u10 and table.find(u85, u10)
    local v5 = not v4

    RoactUtils.Hooks.useEffectOnce(
        function()
            -- Line: 86
            -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), u30 (val)
            -- upvalues: u57 (val)
            if FFlagTFUpdateAnalytics then
                fireAnalyticsEvent(EventNames.TCUpsellInvalidTrustedFriendState)
            end

            u30()
            u57()
        end,
        v5
    )

    v4 = useModalTexts(u10)
    local userId = a1.userId
    local source = a1.source
    local v6 = {
        closeModal = u30,
        onRequestSent = a1.onRequestSent,
        onRequestAccepted = a1.onRequestAccepted,
        onAcknowledged = a1.onAcknowledged,
        sentFromQrCode = a1.sentFromQrCode,
        tokens = a1.tokens,
        showGenericErrorModal = u57,
        isShareLinkSender = a1.modalVariantOverride == Sources.ShareLinkSender,
        showToast = a1.externalNavigation.showToast,
        shareUrl = a1.externalNavigation.shareUrl,
        openAmpWizard = if not FFlagEnableTrustedFriendsWizardVPCPrologue then
            nil
        else
            a1.externalNavigation.openAmpWizard,
        openVpc = if not FFlagLuaAppTrustedContactsVpcUseUfo then nil else a1.externalNavigation.openVpc,
        dismissModal = if not FFlagEnableTrustedFriendsWizardVPCPrologue then
            nil
        else
            a1.externalNavigation.closeModal,
        fireAnalyticsEvent = fireAnalyticsEvent,
    }
    local v7 = useModalButtonActions(userId, source, tfActionsEnum, v6)

    if not FFlagTCLearnMoreLink then
        v1 = nil
    else
        local useCallback_3 = React.useCallback
        local v8 = {fireAnalyticsEvent, a1.externalNavigation}
        v1 = useCallback_3(
            function() -- Line: 118; upvalues: fireAnalyticsEvent (val), EventNames (upval), a1 (val), u84 (upval)
                fireAnalyticsEvent(EventNames.TCUpsellLearnMoreClicked)
                a1.externalNavigation.openWebView(u84, "")
            end,
            v8
        )
    end

    return u10
        and table.find(u85, u10)
            and React.createElement(
                TrustedContactsModal,
                {
                    isVerticallyConstrained = a1.isVerticallyConstrained,
                    userId = a1.userId,
                    source = a1.source,
                    headerText = v4.header,
                    descriptionText = v4.description,
                    modalButtonActions = v7,
                    onCloseModal = u30,
                    learnMoreText = if not FFlagTCLearnMoreLink then nil else u39.learnMoreText,
                    onLearnMoreClick = if not FFlagTCLearnMoreLink then nil else v1,
                }
            )
end