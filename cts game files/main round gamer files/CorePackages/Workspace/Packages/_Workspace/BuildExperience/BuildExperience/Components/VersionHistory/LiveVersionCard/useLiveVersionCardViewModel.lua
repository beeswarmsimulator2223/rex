-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.LiveVersionCard.useLiveVersionCardViewModel
-- Decompile time: 11.75 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)
local GameGetVotesStore = require(Parent.DataHydration.GameGetVotesStore)
local Localization = require(Parent.Localization)
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Time = require(Parent.Time)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local launchExperience = require(Parent.BuildExperiencePlaytestLaunch.launchExperience)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local VersionHistoryUtils = require(script.Parent.Parent.VersionHistoryUtils)

require(script.Parent.LiveVersionCardView)

local DateHelper = Time.DateHelper
local useAbbreviatedNumberLocalization = Localization.Hooks.useAbbreviatedNumberLocalization
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 37
    -- upvalues: PlaceVersionHistory (val), React (val), SignalsReact (val), GameGetGameInfoStore (val)
    -- upvalues: GameGetVotesStore (val), VersionHistoryUtils (val), useLocalization (val), DateHelper (val)
    -- upvalues: LocalizationStrings (val), useAbbreviatedNumberLocalization (val), sendBuildExperienceEvent (val)
    -- upvalues: FFlagBuildExperienceClickEventIds (val), launchExperience (val)
    -- types: a1: table
    local v1, v2
    local u3 = PlaceVersionHistory.getPlaceVersionHistoryStore()
    local useMemo = React.useMemo
    local v3 = {a1.placeId, u3}
    local v4 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 39; upvalues: u3 (val), a1 (val)
                return u3.getLiveVersion(a1.placeId)
            end,
            v3
        )).data
    )
    local useEffect = React.useEffect
    local v5 = {a1.placeId, u3}

    useEffect(
        function() -- Line: 44; upvalues: u3 (val), a1 (val)
            u3.fetchLiveVersion(a1.placeId)
        end,
        v5
    )

    local u26 = if a1.universeId == nil then
        nil
    else
        if a1.universeId ~= 0 then tostring(a1.universeId) else nil
    v5 = SignalsReact.useSignalState(function(a1) -- Line: 51; upvalues: GameGetGameInfoStore (upval), u26 (val)
        local v1 = GameGetGameInfoStore(a1)

        if u26 == nil then
            return nil
        end

        return (v1.getAndFetchGameInfo(u26).data(a1))
    end)
    local v6 = SignalsReact.useSignalState(function(a1) -- Line: 56; upvalues: GameGetGameInfoStore (upval), u26 (val)
        local v1 = GameGetGameInfoStore(a1)
        local v2 = false

        if u26 ~= nil then
            v2 = v1.getAndFetchGameInfo(u26).status(a1) == "NotReady"
        end

        return v2
    end)
    local v7 = SignalsReact.useSignalState(function(a1) -- Line: 63; upvalues: GameGetVotesStore (upval), u26 (val)
        local v1 = GameGetVotesStore(a1)

        if u26 == nil then
            return nil
        end

        return (v1.getAndFetchVote(u26).data(a1))
    end)
    local v8 = SignalsReact.useSignalState(function(a1) -- Line: 68; upvalues: GameGetVotesStore (upval), u26 (val)
        local v1 = GameGetVotesStore(a1)
        local v2 = false

        if u26 ~= nil then
            v2 = v1.getAndFetchVote(u26).status(a1) == "NotReady"
        end

        return v2
    end)
    local placeVersion = if not v4 then nil else v4.placeVersion
    local v9 = if not placeVersion then 0 else VersionHistoryUtils.getVersionNumber(placeVersion)
    local v10 = 1
    local v11 = 0
    local v12 = ""

    if placeVersion then
        local v13
        v13, v1, v2 = VersionHistoryUtils.getCreatedDateParts(placeVersion.createdTime)
        v10 = v13
        v11 = v1
        v12 = v2
    end

    v1 = useLocalization({
        createdDate = {
            LocalizationStrings.LIVE_VERSION_CARD_CREATED_DATE,
            MONTH = (useLocalization(DateHelper.MonthsLocalizationKeys))[v10],
            DAY = v11,
            YEAR = v12,
        },
        fallbackDescription = LocalizationStrings.LIVE_VERSION_CARD_FALLBACK_DESCRIPTION,
        play = LocalizationStrings.LIVE_VERSION_CARD_PLAY,
        versionNumber = {
            if not (v9 < 10) then
                LocalizationStrings.LIVE_VERSION_CARD_VERSION_COMPACT
            else
                LocalizationStrings.LIVE_VERSION_CARD_VERSION_PADDED,
            VERSION_NUMBER = v9,
        },
        versionTitle = {LocalizationStrings.LIVE_VERSION_CARD_VERSION_TITLE, VERSION = v9},
    })
    v2 = useLocalization({
        versionLabel = {
            LocalizationStrings.VERSION_HISTORY_VERSION_LABEL,
            VERSION = v1.versionNumber,
            CREATED_DATE = v1.createdDate,
        },
    })
    local v14 = useAbbreviatedNumberLocalization(if not v7 then nil else v7.upVotes)
    local v15 = useAbbreviatedNumberLocalization(if not v5 then nil else v5.totalVisits)
    local useCallback = React.useCallback
    local v16 = {a1.placeId, a1.universeId, a1.sessionId, a1.onPlayActivated}
    local v17 = useCallback(
        function()
            -- Line: 113
            -- upvalues: sendBuildExperienceEvent (upval), a1 (val), FFlagBuildExperienceClickEventIds (upval)
            -- upvalues: launchExperience (upval)
            sendBuildExperienceEvent(
                "PLAYTEST_CLICK",
                {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    conversationId = if not FFlagBuildExperienceClickEventIds then nil else a1.sessionId,
                },
                {context = "LiveVersionCard"}
            )

            launchExperience(a1.placeId, "LiveVersionCard")

            if a1.onPlayActivated then
                a1.onPlayActivated()
            end
        end,
        v16
    )

    if placeVersion == nil then
        return nil
    end

    local v18 = {versionLabel = v2.versionLabel}
    local title = if placeVersion.title == nil then
        v1.versionTitle
    else
        if placeVersion.title == "" then v1.versionTitle else placeVersion.title
    v18.title = title
    local description = if placeVersion.description == nil then
        v1.fallbackDescription
    else
        if placeVersion.description == "" then
            v1.fallbackDescription
        else
            placeVersion.description
    v18.description = description
    v18.totalUpVotes = v14
    v18.totalVisits = v15
    v18.isTotalUpVotesLoading = v8
    v18.isTotalVisitsLoading = v6
    v18.playText = v1.play
    v18.isPlayDisabled = a1.isPlayDisabled
    v18.onPlayActivated = v17
    v18.layoutOrder = a1.layoutOrder
    v18.testId = a1.testId

    return v18
end