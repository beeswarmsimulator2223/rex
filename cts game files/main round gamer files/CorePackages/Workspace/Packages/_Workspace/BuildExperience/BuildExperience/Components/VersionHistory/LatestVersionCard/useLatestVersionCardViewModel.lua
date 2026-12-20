-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.LatestVersionCard.useLatestVersionCardViewModel
-- Decompile time: 11.82 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydration = require(Parent.DataHydration)
local Localization = require(Parent.Localization)
local Navigation = require(Parent.Navigation)
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local launchPlaytestWithLoadingState = require(Parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local GetPlaytestLoadingStore = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local VersionHistoryUtils = require(script.Parent.Parent.VersionHistoryUtils)

require(script.Parent.LatestVersionCardView)
require(BuildExperience.useGamePermissions)

local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local DataStatus = DataHydration.DataStatus
local useLocalization = Localization.Hooks.useLocalization
local useNavigation = Navigation.useNavigation

return function(a1)
    -- Line: 49
    -- upvalues: PlaceVersionHistory (val), React (val), SignalsReact (val), GetPlaytestLoadingStore (val)
    -- upvalues: useLocalization (val), LocalizationStrings (val), useNavigation (val), sendBuildExperienceEvent (val)
    -- upvalues: FFlagBuildExperienceClickEventIds (val), launchPlaytestWithLoadingState (val)
    -- upvalues: FFlagBuildPublishSheetReturnOnBack (val), VersionHistoryUtils (val), DataStatus (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val)
    -- types: a1: table
    local u3 = PlaceVersionHistory.getPlaceVersionHistoryStore()
    local useMemo = React.useMemo
    local v1 = {a1.placeId, u3}
    local v2 = useMemo(
        function() -- Line: 51; upvalues: u3 (val), a1 (val)
            return u3.getLiveVersion(a1.placeId)
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(v2.data)
    v1 = SignalsReact.useSignalState(v2.status)
    local useEffect = React.useEffect
    local v4 = {a1.placeId, u3}

    useEffect(
        function() -- Line: 58; upvalues: u3 (val), a1 (val)
            u3.fetchLiveVersion(a1.placeId)
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {a1.placeId}
    local v5 = SignalsReact.useSignalState(
        (useCallback(
            function(a1_2) -- Line: 62; upvalues: GetPlaytestLoadingStore (upval), a1 (val)
                return GetPlaytestLoadingStore(a1_2).getIsPlaytestLoadingForPlaceId(a1.placeId)(a1_2)
            end,
            v4
        ))
    )
    v4 = useLocalization({
        playtest = LocalizationStrings.BUILD_MENU_PLAYTEST,
        publish = LocalizationStrings.BUILD_MENU_PUBLISH,
    })
    local u44 = useNavigation()
    local useCallback_2 = React.useCallback
    local v6 = {a1.placeId, a1.universeId, a1.sessionId}
    local v7 = useCallback_2(
        function()
            -- Line: 73
            -- upvalues: sendBuildExperienceEvent (upval), a1 (val), FFlagBuildExperienceClickEventIds (upval)
            -- upvalues: launchPlaytestWithLoadingState (upval)
            sendBuildExperienceEvent(
                "PLAYTEST_CLICK",
                {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    conversationId = if not FFlagBuildExperienceClickEventIds then nil else a1.sessionId,
                },
                {context = "LatestVersionCard"}
            )

            launchPlaytestWithLoadingState(a1.placeId, "LatestVersionCard", true)
        end,
        v6
    )
    local useCallback_3 = React.useCallback
    local v8 = {}
    local placeId = a1.placeId
    local universeId = a1.universeId
    local sessionId = a1.sessionId
    local onClose = a1.onClose
    local onOpenPublish = if not FFlagBuildPublishSheetReturnOnBack then nil else a1.onOpenPublish
    v8[1] = placeId
    v8[2] = universeId
    v8[3] = sessionId
    v8[4] = onClose
    v8[5] = u44
    v8[6] = onOpenPublish
    local v9 = useCallback_3(
        function()
            -- Line: 83
            -- upvalues: FFlagBuildPublishSheetReturnOnBack (upval), a1 (val), sendBuildExperienceEvent (upval)
            -- upvalues: FFlagBuildExperienceClickEventIds (upval), u44 (val)
            if FFlagBuildPublishSheetReturnOnBack and a1.onOpenPublish ~= nil then
                sendBuildExperienceEvent(
                    "PUBLISH_CLICK",
                    {
                        universeId = a1.universeId,
                        placeId = a1.placeId,
                        conversationId = if not FFlagBuildExperienceClickEventIds then nil else a1.sessionId,
                    },
                    {context = "LatestVersionCard"}
                )

                a1.onOpenPublish()

                return
            end

            if u44 == nil then
                return
            end

            sendBuildExperienceEvent(
                "PUBLISH_CLICK",
                {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    conversationId = if not FFlagBuildExperienceClickEventIds then nil else a1.sessionId,
                },
                {context = "LatestVersionCard"}
            )

            if a1.onClose then
                a1.onClose()
            end

            local navigate = u44.navigate
            local v1 = {}
            local target = u44.getParam("target")
                or {universeId = a1.universeId, placeId = a1.placeId}
            v1.target = target

            navigate("BuildPublish", v1)
        end,
        v8
    )
    local entry = a1.entry

    if entry == nil then
        return nil
    end

    local placeVersion = if not v3 then nil else v3.placeVersion
    local v10 = if not placeVersion then nil else VersionHistoryUtils.getVersionNumber(placeVersion)
    local v11 = v1 == DataStatus.NotReady
    local canEdit = not FFlagBuildCheckGamePermissions or a1.permissions.canEdit
    local canPublish = not FFlagBuildCheckGamePermissions or a1.permissions.canPublish
    local v12 = {
        versionLabel = entry.versionLabel,
        title = entry.title,
        description = entry.description,
        playtestText = v4.playtest,
        publishText = v4.publish,
        isPlaytestDisabled = v5 or not canEdit,
    }
    local v13 = v11

    if not v13 then
        v13 = true

        if v10 ~= entry.versionNumber then
            v13 = not canPublish
        end
    end

    v12.isPublishDisabled = v13
    v12.onPlaytestActivated = v7
    v12.onPublishActivated = v9
    v12.layoutOrder = a1.layoutOrder
    v12.testId = a1.testId

    return v12
end