-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlatformLeaderboardView
-- Decompile time: 31.53 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Players = game:GetService("Players")
local React = require(Parent_2.React)
local CoreGuiCommon = require(Parent_2.CoreGuiCommon)
local Signals = require(Parent_2.Signals)
local SignalsReact = require(Parent_2.SignalsReact)
local Foundation = require(Parent_2.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ScrollView = Foundation.ScrollView
local useTokens = Foundation.Hooks.useTokens
local Constants = require(Parent.Common.Constants)
local useGamepadStickScroll = CoreGuiCommon.Hooks.useGamepadStickScroll
local useReportPanelContentHeight = require(Parent.Hooks.useReportPanelContentHeight)
local usePlatformLeaderboard = require(Parent.Hooks.usePlatformLeaderboard)
local PlatformEntryView = require(Parent.Components.Presentation.PlatformEntryView)
local EmptyAndErrorStates = require(Parent.Components.Presentation.EmptyAndErrorStates)
local resolveDisplayName = require(Parent.Common.resolveDisplayName)
local getPeopleHeaderLabel = require(Parent.Common.getPeopleHeaderLabel)
local FFlagPlayerListLocalizeGameText = require(Parent.Flags.FFlagPlayerListLocalizeGameText)
local FFlagPlayerListReskin = require(Parent.Flags.FFlagPlayerListReskin)
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local LoadingState = EmptyAndErrorStates.LoadingState
local EmptyFriendsState = EmptyAndErrorStates.EmptyFriendsState
local ServiceUnavailableState = EmptyAndErrorStates.ServiceUnavailableState
local u78 = nil

local function getLeaderboardViewChangeTelemetry() -- Line: 35; upvalues: u78 (ref), Parent (val)
    if u78 == nil then
        u78 = require(Parent.Common.LeaderboardViewChangeTelemetry)
    end

    return u78
end

local u82 = Signals.createSignal(nil)
local u85 = Signals.createSignal(nil)
local u91 = (require(Parent_2.CoreScriptsRoactCommon)).Utilities.createSignalMap()

local function formatRelativeTimeLegacy(a1, a2) -- Line: 58; types: a1: number?, a2: number
    if a1 == nil then
        return "Unable to load"
    end

    return (("Last updated %* min ago"):format((math.max(0, (math.floor((a2 - a1) / 60))))))
end

return (React.memo(function(a1)
    -- Line: 75
    -- upvalues: usePlatformLeaderboard (val), useTokens (val), Constants (val), useReportPanelContentHeight (val)
    -- upvalues: React (val), useGamepadStickScroll (val), u91 (val), u82 (val), u85 (val), SignalsReact (val)
    -- upvalues: Signals (val), FFlagPlayerListLocalizeGameText (val), useLocalization (val)
    -- upvalues: FFlagPlayerListReskin (val), u78 (ref), Parent (val), Players (val), resolveDisplayName (val)
    -- upvalues: getPeopleHeaderLabel (val), ServiceUnavailableState (val), LoadingState (val), EmptyFriendsState (val)
    -- upvalues: PlatformEntryView (val), ScrollView (val), View (val), Text (val)
    -- types: a1: table
    local footerUnableToLoad, v1, v2
    local tab = a1.tab
    local v3 = tab == "Friends"
    local u7 = a1.legacyPanelBackgroundColor ~= nil
    local u9 = usePlatformLeaderboard()
    local Scale = useTokens().Config.UI.Scale
    local v4 = Constants.PLATFORM_ROW_HEIGHT * Scale
    local v5 = Constants.PLATFORM_HEADER_HEIGHT * Scale
    local v6 = Constants.PLATFORM_FOOTER_HEIGHT * Scale
    local v7 = Constants.PLATFORM_RANK_WIDTH * Scale
    local v8 = Constants.PLATFORM_SCORE_WIDTH * Scale
    local u33 = useReportPanelContentHeight(v5 + v4 + v6)
    local u37 = React.useRef(nil)
    local v9 = {u33}
    local v10 = React.useCallback(
        function(a1) -- Line: 96; upvalues: u37 (val), u33 (val); types: a1: userdata?
            u37.current = a1
            u33(a1)
        end,
        v9
    )

    useGamepadStickScroll({
        actionName = "RbxPlayerListReskinGamepadStickScroll",
        scrollingFrameRef = u37,
        enabled = not u7,
    })

    local friendsEntries = if not u9 then
        u91
    else
        if not v3 then u9.globalEntries else u9.friendsEntries
    local getFriendsLastRefreshedAt = if not u9 then
        u82
    else
        if not v3 then u9.getGlobalLastRefreshedAt else u9.getFriendsLastRefreshedAt
    local getUserFriendScore = if not u9 then
        u82
    else
        if not v3 then u9.getUserScore else u9.getUserFriendScore
    local getUserFriendRank = if not u9 then
        u82
    else
        if not v3 then u9.getUserRank else u9.getUserFriendRank
    local getUnit = if not u9 then u85 else u9.getUnit
    local loading, loading_2 = React.useState("loading")
    local v11, u81 = React.useState(0)
    local u85_2 = React.useRef(false)
    local v12 = SignalsReact.useSignalState(friendsEntries.getAllData)
    local v13 = {getFriendsLastRefreshedAt}
    local u108 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 129; upvalues: Signals (upval), getFriendsLastRefreshedAt (val)
                return Signals.createComputed(function(a1) -- Line: 130; upvalues: getFriendsLastRefreshedAt (upval)
                    return getFriendsLastRefreshedAt(a1) ~= nil
                end)
            end,
            v13
        ))
    )
    v13 = 0

    for k in pairs(v12) do
        v13 = v13 + 1
    end

    local rankHeader = nil

    if not FFlagPlayerListLocalizeGameText then
        local u162 = SignalsReact.useSignalBinding(getFriendsLastRefreshedAt)
        local u167, u168 = React.useBinding(os.time())

        React.useEffect(
            function() -- Line: 180; upvalues: u168 (val)
                local schedule
                local u0 = nil

                function schedule() -- Line: 182; upvalues: u0 (ref), u168 (upval), schedule (val)
                    u0 = task.delay(
                        300,
                        function() -- Line: 183; upvalues: u168 (upval), schedule (upval)
                            u168(os.time())
                            schedule()
                        end
                    )
                end

                u0 = task.delay(
                    300,
                    function() -- Line: 183; upvalues: u168 (upval), schedule (val)
                        u168(os.time())
                        schedule()
                    end
                )

                return function() -- Line: 189; upvalues: u0 (ref)
                    if u0 then
                        task.cancel(u0)

                        u0 = nil
                    end
                end
            end,
            {}
        )

        v2 = {u162, u167}
        footerUnableToLoad = React.useMemo(
            function() -- Line: 196; upvalues: React (upval), u162 (val), u167 (val)
                return React.joinBindings({lastRefreshedAt = u162, tick = u167}):map(function(a1) -- Line: 200
                    local lastRefreshedAt = a1.lastRefreshedAt
                    local v1 = os.time()

                    if lastRefreshedAt == nil then
                        return "Unable to load"
                    end

                    return (("Last updated %* min ago"):format((math.max(0, (math.floor((v1 - lastRefreshedAt) / 60))))))
                end)
            end,
            v2
        )
    else
        local u133
        local v14 = SignalsReact.useSignalState(getFriendsLastRefreshedAt)
        _, u133 = React.useState(0)

        React.useEffect(
            function() -- Line: 147; upvalues: u133 (val)
                local schedule
                local u0 = nil

                function schedule() -- Line: 149; upvalues: u0 (ref), u133 (upval), schedule (val)
                    u0 = task.delay(
                        300,
                        function() -- Line: 150; upvalues: u133 (upval), schedule (upval)
                            u133(function(a1) -- Line: 151
                                return a1 + 1
                            end)

                            schedule()
                        end
                    )
                end

                u0 = task.delay(
                    300,
                    function() -- Line: 150; upvalues: u133 (upval), schedule (val)
                        u133(function(a1) -- Line: 151
                            return a1 + 1
                        end)

                        schedule()
                    end
                )

                return function() -- Line: 158; upvalues: u0 (ref)
                    if u0 then
                        task.cancel(u0)

                        u0 = nil
                    end
                end
            end,
            {}
        )

        v1 = useLocalization({
            rankHeader = "InGame.PlayerList.RankHeader",
            footerUnableToLoad = "InGame.PlayerList.FooterUnableToLoad",
            footerLastUpdated = {
                "InGame.PlayerList.FooterLastUpdated",
                minutes = if v14 ~= nil then
                    math.max(0, (math.floor(((os.time()) - v14) / 60)))
                else
                    0,
            },
        })
        rankHeader = v1.rankHeader
        footerUnableToLoad = if v14 ~= nil then v1.footerLastUpdated else v1.footerUnableToLoad
    end

    local v15 = {u9, tab}
    React.useEffect(
        function() -- Line: 206; upvalues: u9 (val), tab (val)
            if u9 then
                u9:fireTabOpened(tab)
            end

            return function() -- Line: 210; upvalues: u9 (upval), tab (upval)
                if u9 then
                    u9:fireTabClosed(tab)
                end
            end
        end,
        v15
    )

    v15 = {u9, tab, u108, v11}
    React.useEffect(
        function() -- Line: 217; upvalues: u85_2 (val), loading_2 (val), u108 (val)
            u85_2.current = false
            loading_2("loading")

            if u108 then
                return function() -- Line: 221; upvalues: u85_2 (upval)
                    u85_2.current = true
                end
            end

            local u10 = task.delay(
                30,
                function() -- Line: 225; upvalues: u85_2 (upval), loading_2 (upval)
                    if not u85_2.current then
                        loading_2("error")
                    end
                end
            )

            return function() -- Line: 230; upvalues: u85_2 (upval), u10 (val)
                u85_2.current = true
                task.cancel(u10)
            end
        end,
        v15
    )

    if FFlagPlayerListReskin then
        v15 = {loading, u7}
        React.useEffect(
            function() -- Line: 240; upvalues: u7 (val), loading (val), u78 (upval), Parent (upval), tab (val)
                if not u7 and loading == "error" then
                    if u78 == nil then
                        u78 = require(Parent.Common.LeaderboardViewChangeTelemetry)
                    end

                    u78.logLoadError(string.lower(tab))
                end
            end,
            v15
        )
    end

    local LocalPlayer = Players.LocalPlayer
    local v16 = {LocalPlayer}
    local v17 = React.useMemo(
        function() -- Line: 249; upvalues: LocalPlayer (val), resolveDisplayName (upval)
            if LocalPlayer then
                return (resolveDisplayName(LocalPlayer))
            end

            return nil
        end,
        v16
    )
    v15 = SignalsReact.useSignalState(getUnit)
    v16 = getPeopleHeaderLabel()
    local v18 = {u9, tab, u7}
    v1 = React.useCallback(
        function()
            -- Line: 257
            -- upvalues: FFlagPlayerListReskin (upval), u7 (val), u78 (upval), Parent (upval), tab (val), u9 (val)
            -- upvalues: loading_2 (val), u81 (val)
            if FFlagPlayerListReskin and not u7 then
                if u78 == nil then
                    u78 = require(Parent.Common.LeaderboardViewChangeTelemetry)
                end

                u78.logRetryError(string.lower(tab))
            end

            if u9 then
                u9:fireTabClosed(tab)
                u9:fireTabOpened(tab)
            end

            loading_2("loading")

            u81(function(a1) -- Line: 266
                return a1 + 1
            end)
        end,
        v18
    )

    if u9 ~= nil and u108 then
        local v19

        if v3 and v13 == 0 then
            return React.createElement(
                EmptyFriendsState,
                {layoutOrder = a1.layoutOrder, useLegacyPanelStyling = u7}
            )
        end

        v2 = {}

        for k2, v in pairs(v12) do
            v19 = ("Row_%*"):format(k2)
            v2[v19] = (React.createElement(
                PlatformEntryView,
                {
                    isViewer = false,
                    showDivider = true,
                    scoreGetter = v.getScore,
                    rankGetter = v.getRank,
                    displayName = v.displayName,
                    rowHeight = v4,
                    rankWidth = v7,
                    scoreWidth = v8,
                }
            ))
        end

        return React.createElement(
            View,
            {tag = "col fill size-full-0", LayoutOrder = a1.layoutOrder},
            {
                ColumnHeader = if not u7 then
                    React.createElement(
                        View,
                        {
                            tag = "size-full-0 bg-surface-100",
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 0, v5),
                        },
                        {
                            Header = React.createElement(
                                PlatformEntryView,
                                {
                                    isHeader = true,
                                    scoreLabel = v15,
                                    peopleHeaderText = v16,
                                    rankHeaderText = rankHeader,
                                    rowHeight = v5,
                                    rankWidth = v7,
                                    scoreWidth = v8,
                                }
                            ),
                        }
                    )
                else
                    React.createElement(
                        "Frame",
                        {
                            Name = "LegacyPlatformColumnHeader",
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, v5),
                        },
                        {
                            Header = React.createElement(
                                PlatformEntryView,
                                {
                                    isHeader = true,
                                    scoreLabel = v15,
                                    peopleHeaderText = v16,
                                    rankHeaderText = rankHeader,
                                    rowHeight = v5,
                                    rankWidth = v7,
                                    scoreWidth = v8,
                                }
                            ),
                        }
                    ),
                PinnedViewer = React.createElement(
                    PlatformEntryView,
                    {
                        isViewer = true,
                        layoutOrder = 3,
                        scoreGetter = getUserFriendScore,
                        rankGetter = getUserFriendRank,
                        displayName = v17,
                        highlightViewerRow = not u7,
                        rowHeight = v4,
                        rankWidth = v7,
                        scoreWidth = v8,
                    }
                ),
                RowList = React.createElement(
                    View,
                    {tag = "col fill size-full-0", LayoutOrder = 5},
                    {
                        Rows = React.createElement(
                            ScrollView,
                            {
                                tag = "fill size-full-0",
                                layout = {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                },
                                scroll = {
                                    AutomaticCanvasSize = if u7 then Enum.AutomaticSize.Y else nil,
                                    ScrollingDirection = Enum.ScrollingDirection.Y,
                                },
                                scrollingFrameRef = if u7 then nil else v10,
                                selection = Constants.NOT_SELECTABLE,
                            },
                            v2
                        ),
                    }
                ),
                Footer = if not u7 then
                    React.createElement(
                        View,
                        {
                            tag = "row align-x-right align-y-center size-full-0 padding-x-medium padding-y-xsmall stroke-standard stroke-default bg-surface-100",
                            LayoutOrder = 6,
                            Size = UDim2.new(1, 0, 0, v6),
                        },
                        {
                            FooterText = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-caption-small text-align-x-right content-muted",
                                    Text = footerUnableToLoad,
                                }
                            ),
                        }
                    )
                else
                    React.createElement(
                        "Frame",
                        {
                            Name = "LegacyPlatformFooter",
                            LayoutOrder = 6,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, v6),
                        },
                        {
                            FooterInner = React.createElement(
                                View,
                                {
                                    tag = "row align-x-right align-y-center size-full padding-x-medium padding-y-xsmall",
                                    Size = UDim2.fromScale(1, 1),
                                },
                                {
                                    FooterText = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-caption-small text-align-x-right content-muted",
                                            Text = footerUnableToLoad,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
            }
        )
    end

    if loading == "error" then
        return React.createElement(
            ServiceUnavailableState,
            {onRetry = v1, layoutOrder = a1.layoutOrder, useLegacyPanelStyling = u7}
        )
    end

    return React.createElement(
        LoadingState,
        {layoutOrder = a1.layoutOrder, useLegacyPanelStyling = u7}
    )
end))