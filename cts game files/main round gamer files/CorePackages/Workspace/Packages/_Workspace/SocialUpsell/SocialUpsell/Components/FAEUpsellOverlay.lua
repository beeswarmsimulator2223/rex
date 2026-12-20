-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Components.FAEUpsellOverlay
-- Decompile time: 19.66 ms

local assetId
local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local FIntCommsFAELockTimestamp = require(SocialUpsell.Flag.FIntCommsFAELockTimestamp)
local UpsellOverlay = require(SocialUpsell.Components.UpsellOverlay)
local createCommonOverlayProps = require(SocialUpsell.Utils.createCommonOverlayProps)
local startFacialAgeEstimation = require(SocialUpsell.Thunks.startFacialAgeEstimation)
local UpsellEntrySurfaceType = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local UpsellComponent = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local FFlagEnableCountdownBadge = require(SocialUpsell.Flag.FFlagEnableCountdownBadge)
local Assets = FoundationCloudAssets.Assets
local preloadAsset = FoundationCloudAssets.preloadAsset

preloadAsset("pictograms/chat_security")

local v1 = Assets["pictograms/chat_security"]

if not v1 then
    assetId = nil
else
    assetId = v1.assetId

    if not assetId then
        assetId = nil
    end
end

local FFlagAddFriendsPageFAEUpsell = SharedFlags.FFlagAddFriendsPageFAEUpsell
local u78 = nil

if FFlagAddFriendsPageFAEUpsell then
    preloadAsset("pictograms/lock_closed")

    local v2 = Assets["pictograms/lock_closed"]
    u78 = v2 and v2.assetId or nil
end

local useSocialUpsellOverlayController = require(SocialUpsell.Hooks.useSocialUpsellOverlayController)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagEnableAEGIS2CommsFAEUpsell = SharedFlags.FFlagEnableAEGIS2CommsFAEUpsell
local u107 = game:DefineFastFlag("AEGISPhase2ShowImageOnFAEOverlay", false)
local u113 = game:DefineFastFlag("ForceAegisPhase2Modal", false)

