-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedFriendsModalEntry.useExternalNavigationSetUp
-- Decompile time: 13.67 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local AmpUpsell = require(Parent.AmpUpsell)
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local GetFFlagEnableAmpWizardVPCNavigationFix = AmpUpsell.GetFFlagEnableAmpWizardVPCNavigationFix
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SocialUpsell = require(Parent.SocialUpsell)
local useSocialUpsellOverlayController = SocialUpsell.Hooks.useSocialUpsellOverlayController
local SocialUpsellType = SocialUpsell.Enums.SocialUpsellType
local UpsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local UpsellComponent = SocialUpsell.Analytics.Enum.UpsellComponent
local u71 = game:DefineFastFlag("TCOpenAmpInGame", false)
local FFlagEnableTrustedFriendsWizardVPCPrologue = require(TrustedContacts.Flags.FFlagEnableTrustedFriendsWizardVPCPrologue)
local FFlagLuaAppTrustedContactsVpcUseUfo = require(TrustedContacts.Flags.FFlagLuaAppTrustedContactsVpcUseUfo)

require(TrustedContacts.Common.Types)

local u85 = {Cancel = true, Back = true, Close = true, Acknowledge = true}
local u86 = {Error = true, RateLimited = true, Failure = true}

local function useOpenVpc(a1)
    -- Line: 52
    -- upvalues: AmpUpsell (val), useLocalization (val), React (val), FFlagEnableTrustedFriendsWizardVPCPrologue (val)
    -- upvalues: u71 (val), GetFFlagEnableAmpWizardVPCNavigationFix (val), u86 (val), u85 (val)
    -- types: a1: function
    local u3 = AmpUpsell.useVpcLauncher()
    local somethingIsWrong = useLocalization({somethingIsWrong = "Feature.Toast.NetworkingError.SomethingIsWrong"}).somethingIsWrong

    return React.useCallback(
        function(a1_2)
            -- Line: 58
            -- upvalues: u3 (val), FFlagEnableTrustedFriendsWizardVPCPrologue (upval), u71 (upval)
            -- upvalues: GetFFlagEnableAmpWizardVPCNavigationFix (upval), u86 (upval), a1 (val), somethingIsWrong (val)
            -- upvalues: u85 (upval)
            u3({
                request = {
                    requestType = "AddTrustedConnection",
                    requestDetails = {targetUserId = a1_2.recourseData.targetUserId},
                },
                legacy = {
                    featureName = a1_2.featureName,
                    nameSpace = a1_2.nameSpace,
                    recourseData = a1_2.recourseData,
                    extraParameters = a1_2.extraParameters,
                    entryPointEventCtx = a1_2.entryPointEventCtx,
                    completionCallback = a1_2.completionCallback,
                    usePrologue = if not FFlagEnableTrustedFriendsWizardVPCPrologue then nil else a1_2.usePrologue,
                    prologueOptions = if not FFlagEnableTrustedFriendsWizardVPCPrologue then nil else a1_2.prologueOptions,
                },
                legacyUseStandalone = u71,
                popBeforeLegacyCompletion = not u71 and not GetFFlagEnableAmpWizardVPCNavigationFix(),
                onComplete = function(a1_3)
                    -- Line: 76
                    -- upvalues: u86 (upval), a1 (upval), somethingIsWrong (upval), u85 (upval), a1_2 (val)
                    local v1 = a1_3.outcome or ""

                    if a1_3.reason == "Error" then
                        a1(somethingIsWrong)
                        return
                    end

                    if a1_3.reason == "Completed" and u86[v1] then
                        a1(somethingIsWrong)
                        return
                    end

                    if a1_3.reason == "Completed" and not u85[v1] then
                        a1_2.completionCallback(nil, nil)
                    end
                end,
            })
        end,
        {u3, a1, somethingIsWrong}
    )
end

