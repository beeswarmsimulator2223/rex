-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyJoinDialog.useSquadLobbyJoinDialogViewModel
-- Decompile time: 10.79 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ExperienceService_2 = require(Parent.ExperienceService)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local UserProfiles = require(Parent.UserProfiles)
local useVoiceStatus = require(Parent.CrossExperienceVoice).Hooks.useVoiceStatus
local dependencies = require(Squads.dependencies)
local SquadPartySheetActionEnum = require(Squads.Enums.SquadPartySheetActionEnum)
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadLocationEnum = require(Parent.SquadsCore.Enums).SquadLocationEnum
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId

require(script.Parent.SquadLobbyJoinDialogView)

local SquadLobbyRatingIcon = require(script.Parent.SquadLobbyRatingIcon)
local isPresenceJoinable = require(Squads.Common.isPresenceJoinable)
local FFlagExperienceGuidelinesRatingDisplayStore = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetRatingDisplayByUniverseId = if not FFlagExperienceGuidelinesRatingDisplayStore then
    nil
else
    require(Parent.SocialCommon).Hooks.useGetRatingDisplayByUniverseId
local FFlagSquadLaunchExperienceMobileFix = dependencies.SharedFlags.FFlagSquadLaunchExperienceMobileFix
local FFlagGameJoinRatingContextParams = dependencies.SharedFlags.FFlagGameJoinRatingContextParams
local useLocalization = dependencies.Hooks.useLocalization
local useGetPresenceByUserId = (require(Parent.FriendsCommon)).Hooks.useGetPresenceByUserId
local GameParams = ExperienceService_2.GameParams
local ExperienceService = ExperienceService_2.ExperienceService
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local u110 = {}
u110[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u110[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function nonEmpty(a1) -- Line: 64
    if a1 ~= nil and a1 ~= "" then
        return (tostring(a1))
    end

    return nil
end

return function(a1)
    -- Line: 71
    -- upvalues: React (val), SquadExternalContractContext (val), useVoiceStatus (val)
    -- upvalues: useCurrentSquadParentChannelId (val), useGetPresenceByUserId (val), isPresenceJoinable (val)
    -- upvalues: FFlagGameJoinRatingContextParams (val), FFlagExperienceGuidelinesRatingDisplayStore (val)
    -- upvalues: useGetRatingDisplayByUniverseId (val), UserProfiles (val), useLocalization (val)
    -- upvalues: FFlagSquadLaunchExperienceMobileFix (val), SquadLocationEnum (val), GameParams (val)
    -- upvalues: ExperienceService (val), EventNames (val), SquadPartySheetActionEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u110 (val), useLastInputMode (val), getRbxThumb (val)
    -- upvalues: ThumbnailType (val), ThumbnailSize (val), SquadLobbyRatingIcon (val)
    -- types: a1: table
    local placeId, u66, v1
    local userId = a1.userId
    local onClose = a1.onClose
    local u6 = React.useContext(SquadExternalContractContext)
    local u8 = useVoiceStatus()
    local u11 = useCurrentSquadParentChannelId() or ""
    local v2 = useGetPresenceByUserId(userId)

    if not v2 then
        placeId = nil
    else
        local placeId_2 = v2.placeId
        placeId = if not (if placeId_2 == nil then
            nil
        else
            if placeId_2 ~= "" then tostring(placeId_2) else nil) then
            nil
        else
            v2.placeId
    end

    local u30 = isPresenceJoinable(v2)
    local v3 = v2

    if v3 then
        local rootPlaceId = v2.rootPlaceId
        v3 = if rootPlaceId == nil then
            nil
        else
            if rootPlaceId ~= "" then tostring(rootPlaceId) else nil

        if not v3 then
            local placeId_3 = v2.placeId
            v3 = if placeId_3 == nil then nil else if placeId_3 ~= "" then tostring(placeId_3) else nil
        end
    end

    local v4 = v2

    if v4 then
        local lastLocation = v2.lastLocation
        v4 = if lastLocation == nil then
            nil
        else
            if lastLocation ~= "" then tostring(lastLocation) else nil
    end

    if not FFlagGameJoinRatingContextParams then
        u66 = nil
    else
        u66 = v2

        if u66 then
            local universeId = v2.universeId
            u66 = if universeId == nil then
                nil
            else
                if universeId ~= "" then tostring(universeId) else nil
        end
    end

    if not FFlagExperienceGuidelinesRatingDisplayStore then
        v1 = nil
    else
        local v5 = v2

        if v5 then
            local universeId_2 = v2.universeId
            v5 = if universeId_2 == nil then
                nil
            else
                if universeId_2 ~= "" then tostring(universeId_2) else nil
        end

        v1 = useGetRatingDisplayByUniverseId(v5)
    end

    local fullIconVariant = if type(v1) ~= "table" then nil else v1.fullIconVariant
    local v6 = UserProfiles.Hooks.useUserProfilesFetch({userIds = {userId}, query = UserProfiles.Queries.userProfilesCombinedNameByUserIds})
    local v7 = if not v6.data then
        nil
    else
        UserProfiles.Selectors.getCombinedNameFromId(v6.data, userId)
    local v8 = useLocalization({
        inExperience = "Common.Presence.Label.InExperience",
        isPlaying = "Feature.Friends.Text.IsPlaying",
        join = "Feature.Profile.Action.JoinGame",
        viewProfile = "Feature.Profile.Action.ViewProfile",
    })
    local u129 = React.useRef(false)
    local v9 = {u30, onClose}

    React.useEffect(
        function() -- Line: 109; upvalues: u30 (val), u129 (val), onClose (val)
            if u30 then
                u129.current = true
                return
            end

            if u129.current then
                onClose()
            end
        end,
        v9
    )

    local useCallback = React.useCallback
    v9 = {placeId, onClose, a1.isInExperience, u6.squadLocation, userId, u66}
    local v10 = useCallback(
        function()
            -- Line: 117
            -- upvalues: onClose (val), a1 (val), FFlagSquadLaunchExperienceMobileFix (upval), u6 (val)
            -- upvalues: SquadLocationEnum (upval), GameParams (upval), userId (val), placeId (val), u66 (val)
            -- upvalues: ExperienceService (upval)
            onClose()

            if a1.isInExperience and FFlagSquadLaunchExperienceMobileFix then
                game:Shutdown()
            end

            local v1 = "SquadLobby"

            if u6.squadLocation == SquadLocationEnum.UniversalApp then
                v1 = "SquadLobbyFromUA"
            elseif u6.squadLocation == SquadLocationEnum.InExperience then
                v1 = "SquadLobbyFromInExp"
            end

            local v2 = GameParams.fromUserId(userId, placeId)

            if u66 then
                v2.universeId = u66
            end

            ExperienceService:LaunchExperience(v2, v1, nil)
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v11 = {u6.fireSquadAnalytics, u11, u8, onClose, a1.openViewProfile, userId}
    local v12 = useCallback_2(
        function()
            -- Line: 142
            -- upvalues: u6 (val), EventNames (upval), u11 (val), SquadPartySheetActionEnum (upval), u8 (val)
            -- upvalues: onClose (val), a1 (val), userId (val)
            u6.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u11,
                    actionType = SquadPartySheetActionEnum.ViewProfileButtonClicked,
                    voiceStatus = u8,
                }
            )

            onClose()
            a1.openViewProfile(userId)
        end,
        v11
    )
    local v13 = {onClose}
    v11 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = u110,
        eventHandlers = React.useMemo(
            function()
                -- Line: 159
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 162; upvalues: onClose (upval)
                        onClose()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v13
        ),
    })
    v13 = useLastInputMode() == "Focus"
    local v14 = {userId = tonumber(userId) or 0}
    v14.gameImage = if not v3 then
        nil
    else
        getRbxThumb(ThumbnailType.GameThumbnail, v3, ThumbnailSize.Large)
    v14.playerName = if v7 == nil then nil else if v7 ~= "" then tostring(v7) else nil
    v14.isPlayingText = v8.isPlaying
    v14.experienceName = v4 or v8.inExperience
    v14.joinText = v8.join
    v14.onJoin = v10
    v14.viewProfileText = if not a1.isInExperience then v8.viewProfile else nil
    v14.onViewProfile = if not a1.isInExperience then v12 else nil
    v14.onClose = if not v13 then onClose else nil
    v14.rating = if type(fullIconVariant) ~= "table"
        or type(fullIconVariant.contentId) ~= "string"
            or fullIconVariant.contentId == ""
                or type(fullIconVariant.aspectRatio) ~= "number"
                    or not (0 < fullIconVariant.aspectRatio) then
        nil
    else
        React.createElement(
            SquadLobbyRatingIcon,
            {image = fullIconVariant.contentId, aspectRatio = fullIconVariant.aspectRatio}
        )
    v14.isWideMode = a1.isWideMode
    v14.dialogRef = v11
    v14.testId = ("--social-squad-lobby-join-dialog-%*"):format(userId)

    return v14
end