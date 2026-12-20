-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.VersionHistoryContainer
-- Decompile time: 18.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydration = require(Parent.DataHydration)
local Localization = require(Parent.Localization)
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Time = require(Parent.Time)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local GetAgentRollbackRequestStore = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local GetPlaytestLoadingStore = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local AgentRollbackSnackbar = require(script.Parent.AgentRollbackSnackbar)
local useLatestVersionCardViewModel = require(script.Parent.LatestVersionCard.useLatestVersionCardViewModel)
local useLiveVersionCardViewModel = require(script.Parent.LiveVersionCard.useLiveVersionCardViewModel)
local useNextHistoryPage = require(script.Parent.useNextHistoryPage)
local VersionHistoryBottomSheet = require(script.Parent.VersionHistoryBottomSheet)
local VersionHistoryUtils = require(script.Parent.VersionHistoryUtils)
local useScrollToTopAfterRestore = require(script.Parent.useScrollToTopAfterRestore)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local DataStatus = DataHydration.DataStatus
local DateHelper = Time.DateHelper
local useLocalization = Localization.Hooks.useLocalization

local function formatLocalizedCreatedDate(a1, a2, a3)
    -- Line: 46
    -- upvalues: VersionHistoryUtils (val), LocalizationStrings (val)
    -- types: a1: string?, a2: table
    local v1, v2, v3 = VersionHistoryUtils.getCreatedDateParts(a1)
    assert(a2[v1] ~= nil, (("No localized month found for month %*"):format(v1)))

    return a3:Format(
        LocalizationStrings.VERSION_HISTORY_CREATED_DATE,
        {MONTH = a2[v1], DAY = v2, YEAR = v3}
    )
end

local function formatLocalizedBadge(a1, a2, a3)
    -- Line: 61
    -- upvalues: LocalizationStrings (val), VersionHistoryUtils (val)
    -- types: a2: string?
    if a2 == "published" then
        return a3:Format(LocalizationStrings.VERSION_HISTORY_PUBLISHED)
    end

    if a2 == "previouslyPublished" then
        return a3:Format(LocalizationStrings.VERSION_HISTORY_PREVIOUSLY_PUBLISHED)
    end

    if a2 == "restored" and a1.parentAssetVersionId ~= nil then
        return a3:Format(
            LocalizationStrings.VERSION_HISTORY_RESTORED_BADGE,
            {
                VERSION = VersionHistoryUtils.formatVersionNumber(a1.parentAssetVersionId, a3),
            }
        )
    end

    if a2 == "autosaved" then
        return a3:Format(LocalizationStrings.VERSION_HISTORY_AUTOSAVED)
    end

    return nil
end

local function mapLocalizedVersionToEntry(a1, a2, a3, a4)
    -- Line: 76
    -- upvalues: VersionHistoryUtils (val), LocalizationStrings (val), formatLocalizedCreatedDate (val)
    -- upvalues: formatLocalizedBadge (val)
    -- types: a2: table, a3: string
    local v1 = VersionHistoryUtils.getVersionNumber(a1)
    local title = if a1.title == nil or a1.title == "" then
        a4:Format(
            LocalizationStrings.VERSION_HISTORY_VERSION_TITLE,
            {VERSION = v1}
        )
    else
        a1.title
    local description = if a1.description == nil then
        a3
    else
        if a1.description == "" then a3 else a1.description
    local v2 = formatLocalizedCreatedDate(a1.createdTime, a2, a4)
    local v3 = VersionHistoryUtils.getBadgeKind(a1)

    return {
        id = tostring(v1),
        versionNumber = v1,
        versionLabel = a4:Format(
            LocalizationStrings.VERSION_HISTORY_VERSION_LABEL,
            {
                VERSION = VersionHistoryUtils.formatVersionNumber(v1, a4),
                CREATED_DATE = v2,
            }
        ),
        title = title,
        description = description,
        noteTitle = a1.title,
        noteDescription = a1.description,
        badgeText = formatLocalizedBadge(a1, v3, a4),
        isAutosaved = v3 == "autosaved",
        createdTime = a1.createdTime,
    }
end

local function mapLocalizedHistoryToEntries(a1, a2, a3, a4)
    -- Line: 111
    -- upvalues: mapLocalizedVersionToEntry (val)
    -- types: a2: table, a3: string
    if a1 ~= nil and a1.placeVersions ~= nil then
        local v1 = {}

        for i, j in a1.placeVersions do
            table.insert(v1, (mapLocalizedVersionToEntry(j, a2, a3, a4)))
        end

        return v1
    end

    return {}
end

