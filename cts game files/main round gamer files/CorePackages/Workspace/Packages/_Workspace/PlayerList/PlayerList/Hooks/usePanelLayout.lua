-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.usePanelLayout
-- Decompile time: 6.57 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local Constants = require(Parent_2.Common.Constants)
local computeMobilePanelSize = require(Parent_2.Common.computeMobilePanelSize)
local computeDesktopPanelHeight = require(Parent_2.Common.computeDesktopPanelHeight)
local PanelContentHeightStore = require(Parent_2.Common.PanelContentHeightStore)
local LayoutValuesContext = require(Parent_2.Common.LayoutValuesContext)
local getDeviceBottomInset = require(Parent_2.Common.getDeviceBottomInset)
local useViewportSize = require(Parent_2.Hooks.useViewportSize)
local FFlagPlayerListReskin = require(Parent_2.Flags.FFlagPlayerListReskin)
local FFlagPlayerListFixPlatformLeaderboardSizing = require(Parent_2.Flags.FFlagPlayerListFixPlatformLeaderboardSizing)

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: useViewportSize (val), useTokens (val), React (val), LayoutValuesContext (val), SignalsReact (val)
    -- upvalues: PanelContentHeightStore (val), Constants (val), useScaledValue (val), getDeviceBottomInset (val)
    -- upvalues: computeMobilePanelSize (val), FFlagPlayerListReskin (val)
    -- upvalues: FFlagPlayerListFixPlatformLeaderboardSizing (val), computeDesktopPanelHeight (val)
    -- types: a1: boolean, a2: number, a3: boolean?
    local X, Y, v1, v2
    local v3 = useViewportSize()
    local v4 = useTokens()
    local Scale = v4.Config.UI.Scale
    local v5 = React.useContext(LayoutValuesContext).TopBarOffset or 0
    local v6 = SignalsReact.useSignalState(PanelContentHeightStore.getBodyContentHeight)
    local v7 = Constants.HEADER_HEIGHT * Scale
    local v8 = Constants.COLUMN_HEADER_HEIGHT * Scale
    local v9 = Constants.PLATFORM_ROW_HEIGHT * Scale
    local v10 = Constants.ROW_PITCH * Scale
    local v11 = Constants.STAT_COLUMN_WIDTH * Scale
    local v12 = Constants.PEOPLE_MIN_WIDTH * Scale
    local Size_200 = v4.Size.Size_200
    local v13 = useScaledValue(Constants.PANEL_SIZE_MIN_CAP)
    local v14 = useScaledValue(Constants.PANEL_SIZE_MAX_CAP)
    local MOBILE_MAX_STAT_COLUMNS = if not a1 then
        Constants.DESKTOP_MAX_STAT_COLUMNS
    else
        Constants.MOBILE_MAX_STAT_COLUMNS
    local v15 = v12 + math.min(a2, MOBILE_MAX_STAT_COLUMNS) * v11

    if not a1 then
        X = if not a3 then 2 * Size_200 + v15 else Constants.PLATFORM_PANEL_WIDTH * Scale
        v1 = v7 + Constants.PANEL_HEADER_DIVIDER_HEIGHT * Scale

        if FFlagPlayerListReskin and a3 then
            v1 = v1 + Constants.PANEL_TABS_HEIGHT * Scale
        end

        v2 = v8 + Constants.DESKTOP_MIN_VISIBLE_ROWS * v10

        if FFlagPlayerListFixPlatformLeaderboardSizing and a3 then
            v2 = math.max(v2, Constants.PLATFORM_BODY_MIN_HEIGHT * Scale)
        end

        local v16 = v1 + v2
        Y = computeDesktopPanelHeight(v3.Y, v1 + v6, v16)
    else
        v1 = math.max(Constants.MOBILE_EDGE_GAP, Constants.MOBILE_EDGE_GAP * Scale)
        v2 = computeMobilePanelSize(v3, v13, v14, v5 + v1 + getDeviceBottomInset() + v1)
        X = v2.X
        Y = v2.Y
    end

    return {
        panelWidth = X,
        panelHeight = Y,
        headerHeight = v7,
        columnHeaderHeight = v8,
        rowHeight = v9,
        statWidth = v11,
        maxStatColumns = MOBILE_MAX_STAT_COLUMNS,
    }
end