return function(a1)
    -- Line: 95
    -- upvalues: useDispatch (val), useSocialUpsellOverlayController (val), React (val), NotificationModalsManager (val)
    -- upvalues: useOpenWebView (val), u71 (val), GetFFlagEnableAmpWizardVPCNavigationFix (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val)
    -- upvalues: FFlagEnableTrustedFriendsWizardVPCPrologue (val), InExpAmpWizardController (val)
    -- upvalues: OpenAmpWizardContainer (val), default (val), UpsellEntrySurfaceType (val), SocialUpsellType (val)
    -- upvalues: UpsellComponent (val), FFlagLuaAppTrustedContactsVpcUseUfo (val), useOpenVpc (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u8 = game.GameId ~= 0
    local u13 = useSocialUpsellOverlayController(u8)
    local v1 = React.useCallback(
        function(a1) -- Line: 102; upvalues: NotificationModalsManager (upval); types: a1: string
            NotificationModalsManager.SetUIBloxToast({sequenceNumber = DateTime.now().UnixTimestamp, toastTitle = a1})
        end,
        {}
    )
    local v2 = useOpenWebView()
    local v3 = {u2}
    local v4 = React.useCallback(
        function(a1)
            -- Line: 111
            -- upvalues: u71 (upval), GetFFlagEnableAmpWizardVPCNavigationFix (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateBack (upval)
            -- upvalues: FFlagEnableTrustedFriendsWizardVPCPrologue (upval), InExpAmpWizardController (upval)
            -- upvalues: OpenAmpWizardContainer (upval)
            local function v1(a1_2, a2)
                -- Line: 112
                -- upvalues: u71 (upval), GetFFlagEnableAmpWizardVPCNavigationFix (upval)
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (upval)
                -- upvalues: NavigateBack (upval), a1 (val)
                if not u71 and not GetFFlagEnableAmpWizardVPCNavigationFix() then
                    if not FFlagSignalsNavP3Dispatch then
                        u2(NavigateBack(true))
                    else
                        NavigationCommands.back(true)
                    end
                end

                a1.completionCallback(a1_2, a2)
            end

            if FFlagEnableTrustedFriendsWizardVPCPrologue then
                if u71 then
                    InExpAmpWizardController.OpenAmpWizardContainerInExp(a1.featureName, v1, a1.recourseData, a1.entryPointEventCtx, a1.extraParameters, a1.nameSpace, nil, nil, nil, a1.usePrologue, a1.prologueOptions)
                    return
                end

                u2(OpenAmpWizardContainer(a1.featureName, v1, a1.recourseData, a1.entryPointEventCtx, a1.extraParameters, a1.nameSpace, nil, nil, nil, a1.usePrologue, a1.prologueOptions))

                return
            end

            if u71 then
                InExpAmpWizardController.OpenAmpWizardContainerInExp(a1.featureName, v1, a1.recourseData, a1.entryPointEventCtx, a1.extraParameters, a1.nameSpace)
                return
            end

            u2(OpenAmpWizardContainer(a1.featureName, v1, a1.recourseData, a1.entryPointEventCtx, a1.extraParameters, a1.nameSpace))
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1, a1.navigation}
    local u35 = useCallback_3(
        function() -- Line: 177; upvalues: a1 (val)
            if a1.onClosed then
                a1.onClosed()
                return
            end

            if a1.navigation then
                a1.navigation.pop()
            end
        end,
        v5
    )
    v3 = React.useCallback(
        function(a1) -- Line: 185; upvalues: default (upval)
            default:shareUrl(a1)
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v6 = {u35, u8, u13.openSocialOverlay}
    v5 = useCallback_5(
        function(a1)
            -- Line: 189
            -- upvalues: u8 (ref), UpsellEntrySurfaceType (upval), u13 (ref), SocialUpsellType (upval)
            -- upvalues: UpsellComponent (upval), u35 (val)
            local TrustedFriendsInExperience = if not u8 then
                UpsellEntrySurfaceType.TrustedFriends
            else
                UpsellEntrySurfaceType.TrustedFriendsInExperience
            u13.openSocialOverlay(
                SocialUpsellType.FacialAgeEstimation,
                {
                    shouldIncludeVPC = true,
                    upsellEntrySurface = TrustedFriendsInExperience,
                    upsellEntryComponent = UpsellComponent.Modal,
                    entryPointEventCtx = SocialUpsellType.FacialAgeEstimation .. TrustedFriendsInExperience,
                    onSuccess = a1 and a1.onSuccess,
                    onFailure = a1 and a1.onFailure,
                    onAccept = a1 and a1.onAccept,
                    onDismiss = u35,
                }
            )
        end,
        v6
    )

    return {
        closeModal = u35,
        openAmpWizard = v4,
        openVpc = if not FFlagLuaAppTrustedContactsVpcUseUfo then nil else useOpenVpc(v1),
        openFacialAgeEstimationUpsell = v5,
        showToast = v1,
        openWebView = v2,
        shareUrl = v3,
    }
end