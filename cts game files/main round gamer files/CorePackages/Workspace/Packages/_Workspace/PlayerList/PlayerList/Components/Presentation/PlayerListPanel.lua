-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlayerListPanel
-- Decompile time: 66.23 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local ReactOtter = require(Parent.ReactOtter)
local createSignalMap = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap

require(Parent.LeaderboardStore)

local View = Foundation.View
local ScrollView = Foundation.ScrollView
local useTokens = Foundation.Hooks.useTokens
local PanelContentHeightStore = require(Parent_2.Common.PanelContentHeightStore)
local useReportPanelContentHeight = require(Parent_2.Hooks.useReportPanelContentHeight)
local usePreferredBackgroundStyle = require(Parent_2.Hooks.usePreferredBackgroundStyle)
local useLeaderboardStore = require(Parent_2.Hooks.useLeaderboardStore)
local usePanelLayout = require(Parent_2.Hooks.usePanelLayout)
local usePlatformLeaderboard = require(Parent_2.Hooks.usePlatformLeaderboard)
local useSlideOpenCloseAnimation_2 = require(Parent_2.Hooks.useSlideOpenCloseAnimation)
local useSlideOpenCloseAnimation = useSlideOpenCloseAnimation_2.useSlideOpenCloseAnimation
local PANEL_SLIDE_CONFIG = useSlideOpenCloseAnimation_2.PANEL_SLIDE_CONFIG
local PANEL_ZOOM_CONFIG = useSlideOpenCloseAnimation_2.PANEL_ZOOM_CONFIG
local MOBILE_ZOOM_SPRING = useSlideOpenCloseAnimation_2.MOBILE_ZOOM_SPRING
local MENU_ZOOM_CLOSED_SCALE = useSlideOpenCloseAnimation_2.MENU_ZOOM_CLOSED_SCALE
local PANEL_RECESS_SCALE = useSlideOpenCloseAnimation_2.PANEL_RECESS_SCALE
local PANEL_RECESS_TRANSPARENCY = useSlideOpenCloseAnimation_2.PANEL_RECESS_TRANSPARENCY
local computeStatColumns = require(Parent_2.Common.computeStatColumns)
local PlayerListVisibilityStore = require(Parent_2.Common.PlayerListVisibilityStore)
local PlayerContextualMenuStore = require(Parent_2.Common.PlayerContextualMenuStore)
local toggleContextMenu = PlayerContextualMenuStore.toggleContextMenu
local Constants = require(Parent_2.Common.Constants)
local PanelHeader = require(Parent_2.Components.Presentation.PanelHeader)
local ColumnHeaderRow = require(Parent_2.Components.Presentation.ColumnHeaderRow)
local TeamListView = require(Parent_2.Components.Presentation.TeamListView)
local ConsoleFocusScrollView = require(Parent_2.Components.Presentation.ConsoleFocusScrollView)
local EntryView = require(Parent_2.Components.Presentation.EntryView)
local TabbedLeaderboardBody = require(Parent_2.Components.Presentation.TabbedLeaderboardBody)
local FFlagPlayerListReskin = require(Parent_2.Flags.FFlagPlayerListReskin)
local FallbackSignals = require(Parent_2.Common.FallbackSignals)
local u123 = createSignalMap()
local u125 = createSignalMap()

local function wrapWithSlide(a1, a2, a3, a4)
    -- Line: 63
    -- upvalues: React (val), View (val)
    -- types: a3: number, a4: number
    if a2 == nil then
        return a1
    end

    return React.createElement(
        View,
        {Size = UDim2.fromOffset(a3, a4)},
        {
            SlideOffset = React.createElement(
                View,
                {tag = "size-full", Position = a2},
                {PanelContent = a1}
            ),
        }
    )
end

local function createZoomDecorations(a1, a2, a3) -- Line: 85; upvalues: React (val)
    if a1 == nil then
        return nil
    end

    local v1 = {
        UIScale = React.createElement(
            "UIScale",
            {Scale = a1}
        ),
    }

    if a2 ~= nil then
        v1.UIStroke = React.createElement(
            "UIStroke",
            {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = a3.Color.Stroke.Default.Color3,
                Transparency = a2,
                Thickness = a3.Stroke.Standard,
            }
        )
    end

    return v1
end

