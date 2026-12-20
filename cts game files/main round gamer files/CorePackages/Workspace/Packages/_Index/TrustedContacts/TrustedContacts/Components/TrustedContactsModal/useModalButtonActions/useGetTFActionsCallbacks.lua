-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.useModalButtonActions.useGetTFActionsCallbacks
-- Decompile time: 24.13 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataHydration = require(Parent.DataHydration)
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local UserProfiles = require(Parent.UserProfiles)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AmpUpsell = require(Parent.AmpUpsell)
local EventNames = require(TrustedContacts.Analytics).EventNames
local FFlagTCUpdateProfileCTAButton = require(Parent.SharedFlags).FFlagTCUpdateProfileCTAButton
local FFlagTrustedFriendsLinkVPC = require(TrustedContacts.Flags.FFlagTrustedFriendsLinkVPC)
local FFlagTFUpdateAnalytics = require(TrustedContacts.Flags.FFlagTFUpdateAnalytics)
local FFlagEnableTrustedFriendsWizardVPCPrologue = require(TrustedContacts.Flags.FFlagEnableTrustedFriendsWizardVPCPrologue)
local FFlagLuaAppTrustedContactsVpcUseUfo = require(TrustedContacts.Flags.FFlagLuaAppTrustedContactsVpcUseUfo)
local u71 = FFlagEnableTrustedFriendsWizardVPCPrologue

if u71 then
    u71 = AmpUpsell.GetFFlagEnableAmpVPCPrologue()

    if u71 then
        u71 = AmpUpsell.GetFFlagEnableReusableVPCPrologue()

        if u71 then
            u71 = AmpUpsell.GetFFlagEnableAmpWizardVPCNavigationFix()
        end
    end
end

local FStringConnectionGraphCoreAmpNameSpace = require(Parent.SharedFlags).FStringConnectionGraphCoreAmpNameSpace
require(TrustedContacts.Common.Types)

local u86 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()