local function getStatusText(a1, a2)
    -- Line: 131
    -- upvalues: DataStatus (val), LocalizationStrings (val)
    -- types: a1: string, a2: table
    if a1 == DataStatus.NotReady then
        return LocalizationStrings.VERSION_HISTORY_LOADING
    end

    if a1 == DataStatus.Failed then
        return LocalizationStrings.VERSION_HISTORY_LOAD_FAILED
    end

    if #a2 == 0 then
        return LocalizationStrings.VERSION_HISTORY_EMPTY
    end

    return nil
end

local function localizeStatusText(a1, a2, a3, a4)
    -- Line: 143
    -- upvalues: LocalizationStrings (val)
    -- types: a1: string?, a2: string, a3: string, a4: string
    if a1 == LocalizationStrings.VERSION_HISTORY_LOADING then
        return a2
    end

    if a1 == LocalizationStrings.VERSION_HISTORY_LOAD_FAILED then
        return a3
    end

    if a1 == LocalizationStrings.VERSION_HISTORY_EMPTY then
        return a4
    end

    return a1
end

local function useAgentRollbackRestore(a1, a2, a3)
    -- Line: 154
    -- upvalues: React (val), GetAgentRollbackRequestStore (val), SignalsReact (val)
    -- types: a1: table, a2: string, a3: boolean
    local v1, u7 = React.useState(nil)
    local u11 = React.useRef(false)
    local u14 = GetAgentRollbackRequestStore(false)
    local u17 = u14.getIsPendingForPlaceId(a1.placeId)
    local v2 = SignalsReact.useSignalState(u17)

    React.useEffect(
        function() -- Line: 161; upvalues: u11 (val)
            u11.current = true
            return function() -- Line: 163; upvalues: u11 (upval)
                u11.current = false
            end
        end,
        {}
    )

    local v3 = React.useCallback(
        function() -- Line: 168; upvalues: u7 (val)
            u7(nil)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v4 = {a3, u17, u14, a1.universeId, a1.placeId, a2}

    return {
        clearError = v3,
        errorText = v1,
        isPending = v2,
        onRestore = useCallback_2(
            function(a1_2)
                -- Line: 172
                -- upvalues: u17 (val), a3 (val), u7 (val), u14 (val), a1 (val), u11 (val), a2 (val)
                if not u17(false) and not a3 then
                    u7(nil)

                    local v1 = u14.request(
                        {universeId = a1.universeId, placeId = a1.placeId},
                        {
                            versionNumber = a1_2.versionNumber,
                            noteTitle = a1_2.noteTitle,
                            noteDescription = a1_2.noteDescription,
                        }
                    )
                    v1:catch(function() -- Line: 186; upvalues: u11 (upval), u7 (upval), a2 (upval)
                        if u11.current then
                            u7(a2)
                        end
                    end)

                    return v1
                end
            end,
            v4
        ),
    }
end

return function(a1)
    -- Line: 211
    -- upvalues: useLocalization (val), DateHelper (val), LocalizationStrings (val), React (val), Localization (val)
    -- upvalues: PlaceVersionHistory (val), SignalsReact (val), useNextHistoryPage (val)
    -- upvalues: useScrollToTopAfterRestore (val), GetPlaytestLoadingStore (val), useLiveVersionCardViewModel (val)
    -- upvalues: useAgentRollbackRestore (val), mapLocalizedHistoryToEntries (val), FFlagBuildCheckGamePermissions (val)
    -- upvalues: useGamePermissions (val), useLatestVersionCardViewModel (val), FFlagBuildPublishSheetReturnOnBack (val)
    -- upvalues: DataStatus (val), VersionHistoryBottomSheet (val), AgentRollbackSnackbar (val)
    -- types: a1: table
    local u4 = useLocalization(DateHelper.MonthsLocalizationKeys)
    local v1 = useLocalization({
        empty = LocalizationStrings.VERSION_HISTORY_EMPTY,
        fallbackDescription = LocalizationStrings.VERSION_HISTORY_FALLBACK_DESCRIPTION,
        loadFailed = LocalizationStrings.VERSION_HISTORY_LOAD_FAILED,
        loading = LocalizationStrings.VERSION_HISTORY_LOADING,
        restoreFailed = LocalizationStrings.VERSION_HISTORY_RESTORE_FAILED,
    })
    local u22 = React.useContext(Localization.LocalizationRoactContext)
    local restoreFailed = v1.restoreFailed
    local fallbackDescription = v1.fallbackDescription
    local useMemo = React.useMemo
    local v2 = {a1.store}
    local u30 = useMemo(
        function() -- Line: 223; upvalues: a1 (val), PlaceVersionHistory (upval)
            return a1.store or PlaceVersionHistory.getPlaceVersionHistoryStore()
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v3 = {u30, a1.placeId}
    local v4 = useMemo_2(
        function() -- Line: 226; upvalues: u30 (val), a1 (val)
            return u30.fetchHistory(a1.placeId)
        end,
        v3
    )
    local u41 = SignalsReact.useSignalState(v4.data)
    v3 = SignalsReact.useSignalState(v4.status)
    local v5 = useNextHistoryPage(u30, a1.placeId, u41)
    local v6 = useScrollToTopAfterRestore()
    local useCallback = React.useCallback
    local v7 = {a1.placeId}
    local v8 = SignalsReact.useSignalState(
        (useCallback(
            function(a1_2) -- Line: 233; upvalues: GetPlaytestLoadingStore (upval), a1 (val)
                return GetPlaytestLoadingStore(a1_2).getAgentStatusForPlaceId(a1.placeId)(a1_2)
                    == "Loading"
            end,
            v7
        ))
    )
    v7 = useLiveVersionCardViewModel({
        placeId = a1.placeId,
        universeId = a1.universeId,
        sessionId = a1.sessionId,
        testId = if not a1.testId then nil else ("%*-live-version-card"):format(a1.testId),
    })
    local v9 = useAgentRollbackRestore(a1, restoreFailed, v8)
    local useMemo_3 = React.useMemo
    local v10 = {u41, u4, fallbackDescription, u22, v1[Localization.RobloxLocaleIdKey]}
    local v11 = useMemo_3(
        function()
            -- Line: 246
            -- upvalues: mapLocalizedHistoryToEntries (upval), u41 (val), u4 (val), fallbackDescription (val), u22 (val)
            return (mapLocalizedHistoryToEntries(u41, u4, fallbackDescription, u22))
        end,
        v10
    )
    local v12 = if not FFlagBuildCheckGamePermissions then
        nil
    else
        useGamePermissions({universeId = a1.universeId})
    local canEditOnBuild = not FFlagBuildCheckGamePermissions or v12.canEditOnBuild
    local v13 = useLatestVersionCardViewModel({
        layoutOrder = 0,
        entry = v11[1],
        placeId = a1.placeId,
        universeId = a1.universeId,
        sessionId = a1.sessionId,
        onClose = a1.onClose,
        onOpenPublish = if not FFlagBuildPublishSheetReturnOnBack then nil else a1.onOpenPublish,
        permissions = v12,
        testId = if not a1.testId then nil else ("%*-latest-version-card"):format(a1.testId),
    })
    local VERSION_HISTORY_LOADING = if v3 ~= DataStatus.NotReady then
        if v3 ~= DataStatus.Failed then
            if #v11 ~= 0 then nil else LocalizationStrings.VERSION_HISTORY_EMPTY
        else
            LocalizationStrings.VERSION_HISTORY_LOAD_FAILED
    else
        LocalizationStrings.VERSION_HISTORY_LOADING
    local loading = v1.loading
    local loadFailed = v1.loadFailed
    local empty = v1.empty
    local v14 = if VERSION_HISTORY_LOADING ~= LocalizationStrings.VERSION_HISTORY_LOADING then
        if VERSION_HISTORY_LOADING ~= LocalizationStrings.VERSION_HISTORY_LOAD_FAILED then
            if VERSION_HISTORY_LOADING ~= LocalizationStrings.VERSION_HISTORY_EMPTY then
                VERSION_HISTORY_LOADING
            else
                empty
        else
            loadFailed
    else
        loading
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v15 = {}
    local createElement_2 = React.createElement
    local v16 = {isOpen = a1.isOpen, entries = v11, statusText = v14}
    local isPending = v9.isPending or v8 or not canEditOnBuild
    v16.isRestoreDisabled = isPending
    v16.onClose = a1.onClose
    v16.onRestore = v9.onRestore
    v16.onRestoreStarted = a1.onAgentRollbackStarted
    v16.scrollingFrameRef = v6.scrollingFrameRef
    v16.onEndReached = v5
    v16.testId = a1.testId
    v16.liveVersion = v7
    v16.latestVersion = v13
    v15.BottomSheet = createElement_2(VersionHistoryBottomSheet, v16)
    v15.RestoreErrorSnackbar = if v9.errorText == nil then
        nil
    else
        React.createElement(
            AgentRollbackSnackbar,
            {title = v9.errorText, onClose = v9.clearError}
        )

    return createElement(Fragment, nil, v15)
end