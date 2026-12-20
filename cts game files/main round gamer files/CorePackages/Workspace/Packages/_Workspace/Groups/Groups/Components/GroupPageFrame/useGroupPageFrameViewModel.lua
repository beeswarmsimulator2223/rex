-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupPageFrame.useGroupPageFrameViewModel
-- Decompile time: 12.35 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local DataHydration = require(Parent.DataHydration)
local Display = require(Parent.Display)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FFlagDataHydrationStaleTime = require(Parent.SharedFlags).FFlagDataHydrationStaleTime
local FFlagGroupCommunitySessionTelemetry = require(Parent.SharedFlags).FFlagGroupCommunitySessionTelemetry
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagSduiGroupTelemetryHandlers = require(Parent.SharedFlags).FFlagSduiGroupTelemetryHandlers
local constants = require(Groups.Common.constants)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local refreshSduiPage = require(Groups.Common.refreshSduiPage)
local fetchSduiPageOnMount = require(Groups.Common.fetchSduiPageOnMount)
local getHeaderEntryIdentifier = require(Groups.Common.getHeaderEntryIdentifier)

require(Groups.Common.Types)

local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
require(script.Parent.GroupPageFrameView)

local useCommunitySession = if not FFlagGroupCommunitySessionTelemetry then
    nil
else
    require(Groups.Hooks.useCommunitySession)
local u101 = Signals.createComputed(function(a1) -- Line: 36; upvalues: Display (val)
    return Display.GetDisplayStore(a1).getDeviceSafePadding(a1).top
end)