return function(a1)
    -- Line: 64
    -- upvalues: useDispatch (val), useSocialUpsellOverlayController (val), useLocalization (val)
    -- upvalues: FFlagAddFriendsPageFAEUpsell (val), FFlagEnableAEGIS2CommsFAEUpsell (val), React (val), u113 (val)
    -- upvalues: UpsellEntrySurfaceType (val), UpsellComponent (val), startFacialAgeEstimation (val)
    -- upvalues: SocialUpsellType (val), FFlagEnableCountdownBadge (val), FIntCommsFAELockTimestamp (val)
    -- upvalues: UpsellOverlay (val), createCommonOverlayProps (val), u78 (ref), u107 (val), assetId (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u4 = useDispatch()
    local u8 = useSocialUpsellOverlayController(u2.isInExperience)
    local u41 = useLocalization({
        ToKeepChattingLetsCheckYourAge = "Feature.FAE.Label.ToKeepChattingLetsCheckYourAge",
        ModalBodyInApp = "Feature.FAE.Label.ModalBodyInApp",
        LetsCheckYourAgeSoYouCanUseChat = "Feature.FAE.Label.LetsCheckYourAgeSoYouCanUseChat",
        ModalBodyInAppV3 = "Feature.FAE.Label.ModalBodyInAppV3",
        YourSafetyMattersLetsCheckYourAge = "Feature.FAE.Label.YourSafetyMattersLetsCheckYourAge",
        YouNeedAnAgeCheckToUseChatThisMakesChatSafer = "Feature.FAE.Label.YouNeedAnAgeCheckToUseChatThisMakesChatSafer",
        Continue = "Feature.FAE.Action.Continue",
        ThisHelpsYouToChatSafelyItOnlyTakesAMoment = "Feature.FAE.Label.ThisHelpsYouToChatSafelyItOnlyTakesAMoment",
        LetsCheckYourAge = "Feature.FAE.Label.LetsCheckYourAge",
        ToAddTrustedFriendDoAgeCheck = "Feature.FAE.Label.ModalBodyTFUnlock",
        ChatWithFriends = if not FFlagAddFriendsPageFAEUpsell then nil else "Feature.FAE.Label.ChatWithFriends",
        GetASecureAgeCheckToUnlockChatAndAddTrustedFriends = if not FFlagAddFriendsPageFAEUpsell then
            nil
        else
            "Feature.FAE.Label.GetASecureAgeCheckToUnlockChatAndAddTrustedFriends",
        Unlock = if not FFlagAddFriendsPageFAEUpsell then nil else "Feature.FAE.Action.Unlock",
        ThisAllowsYouToChatSafelyItOnlyTakesAMoment = if not FFlagEnableAEGIS2CommsFAEUpsell then
            nil
        else
            "Feature.FAE.Label.ThisAllowsYouToChatSafelyItOnlyTakesAMoment",
        UnlockChat = if not FFlagEnableAEGIS2CommsFAEUpsell then nil else "Feature.FAE.Action.UnlockChat",
    })
    local u45 = React.useRef(false)
    local useMemo = React.useMemo
    local v1 = {}
    local isPhase2 = if not FFlagEnableAEGIS2CommsFAEUpsell then nil else u2.isPhase2
    local upsellEntrySurface = u2.upsellEntrySurface
    local upsellEntryComponent = if not FFlagAddFriendsPageFAEUpsell then nil else u2.upsellEntryComponent
    v1[1] = isPhase2
    v1[2] = upsellEntrySurface
    v1[3] = u41
    v1[4] = upsellEntryComponent
    local v2, v3 = useMemo(
        function()
            -- Line: 93
            -- upvalues: FFlagEnableAEGIS2CommsFAEUpsell (upval), u113 (upval), u2 (val), u41 (val)
            -- upvalues: UpsellEntrySurfaceType (upval), UpsellComponent (upval), FFlagAddFriendsPageFAEUpsell (upval)
            if not FFlagEnableAEGIS2CommsFAEUpsell then
                if u2.upsellEntrySurface == UpsellEntrySurfaceType.Homepage
                    and u2.upsellEntryComponent == UpsellComponent.Modal then
                    return u41.YourSafetyMattersLetsCheckYourAge,
                        u41.YouNeedAnAgeCheckToUseChatThisMakesChatSafer
                end

                if u2.upsellEntrySurface == UpsellEntrySurfaceType.NotifPush then
                    return u41.YourSafetyMattersLetsCheckYourAge,
                        u41.YouNeedAnAgeCheckToUseChatThisMakesChatSafer
                end

                if FFlagAddFriendsPageFAEUpsell
                    and u2.upsellEntrySurface == UpsellEntrySurfaceType.AddFriendsPage then
                    return u41.ChatWithFriends, u41.GetASecureAgeCheckToUnlockChatAndAddTrustedFriends
                end

                if u2.upsellEntrySurface ~= UpsellEntrySurfaceType.TrustedFriends
                    and u2.upsellEntrySurface ~= UpsellEntrySurfaceType.TrustedFriendsInExperience then
                    return u41.LetsCheckYourAgeSoYouCanUseChat, u41.ModalBodyInAppV3
                end

                return u41.LetsCheckYourAge, u41.ToAddTrustedFriendDoAgeCheck
            end

            if not u113 and not u2.isPhase2 then
                if u2.upsellEntrySurface == UpsellEntrySurfaceType.Homepage
                    and u2.upsellEntryComponent == UpsellComponent.Modal then
                    return u41.YourSafetyMattersLetsCheckYourAge,
                        u41.YouNeedAnAgeCheckToUseChatThisMakesChatSafer
                end

                if u2.upsellEntrySurface == UpsellEntrySurfaceType.NotifPush then
                    return u41.YourSafetyMattersLetsCheckYourAge,
                        u41.YouNeedAnAgeCheckToUseChatThisMakesChatSafer
                end

                if FFlagAddFriendsPageFAEUpsell
                    and u2.upsellEntrySurface == UpsellEntrySurfaceType.AddFriendsPage then
                    return u41.ChatWithFriends, u41.GetASecureAgeCheckToUnlockChatAndAddTrustedFriends
                end

                if u2.upsellEntrySurface ~= UpsellEntrySurfaceType.TrustedFriends
                    and u2.upsellEntrySurface ~= UpsellEntrySurfaceType.TrustedFriendsInExperience then
                    return u41.LetsCheckYourAgeSoYouCanUseChat, u41.ModalBodyInAppV3
                end

                return u41.LetsCheckYourAge, u41.ToAddTrustedFriendDoAgeCheck
            end

            return u41.LetsCheckYourAgeSoYouCanUseChat, u41.ThisHelpsYouToChatSafelyItOnlyTakesAMoment
        end,
        v1
    )
    local useCallback = React.useCallback
    local v4 = {
        u4,
        u8.closeSocialOverlay,
        u2.upsellEntrySurface,
        u2.entryPointEventCtx,
        u2.onAccept,
        u2.onSuccess,
        u2.onFailure,
        u2.isInExperience,
        u2.shouldIncludeVPC,
    }
    local u106 = useCallback(
        function()
            -- Line: 129
            -- upvalues: u8 (val), u2 (val), FFlagEnableAEGIS2CommsFAEUpsell (upval), u4 (val)
            -- upvalues: startFacialAgeEstimation (upval), SocialUpsellType (upval)
            u8.closeSocialOverlay()

            if u2.onAccept then
                u2.onAccept()
            end

            if game.JobId ~= "" and not FFlagEnableAEGIS2CommsFAEUpsell then
                return
            end

            local entryPointEventCtx = if not u2.shouldIncludeVPC then
                u2.entryPointEventCtx
            else
                u2.entryPointEventCtx
                    or SocialUpsellType.FacialAgeEstimation .. (u2.upsellEntrySurface or "")
            local onSuccess = u2.onSuccess
            local onFailure = u2.onFailure
            local upsellEntrySurface = u2.upsellEntrySurface
            local isInExperience = if not FFlagEnableAEGIS2CommsFAEUpsell then nil else u2.isInExperience

            u4(startFacialAgeEstimation(entryPointEventCtx, onSuccess, onFailure, upsellEntrySurface, isInExperience, u2.shouldIncludeVPC))
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {u2.onDismiss}
    local v6 = useCallback_2(
        function() -- Line: 171; upvalues: u2 (val)
            if u2.onDismiss then
                u2.onDismiss()
            end
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v7 = {u2.countDownBadgeText}
    v4 = useMemo_2(
        function()
            -- Line: 177
            -- upvalues: FFlagEnableCountdownBadge (upval), u2 (val), FIntCommsFAELockTimestamp (upval)
            if FFlagEnableCountdownBadge and u2.countDownBadgeText then
                return {
                    text = u2.countDownBadgeText,
                    deadlineUtcTimestamp = FIntCommsFAELockTimestamp,
                }
            end

            return nil
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    local v8 = {}
    local isPhase2_2 = if not FFlagEnableAEGIS2CommsFAEUpsell then nil else u2.isPhase2
    local isInExperience = u2.isInExperience
    local upsellEntrySurface_2 = if not FFlagAddFriendsPageFAEUpsell then nil else u2.upsellEntrySurface
    v8[1] = isPhase2_2
    v8[2] = isInExperience
    v8[3] = u41
    v8[4] = u106
    v8[5] = upsellEntrySurface_2
    v5 = useMemo_3(
        function()
            -- Line: 187
            -- upvalues: FFlagAddFriendsPageFAEUpsell (upval), u2 (val), UpsellEntrySurfaceType (upval), u41 (val)
            -- upvalues: FFlagEnableAEGIS2CommsFAEUpsell (upval), u113 (upval), u106 (val)
            local Unlock = if not FFlagAddFriendsPageFAEUpsell then
                if not FFlagEnableAEGIS2CommsFAEUpsell then
                    u41.Continue
                else
                    if u113 then
                        if u2.isInExperience then u41.Continue else u41.UnlockChat
                    else
                        if not u2.isPhase2 then
                            u41.Continue
                        else
                            if u2.isInExperience then u41.Continue else u41.UnlockChat
            else
                if u2.upsellEntrySurface ~= UpsellEntrySurfaceType.AddFriendsPage then
                    if not FFlagEnableAEGIS2CommsFAEUpsell then
                        u41.Continue
                    else
                        if u113 then
                            if u2.isInExperience then u41.Continue else u41.UnlockChat
                        else
                            if not u2.isPhase2 then
                                u41.Continue
                            else
                                if u2.isInExperience then u41.Continue else u41.UnlockChat
                else
                    u41.Unlock
            return {text = Unlock, onActivated = u106}
        end,
        v8
    )
    local useEffect = React.useEffect
    local v9 = {u2.onMounted}

    useEffect(
        function() -- Line: 211; upvalues: u45 (val), u2 (val)
            if not u45.current and u2.onMounted then
                u2.onMounted()
            end

            u45.current = true
        end,
        v9
    )

    local createElement = React.createElement
    local v10 = {onClose = v6, countDownBadge = v4, bodyText = v3, title = v2}
    v10.imageId = if not FFlagAddFriendsPageFAEUpsell then
        if not FFlagEnableAEGIS2CommsFAEUpsell then
            assetId
        else
            if u113 then
                if not (if not u107 then u2.isInExperience else false) then assetId else nil
            else
                if not u2.isPhase2 then
                    assetId
                else
                    if not (if not u107 then u2.isInExperience else false) then assetId else nil
    else
        if u2.upsellEntrySurface == UpsellEntrySurfaceType.AddFriendsPage then
            u78
        else
            if not FFlagEnableAEGIS2CommsFAEUpsell then
                assetId
            else
                if u113 then
                    if not (if not u107 then u2.isInExperience else false) then assetId else nil
                else
                    if not u2.isPhase2 then
                        assetId
                    else
                        if not (if not u107 then u2.isInExperience else false) then assetId else nil
    v10.primaryAction = v5
    v10.impressionId = u2.impressionId
    v10.upsellEntryComponent = u2.upsellEntryComponent
    v10.upsellEntrySurface = u2.upsellEntrySurface
    v10.upsellPurpose = SocialUpsellType.FacialAgeEstimation
    v10.containerRef = u2.containerRef

    return createElement(UpsellOverlay, createCommonOverlayProps(v10, u2))
end