return function(a1, a2)
    -- Line: 70
    -- upvalues: useNavigation (val), useAppPolicy (val), UserProfiles (val), useLocalization (val), u71 (val)
    -- upvalues: React (val), EventNames (val), FFlagTCUpdateProfileCTAButton (val), Contexts (val)
    -- upvalues: FStringConnectionGraphCoreAmpNameSpace (val), FFlagLuaAppTrustedContactsVpcUseUfo (val), AppPage (val)
    -- upvalues: FFlagTFUpdateAnalytics (val), u86 (val), FFlagTrustedFriendsLinkVPC (val)
    -- types: a1: string, a2: table
    local fireAnalyticsEvent = a2.fireAnalyticsEvent
    local u4 = useNavigation()
    local u7 = useAppPolicy(function(a1) -- Line: 74
        return a1.getShareSheetEnabled()
    end)
    local v1 = ""
    local v2 = UserProfiles.Hooks.useUserProfilesFetch({userIds = {a1}, query = UserProfiles.Queries.userProfilesCombinedNameByUserIds})

    if v2 and v2.data then
        v1 = UserProfiles.Selectors.getCombinedNameFromId(v2.data, a1) or ""
    end

    local u50 = useLocalization({
        linkCopiedToast = "Feature.Catalog.Toast.LinkCopied",
        trustedConnectionRequestSentToast = "Feature.Friends.TrustedFriend.Toast.TrustedFriendRequestSent",
        isATrustedConnectionNowToast = {"Feature.Friends.TrustedFriend.Toast.IsATrustedFriendNow", name = v1},
        ask = if not u71 then nil else "Feature.Friends.Label.Ask",
        askYourParent = if not u71 then nil else "Feature.Friends.Label.AskYourParent",
        vpcRequired = if not u71 then nil else "Feature.Friends.Label.AddFriendVPC",
    })
    local useCallback = React.useCallback
    local v3 = {a2.closeModal, a2.onAcknowledged, fireAnalyticsEvent}
    local v4 = useCallback(
        function() -- Line: 100; upvalues: fireAnalyticsEvent (val), EventNames (upval), a2 (val)
            fireAnalyticsEvent(EventNames.TrustedFriendsModalOkClicked)

            if a2.onAcknowledged then
                a2.onAcknowledged()
            end

            a2.closeModal()
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {}
    local onRequestSent = if not FFlagTCUpdateProfileCTAButton then nil else a2.onRequestSent
    local onRequestAccepted = if not FFlagTCUpdateProfileCTAButton then nil else a2.onRequestAccepted
    local dismissModal = if not u71 then nil else a2.dismissModal
    local openAmpWizard = if not u71 then nil else a2.openAmpWizard
    local openVpc = if not FFlagLuaAppTrustedContactsVpcUseUfo then nil else a2.openVpc
    v5[1] = fireAnalyticsEvent
    v5[2] = u4
    v5[3] = a1
    v5[4] = onRequestSent
    v5[5] = onRequestAccepted
    v5[6] = dismissModal
    v5[7] = openAmpWizard
    v5[8] = if not u71 then nil else u50
    v5[9] = openVpc
    local u166 = useCallback_2(
        function()
            -- Line: 109
            -- upvalues: fireAnalyticsEvent (val), EventNames (upval), FFlagTCUpdateProfileCTAButton (upval), a2 (val)
            -- upvalues: u71 (upval), a1 (val), Contexts (upval), FStringConnectionGraphCoreAmpNameSpace (upval)
            -- upvalues: u50 (val), FFlagLuaAppTrustedContactsVpcUseUfo (upval), u4 (val), AppPage (upval)
            fireAnalyticsEvent(EventNames.TrustedFriendsVPCPrologueOpened)

            local onRequestSent = nil

            if FFlagTCUpdateProfileCTAButton then
                if a2.onRequestSent then
                    onRequestSent = a2.onRequestSent
                elseif a2.onRequestAccepted then
                    onRequestSent = a2.onRequestAccepted
                end
            end

            local dismissModal = a2.dismissModal
            local openAmpWizard = a2.openAmpWizard

            if not u71 then
                u4.replace(
                    AppPage.TrustedFriendsVPCPrologue,
                    {userId = a1, completionCallback = onRequestSent}
                )
            else
                local v1 = {
                    featureName = "TriggerTrustedFriendVPCRecourse",
                    usePrologue = true,
                    completionCallback = function() -- Line: 126; upvalues: onRequestSent (ref)
                        if onRequestSent then
                            onRequestSent()
                        end
                    end,
                    recourseData = {targetUserId = a1},
                    entryPointEventCtx = Contexts.TrustedFriendsVPCPrologue,
                    extraParameters = {{name = "targetUser", type = "UserId", value = a1}},
                    nameSpace = FStringConnectionGraphCoreAmpNameSpace,
                    prologueOptions = {
                        config = {
                            titleText = u50.askYourParent,
                            bodyText = u50.vpcRequired,
                            confirmText = u50.ask,
                        },
                        onConfirm = function() -- Line: 142; upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                            fireAnalyticsEvent(EventNames.TrustedFriendsVPCAskClicked)
                        end,
                        onCancel = function() -- Line: 145; upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                            fireAnalyticsEvent(EventNames.TrustedFriendsVPCCancelClicked)
                        end,
                    },
                }
                dismissModal()

                if not FFlagLuaAppTrustedContactsVpcUseUfo then
                    openAmpWizard(v1)
                else
                    a2.openVpc(v1)
                end
            end
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {u50.isATrustedConnectionNowToast, fireAnalyticsEvent, a2.showToast}
    local u183 = useCallback_3(
        function()
            -- Line: 177
            -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), a2 (val)
            -- upvalues: u50 (val)
            if not FFlagTFUpdateAnalytics then
                fireAnalyticsEvent(EventNames.TCUpsellAcceptTrustedConnectionClicked)
            else
                fireAnalyticsEvent(EventNames.TCUpsellIsATrustedConnectionNowToastShown)
            end

            a2.showToast(u50.isATrustedConnectionNowToast)
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {a2.closeModal, fireAnalyticsEvent}
    v5 = useCallback_4(
        function() -- Line: 192; upvalues: fireAnalyticsEvent (val), EventNames (upval), a2 (val)
            fireAnalyticsEvent(EventNames.TCUpsellCancelClicked)
            a2.closeModal()
        end,
        v7
    )
    local useCallback_5 = React.useCallback
    local v8 = {
        a2.closeModal,
        a2.showGenericErrorModal,
        a2.onRequestSent,
        fireAnalyticsEvent,
        a1,
        u50,
        u7,
        a2.shareUrl,
        a2.showToast,
    }
    v6 = useCallback_5(
        function()
            -- Line: 198
            -- upvalues: fireAnalyticsEvent (val), EventNames (upval), u86 (upval), a1 (val), a2 (val), Contexts (upval)
            -- upvalues: u7 (val), u50 (val)
            fireAnalyticsEvent(EventNames.TCUpsellAddViaLinkClicked)

            ;((((u86.createTrustedFriendLink(a1)):andThen(function(a1)
                -- Line: 201
                -- upvalues: a2 (upval), Contexts (upval)
                a2.shareUrl({url = a1.responseBody.link, context = Contexts.TCUpsellModal})
            end)):andThen(function() -- Line: 207; upvalues: a2 (upval)
                return a2.onRequestSent and a2.onRequestSent()
            end)):andThen(function() -- Line: 210; upvalues: u7 (upval), a2 (upval), u50 (upval)
                if not u7 then
                    a2.showToast(u50.linkCopiedToast)
                end

                a2.closeModal()
            end)):catch(function() -- Line: 216; upvalues: a2 (upval)
                a2.showGenericErrorModal()
                a2.closeModal()
            end)
        end,
        v8
    )
    local v9 = {a2, a1, u183, fireAnalyticsEvent}
    v7 = React.useCallback(
        function()
            -- Line: 234
            -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), u86 (upval)
            -- upvalues: a1 (val), u183 (val), a2 (val)
            if FFlagTFUpdateAnalytics then
                fireAnalyticsEvent(EventNames.TCUpsellAcceptTrustedConnectionClicked)
            end

            ;((((u86.acceptTrustedConnectionRequest(a1)):andThen(function() -- Line: 240; upvalues: u183 (upval)
                u183()
            end)):andThen(function() -- Line: 243; upvalues: a2 (upval)
                return a2.onRequestAccepted and a2.onRequestAccepted()
            end)):andThen(function() -- Line: 246; upvalues: a2 (upval)
                a2.closeModal()
            end)):catch(function() -- Line: 249; upvalues: a2 (upval)
                a2.showGenericErrorModal()
            end)
        end,
        v9
    )
    local v10 = {a2, a1, u183, fireAnalyticsEvent}
    v8 = React.useCallback(
        function()
            -- Line: 254
            -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), u86 (upval)
            -- upvalues: a1 (val), a2 (val), u183 (val), FFlagTCUpdateProfileCTAButton (upval)
            if FFlagTFUpdateAnalytics then
                fireAnalyticsEvent(EventNames.TCUpsellAcceptTrustedConnectionClicked)
            end

            local addTrustedFriendFromLink = u86.addTrustedFriendFromLink
            local tokens = a2.tokens or {}

            ;((((addTrustedFriendFromLink(a1, tokens)):andThen(function() -- Line: 260; upvalues: u183 (upval)
                u183()
            end)):andThen(
                if not FFlagTCUpdateProfileCTAButton then
                    nil
                else
                    function() -- Line: 264; upvalues: a2 (upval)
                        return a2.onRequestAccepted and a2.onRequestAccepted()
                    end
            )):andThen(function() -- Line: 268; upvalues: a2 (upval)
                a2.closeModal()
            end)):catch(function() -- Line: 271; upvalues: a2 (upval)
                a2.showGenericErrorModal()
            end)
        end,
        v10
    )
    local useCallback_8 = React.useCallback
    local v11 = {a2, a1, u50, fireAnalyticsEvent, a2.showToast}
    v9 = useCallback_8(
        function()
            -- Line: 277
            -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), u86 (upval)
            -- upvalues: a1 (val), a2 (val), u50 (val)
            if FFlagTFUpdateAnalytics then
                fireAnalyticsEvent(EventNames.TCUpsellAddTrustedConnectionClicked)
            end

            local sendTrustedConnectionRequest = u86.sendTrustedConnectionRequest
            ;((((sendTrustedConnectionRequest(a1, if not a2.sentFromQrCode then nil else "qr")):andThen(function()
                -- Line: 286
                -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (upval), EventNames (upval), a2 (upval)
                -- upvalues: u50 (upval)
                if not FFlagTFUpdateAnalytics then
                    fireAnalyticsEvent(EventNames.TCUpsellAddTrustedConnectionClicked)
                end

                a2.showToast(u50.trustedConnectionRequestSentToast)
            end)):andThen(function() -- Line: 292; upvalues: a2 (upval)
                return a2.onRequestSent and a2.onRequestSent()
            end)):andThen(function() -- Line: 295; upvalues: a2 (upval)
                a2.closeModal()
            end)):catch(function() -- Line: 298; upvalues: a2 (upval)
                a2.showGenericErrorModal()
            end)
        end,
        v11
    )

    if not FFlagTrustedFriendsLinkVPC then
        v10 = nil
    else
        local useCallback_9 = React.useCallback
        local v12 = {a1, a2.tokens, u166, a2.showGenericErrorModal, fireAnalyticsEvent}
        v10 = useCallback_9(
            function()
                -- Line: 313
                -- upvalues: FFlagTFUpdateAnalytics (upval), fireAnalyticsEvent (val), EventNames (upval), u86 (upval)
                -- upvalues: a1 (val), a2 (val), u166 (val)
                if FFlagTFUpdateAnalytics then
                    fireAnalyticsEvent(EventNames.TCUpsellAcceptTrustedConnectionClicked)
                end

                local addTrustedFriendFromLink = u86.addTrustedFriendFromLink
                local tokens = a2.tokens or {}

                ;((addTrustedFriendFromLink(a1, tokens)):andThen(function() -- Line: 319; upvalues: u166 (upval)
                    u166()
                end)):catch(function() -- Line: 322; upvalues: a2 (upval)
                    a2.showGenericErrorModal()
                end)
            end,
            v12
        )
    end

    return {
        onOkButtonPress = v4,
        onOpenVPCProloguePress = u166,
        onCancelButtonPress = v5,
        onAcceptRequestReceived = v7,
        onAddTrustedFriendFromLink = v8,
        onSendTrustedConnectionRequest = v9,
        onAddViaLinkButtonPress = v6,
        onAddTrustedFriendFromLinkWithVPC = if not FFlagTrustedFriendsLinkVPC then nil else v10,
    }
end