return function(a1)
    -- Line: 62
    -- upvalues: useGroupsWrapperContext (val), React (val), getGroupSduiPageConfig (val), SduiSharedUtilities (val)
    -- upvalues: FFlagDataHydrationStaleTime (val), fetchSduiPageOnMount (val), constants (val), refreshSduiPage (val)
    -- upvalues: Promise (val), sidebarChangeCounts (val), Signals (val), DataHydration (val)
    -- upvalues: FFlagGroupCommunitySessionTelemetry (val), useCommunitySession (val), Foundation (val)
    -- upvalues: SignalsReact (val), u101 (val), Responsive (val), FFlagSduiGroupTelemetryHandlers (val)
    -- upvalues: FFlagEnableGroupHeader (val), getHeaderEntryIdentifier (val), Navigation (val)
    -- upvalues: FocusNavigationUtils (val), Display (val)
    -- types: a1: table
    local v1
    local u2 = useGroupsWrapperContext()
    local useMemo = React.useMemo
    local v2 = {u2.userId, a1.groupId}
    local u9 = useMemo(
        function() -- Line: 64; upvalues: getGroupSduiPageConfig (upval), u2 (val), a1 (val)
            return getGroupSduiPageConfig.getGroupSduiPageConfig("header", u2.userId, a1.groupId)
        end,
        v2
    )
    local v3 = {u9}
    local u15 = React.useMemo(
        function() -- Line: 69; upvalues: u9 (val), SduiSharedUtilities (upval)
            if not u9 then
                return nil
            end

            local v1 = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(u9.surfaceKey)
            v1.start("mount")

            return v1
        end,
        v3
    )
    local v4 = {u9, u15}

    React.useEffect(
        function()
            -- Line: 78
            -- upvalues: u9 (val), u15 (val), FFlagDataHydrationStaleTime (upval), fetchSduiPageOnMount (upval)
            -- upvalues: constants (upval), refreshSduiPage (upval)
            if u9 and u15 then
                if FFlagDataHydrationStaleTime then
                    fetchSduiPageOnMount(u9, u15, constants.HEADER_STALE_TIME_SEC)
                    return
                end

                refreshSduiPage(u9, false, u15)
            end
        end,
        v4
    )

    v4 = {u9}
    local u28 = React.useCallback(
        function() -- Line: 93; upvalues: u9 (val), Promise (upval), refreshSduiPage (upval)
            if not u9 then
                return Promise.resolve()
            end

            return refreshSduiPage(u9, true)
        end,
        v4
    )
    local v5 = {u9, u28}

    React.useEffect(
        function() -- Line: 102; upvalues: u9 (val), sidebarChangeCounts (upval), u28 (val)
            if not u9 then
                return nil
            end

            return sidebarChangeCounts.answerMembershipChanges(u9.configKey, u28)
        end,
        v5
    )

    v5 = {u9, u28}
    local u42 = React.useCallback(
        function(a1)
            -- Line: 110
            -- upvalues: u9 (val), Promise (upval), sidebarChangeCounts (upval), u28 (val)
            -- types: a1: number
            if not u9 then
                return Promise.resolve()
            end

            return sidebarChangeCounts.waitForMembershipRefresh(u9.configKey, a1, u28)
        end,
        v5
    )
    local getReturnCount = u2.getReturnCount
    local v6 = {getReturnCount, u28}

    React.useEffect(
        function() -- Line: 120; upvalues: getReturnCount (val), Signals (upval), u28 (val)
            if not getReturnCount then
                return nil
            end

            local u4 = getReturnCount(false)

            return (Signals.createEffect(function(a1)
                -- Line: 125
                -- upvalues: getReturnCount (upval), u4 (ref), u28 (upval)
                local v1 = getReturnCount(a1)

                if v1 ~= u4 then
                    u4 = v1
                    u28()
                end
            end))
        end,
        v6
    )

    v6 = {u9, u28}
    local u57 = React.useCallback(
        function() -- Line: 136; upvalues: u9 (val), SduiSharedUtilities (upval), DataHydration (upval), u28 (val)
            if u9
                and (SduiSharedUtilities.getSduiApiStore().getData(u9.configKey).status(false))
                    == DataHydration.DataStatus.Failed then
                u28()
            end
        end,
        v6
    )
    local v7 = nil

    if FFlagGroupCommunitySessionTelemetry then
        v7 = useCommunitySession({
            groupId = if a1.locationTab ~= constants.OVERVIEW_LOCATION_TAB then nil else a1.groupId,
            source = a1.enterFrom,
            locationTab = a1.locationTab,
        })
    end

    v6 = Foundation.Hooks.useTokens()
    local v8 = a1.includeNavigationHeaderBar == true
    local v9 = SignalsReact.useSignalState(u101)
    local u92 = if not v8 then 0 else v9 + v6.Size.Size_1400
    local v10 = Responsive.usePreferredInput()
    local u109 = nil

    if FFlagSduiGroupTelemetryHandlers then
        local useMemo_3 = React.useMemo
        local v11 = {a1.groupId}
        local v12 = useMemo_3(
            function() -- Line: 169
                return (game:GetService("HttpService")):GenerateGUID(false)
            end,
            v11
        )
        u109 = v7 or v12
    end

    local u113 = React.useRef(nil)
    local useMemo_4 = React.useMemo
    local v13 = {
        u92,
        a1.enterFrom,
        a1.locationTab,
        u109,
        a1.onCloseActivated,
        u57,
        u28,
        u42,
    }
    local v14 = useMemo_4(
        function()
            -- Line: 177
            -- upvalues: u113 (val), u57 (val), a1 (val), u109 (ref), u28 (val), u42 (val), u92 (val)
            return {
                scrollingFrameRef = u113,
                retryFailedHeader = u57,
                onCloseActivated = a1.onCloseActivated,
                enterFrom = a1.enterFrom,
                locationTab = a1.locationTab,
                sessionId = u109,
                refreshHeader = u28,
                waitForMembershipRefresh = u42,
                topOverlayHeight = u92,
            }
        end,
        v13
    )
    local configKey = if not u9 then nil else u9.configKey

    if not FFlagEnableGroupHeader then
        v13 = nil
    else
        v1 = {configKey}
        v13 = React.useMemo(
            function() -- Line: 207; upvalues: Signals (upval), configKey (val), getHeaderEntryIdentifier (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 208
                    -- upvalues: configKey (upval), getHeaderEntryIdentifier (upval)
                    if configKey then
                        return (getHeaderEntryIdentifier(configKey, a1))
                    end

                    return nil
                end)
            end,
            v1
        )
    end

    local v15 = if not v13 then nil else SignalsReact.useSignalState(v13)
    v1 = SduiSharedUtilities.usePageEntrySnackbar(configKey or "")
    local v16 = {configKey}

    React.useEffect(
        function() -- Line: 218; upvalues: configKey (val), SduiSharedUtilities (upval)
            if configKey then
                SduiSharedUtilities.getSduiPageEntrySnackbarStore().hide(configKey)
            end
        end,
        v16
    )

    local v17 = Navigation.useEarlyIsFocused()
    local v18 = FocusNavigationUtils.useLastInputMode()
    v16 = {frameContext = v14}
    local v19 = {
        headerConfigKey = configKey,
        headerIdentifier = v15,
        headerLoadTimer = u15,
        includeNavigationHeaderBar = v8,
    }
    v19.screenTopOffset = if not v8 then 0 else if not Display.shouldUseDeviceSafeInsets then 0 else v9
    v19.statusBarHeight = v9
    v19.topOverlayHeight = u92
    v19.showsBackButton = v8 and v10 ~= Responsive.Input.Directional
    v19.onCloseActivated = a1.onCloseActivated
    v19.scrollingFrameRef = u113
    v19.scrollingEnabled = v18 == "Cursor"
    v19.snackbar = if not v17 then nil else v1.snackbarConfig
    v19.onSnackbarDismissed = v1.onDismiss
    v19.children = a1.children
    v16.view = v19

    return v16
end