local function renderWithSlideAndZoomDecorations(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 109
    -- upvalues: Cryo (val), wrapWithSlide (val), React (val)
    -- types: a2: table, a3: table, a5: number, a6: number, a7: table?
    return wrapWithSlide(React.createElement(a1, a2, if a7 == nil then a3 else Cryo.Dictionary.join(a3, a7)), a4, a5, a6)
end

local function PlayerListPanelContent(a1)
    -- Line: 141
    -- upvalues: useLeaderboardStore (val), u123 (val), u125 (val), SignalsReact (val), FFlagPlayerListReskin (val)
    -- upvalues: usePlatformLeaderboard (val), FallbackSignals (val), usePanelLayout (val), useTokens (val)
    -- upvalues: usePreferredBackgroundStyle (val), PlayerListVisibilityStore (val), React (val)
    -- upvalues: PlayerContextualMenuStore (val), toggleContextMenu (val), ReactOtter (val), MOBILE_ZOOM_SPRING (val)
    -- upvalues: MENU_ZOOM_CLOSED_SCALE (val), PANEL_RECESS_SCALE (val), PANEL_RECESS_TRANSPARENCY (val)
    -- upvalues: createZoomDecorations (val), useReportPanelContentHeight (val), PanelContentHeightStore (val)
    -- upvalues: computeStatColumns (val), Constants (val), ConsoleFocusScrollView (val), TeamListView (val)
    -- upvalues: ScrollView (val), EntryView (val), ColumnHeaderRow (val), PanelHeader (val), Foundation (val)
    -- upvalues: View (val), renderWithSlideAndZoomDecorations (val), TabbedLeaderboardBody (val)
    -- types: a1: table
    local v1, v2, v3
    local u3 = a1.isSmallTouchDevice == true
    local title = a1.title
    local platformLeaderboardOverride = a1.platformLeaderboardOverride
    local v4 = useLeaderboardStore()
    local localPlayerOverride = a1.localPlayerOverride or game:GetService("Players").LocalPlayer
    local u23 = if not v4 then u125 else v4.getGameStatsList()
    local v5 = SignalsReact.useSignalState((if not v4 then u123 else v4.getTeamList()).getAllData)
    local v6 = SignalsReact.useSignalState(u23.getAllData)
    local v7 = u23.getCount(false)
    local v8 = if not FFlagPlayerListReskin then
        nil
    else
        platformLeaderboardOverride or usePlatformLeaderboard()
    local getHasActiveLeaderboard = if not v8 then
        FallbackSignals.getHasActiveLeaderboard
    else
        v8.getHasActiveLeaderboard
    local u389 = usePanelLayout(u3, v7, if not FFlagPlayerListReskin then false else SignalsReact.useSignalState(getHasActiveLeaderboard))
    local u74 = useTokens()
    local u437 = usePreferredBackgroundStyle(u74.Color.OverMedia.OverMedia_200)
    local v9 = SignalsReact.useSignalState(PlayerListVisibilityStore.getEffectiveVisible)
    local v10 = React.useCallback(
        function() -- Line: 186; upvalues: PlayerListVisibilityStore (upval), PlayerContextualMenuStore (upval)
            if not PlayerListVisibilityStore.getEffectiveVisible(false) then
                return
            end

            PlayerContextualMenuStore.closeContextMenu()
            PlayerListVisibilityStore.setVisible(false)
        end,
        {}
    )
    local v11 = if not v9 then nil else toggleContextMenu
    local u98 = SignalsReact.useSignalState(PlayerContextualMenuStore.getMenuData) ~= nil
    local u102, u103 = ReactOtter.useAnimatedBinding(0)
    local v12 = {u98, u3}

    React.useEffect(
        function()
            -- Line: 203
            -- upvalues: u3 (val), u103 (val), ReactOtter (upval), u98 (val), MOBILE_ZOOM_SPRING (upval)
            if not u3 then
                return
            end

            local v1 = if not u98 then 0 else 1
            u103(ReactOtter.spring(v1, MOBILE_ZOOM_SPRING))
        end,
        v12
    )

    local openCloseOffset = a1.openCloseOffset
    local u125_2 = u3

    if u125_2 then
        u125_2 = openCloseOffset ~= nil
    end

    local v13 = {u125_2, openCloseOffset, u102}
    v12 = React.useMemo(
        function()
            -- Line: 211
            -- upvalues: u125_2 (val), openCloseOffset (val), React (upval), u102 (val), MENU_ZOOM_CLOSED_SCALE (upval)
            -- upvalues: PANEL_RECESS_SCALE (upval)
            if u125_2 and openCloseOffset ~= nil then
                return (React.joinBindings({openCloseOffset, u102})):map(function(a1)
                    -- Line: 215
                    -- upvalues: MENU_ZOOM_CLOSED_SCALE (upval), PANEL_RECESS_SCALE (upval)
                    local v1 = a1[1]
                    local v2 = a1[2]

                    return (1 + (MENU_ZOOM_CLOSED_SCALE - 1) * v1) * (1 - (1 - PANEL_RECESS_SCALE) * v2)
                end)
            end

            return nil
        end,
        v13
    )
    local v14 = {u125_2, openCloseOffset, u102}
    local u447 = React.useMemo(
        function()
            -- Line: 223
            -- upvalues: u125_2 (val), openCloseOffset (val), React (upval), u102 (val)
            -- upvalues: PANEL_RECESS_TRANSPARENCY (upval)
            if u125_2 and openCloseOffset ~= nil then
                return (React.joinBindings({openCloseOffset, u102})):map(function(a1)
                    -- Line: 227
                    -- upvalues: PANEL_RECESS_TRANSPARENCY (upval)
                    local v1 = a1[1]
                    local v2 = a1[2]

                    return 1 - (1 - v1) * (1 - PANEL_RECESS_TRANSPARENCY * v2)
                end)
            end

            return nil
        end,
        v14
    )
    local useMemo_3 = React.useMemo
    local v15 = {u447, u74.Color.Stroke.Default.Transparency}
    v13 = useMemo_3(
        function() -- Line: 234; upvalues: u447 (val), u74 (val)
            if u447 == nil then
                return nil
            end

            local Transparency = u74.Color.Stroke.Default.Transparency

            return u447:map(function(a1) -- Line: 239; upvalues: Transparency (val); types: a1: number
                return Transparency + (1 - Transparency) * a1
            end)
        end,
        v15
    )
    v14 = createZoomDecorations(v12, v13, u74)
    v15 = useReportPanelContentHeight(u389.columnHeaderHeight)

    React.useEffect(
        function() -- Line: 252; upvalues: PanelContentHeightStore (upval)
            return function() -- Line: 253; upvalues: PanelContentHeightStore (upval)
                PanelContentHeightStore.reset()
            end
        end,
        {}
    )

    local v16 = false

    if u3 and localPlayerOverride ~= nil and v4 ~= nil then
        local v17
        v2 = true

        if not (0 < (v17.getCount(false))) then
            v2 = v7 > 0
        end

        v16 = v2
    end

    local maxStatColumns = u389.maxStatColumns
    local v18 = {v6, u23, maxStatColumns}
    v2 = React.useMemo(
        function() -- Line: 270; upvalues: computeStatColumns (upval), u23 (val), maxStatColumns (val)
            return computeStatColumns(u23, maxStatColumns)
        end,
        v18
    )
    local v19 = false

    if v4 then
        for k, v in pairs(v5) do
            if v and k ~= "Neutral" then
                v19 = true
                break
            end
        end
    end

    v18 = {
        LayoutOrder = 2,
        tag = "fill size-full-0",
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
        },
    }
    local v20 = {ScrollingDirection = Enum.ScrollingDirection.Y}
    v18.scroll = v20
    v18.scrollingFrameRef = v15
    v18.selectionGroup = Constants.CONSOLE_FOCUS_SCROLL_ESCAPE_UP
    v18.selection = Constants.NOT_SELECTABLE

    if not v4 then
        v3 = {}

        if not v4 then
            v1 = a1
        else
            local v21
            v1 = a1

            for k2, i in pairs(v5) do
                if i then
                    v21 = ("Team_%*"):format((tostring(k2)))
                    v3[v21] = (React.createElement(
                        TeamListView,
                        {
                            teamEntry = i,
                            isNeutral = k2 == "Neutral",
                            hasNonNeutralTeams = v19,
                            leaderboardStore = v4,
                            statColumns = v2,
                            statWidth = u389.statWidth,
                            rowHeight = u389.rowHeight,
                            columnHeaderHeight = u389.columnHeaderHeight,
                            onActivated = v11,
                            localPlayer = localPlayerOverride,
                        }
                    ))
                end
            end
        end

        v20 = React.createElement(ScrollView, v18, v3)
    else
        v20 = React.createElement(
            ConsoleFocusScrollView,
            {
                allTeams = v5,
                hasNonNeutralTeams = v19,
                leaderboardStore = v4,
                statColumns = v2,
                statWidth = u389.statWidth,
                rowHeight = u389.rowHeight,
                columnHeaderHeight = u389.columnHeaderHeight,
                localPlayer = localPlayerOverride,
                scrollViewProps = v18,
                onActivated = v11,
            }
        )
    end

    v3 = {
        StickySelfRow = if not v16 then
            nil
        else
            React.createElement(
                EntryView,
                {
                    isCurrentUser = true,
                    layoutOrder = 0,
                    player = localPlayerOverride,
                    leaderboardStore = v4,
                    statColumns = v2,
                    statWidth = u389.statWidth,
                    rowHeight = u389.rowHeight,
                    onActivated = v11,
                }
            ),
        ColumnHeaders = React.createElement(
            ColumnHeaderRow,
            {
                layoutOrder = 1,
                statColumns = v2,
                statWidth = u389.statWidth,
                headerHeight = u389.columnHeaderHeight,
            }
        ),
        PlayerRows = v20,
    }
    local u419 = v13 == nil
    local useMemo_5 = React.useMemo
    local v22 = {u389.panelWidth, u389.panelHeight, u419, u437, u447}
    local v23 = useMemo_5(
        function() -- Line: 373; upvalues: u389 (val), u419 (val), u437 (val), u447 (val), Constants (upval)
            return {
                Visible = true,
                Size = UDim2.fromOffset(u389.panelWidth, u389.panelHeight),
                tag = {["col radius-medium"] = true, ["stroke-standard stroke-default"] = u419},
                backgroundStyle = u437,
                GroupTransparency = u447,
                selectionGroup = Constants.CONSOLE_FOCUS_ISOLATE,
                selection = Constants.NOT_SELECTABLE,
            }
        end,
        v22
    )
    local v24 = React.createElement(
        PanelHeader,
        {
            layoutOrder = 1,
            onClose = v10,
            isDisabled = not v9,
            height = u389.headerHeight,
            title = title,
        }
    )
    v22 = React.createElement(
        Foundation.Divider,
        {LayoutOrder = 2}
    )

    if FFlagPlayerListReskin then
        return renderWithSlideAndZoomDecorations(
            TabbedLeaderboardBody,
            {
                serverBody = React.createElement(
                    View,
                    {LayoutOrder = 4, tag = "col fill size-full-0"},
                    v3
                ),
                panelHeader = v24,
                panelDivider = v22,
                panelProps = v23,
            },
            {},
            v1.slidePosition,
            u389.panelWidth,
            u389.panelHeight,
            v14
        )
    end

    return renderWithSlideAndZoomDecorations(
        View,
        v23,
        {
            Header = v24,
            HeaderDivider = v22,
            LeaderboardBody = React.createElement(
                View,
                {LayoutOrder = 3, tag = "col fill size-full-0"},
                v3
            ),
        },
        v1.slidePosition,
        u389.panelWidth,
        u389.panelHeight,
        v14
    )
end

return React.memo(function(a1)
    -- Line: 431
    -- upvalues: SignalsReact (val), PlayerListVisibilityStore (val), useSlideOpenCloseAnimation (val)
    -- upvalues: PANEL_ZOOM_CONFIG (val), PANEL_SLIDE_CONFIG (val), React (val), PlayerListPanelContent (val)
    -- types: a1: table
    local v1
    local v2 = useSlideOpenCloseAnimation(SignalsReact.useSignalState(PlayerListVisibilityStore.getEffectiveVisible), if not (a1.isSmallTouchDevice == true) then PANEL_SLIDE_CONFIG else PANEL_ZOOM_CONFIG)

    if not v2.shouldMount then
        return nil
    end

    return React.createElement(
        PlayerListPanelContent,
        {
            isSmallTouchDevice = a1.isSmallTouchDevice,
            title = a1.title,
            localPlayerOverride = a1.localPlayerOverride,
            platformLeaderboardOverride = a1.platformLeaderboardOverride,
            slidePosition = if not v1 then v2.position else nil,
            openCloseOffset = if not v1 then nil else v2.offset,
        }
    )
end)