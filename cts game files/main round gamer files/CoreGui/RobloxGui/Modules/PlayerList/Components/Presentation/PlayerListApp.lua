-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Presentation.PlayerListApp
-- Decompile time: 15.47 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Otter = require(CorePackages.Packages.Otter)
local Cryo = require(CorePackages.Packages.Cryo)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local Display = require(CorePackages.Workspace.Packages.Display)
local StatsUtils = require(RobloxGui.Modules.Stats.StatsUtils)
local Parent = script.Parent
local PresentationCommon = Parent.Parent.PresentationCommon
local Parent_3 = Parent.Parent.Parent
local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local usePlatformLeaderboard = PlayerList.Hooks.usePlatformLeaderboard
local Constants = PlayerList.Common.Constants
local PlayerEntryContainer = require(Parent_3.Components.Container.PlayerEntryContainer)
local PlayerListDisplayContainer = require(Parent_3.Components.Container.PlayerListDisplayContainer)
local TenFootSideBar = require(PresentationCommon.TenFootSideBar)
local Connection = Parent_3.Components.Connection
local EventConnections = require(Connection.EventConnections)
local ContextActionsBinder = require(Connection.ContextActionsBinder)
local WithLayoutValues = require(Connection.LayoutValues).WithLayoutValues
local FFlagPlayerListFixPlatformLeaderboardSizing = PlayerList.Flags.FFlagPlayerListFixPlatformLeaderboardSizing
local FFlagPlayerListTwoTabsOnLegacy = PlayerList.Flags.FFlagPlayerListTwoTabsOnLegacy
local u104 = {dampingRatio = 1, frequency = 7}
local u108 = if not FFlagPlayerListFixPlatformLeaderboardSizing then
    nil
else
    if not FFlagPlayerListTwoTabsOnLegacy then nil else Signals.createSignal(false)
local u115 = Roact.PureComponent:extend("PlayerListApp")

local function shouldShowNeutralTeam(a1) -- Line: 59
    for i, v in ipairs(a1) do
        if v.Team == nil then
            return true
        end
    end

    return false
end

local function getTeamCount(a1, a2) -- Line: 68
    local v1 = {}
    local v2 = 0

    for k, v in pairs(a1) do
        if not v1[v.TeamColor.Number] then
            v1[v.TeamColor.Number] = true
            v2 = v2 + 1
        end
    end

    if v2 > 0 then
        for i, i2 in ipairs(a2) do
            if i2.Team == nil then
                if true then
                    v2 = v2 + 1
                end

                return v2
            end
        end

        if false then
            v2 = v2 + 1
        end
    end

    return v2
end

function u115.init(a1) -- Line: 83; upvalues: Roact (val), Otter (val), Signals (val), Display (val)
    a1.state = {visible = true}
    local v1, v2 = Roact.createBinding(UDim2.new(0, 0, 0, 0))
    a1.positionOffset = v1
    a1.updatePositionOffset = v2
    a1.positionMotor = Otter.createSingleMotor(0)

    a1.positionMotor:onStep(function(a1_2) -- Line: 91; upvalues: a1 (val)
        a1.updatePositionOffset(UDim2.new(a1_2, 0, 0, 0))
    end)

    a1.positionMotor:onComplete(function(a1_2) -- Line: 94; upvalues: a1 (val)
        if not a1.props.displayOptions.isVisible then
            a1:setState({visible = false})
        end
    end)

    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 101; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)
end

function u115.render(a1)
    -- Line: 109
    -- upvalues: Roact (val), ContextActionsBinder (val), EventConnections (val), WithLayoutValues (val)
    -- upvalues: StatsUtils (val), FFlagPlayerListFixPlatformLeaderboardSizing (val), Constants (val), Players (val)
    -- upvalues: getTeamCount (val), PlayerEntryContainer (val), PlayerListDisplayContainer (val), TenFootSideBar (val)
    if not a1.state.visible then
        return Roact.createFragment({
            Roact.createElement(ContextActionsBinder),
            (Roact.createElement(EventConnections)),
        })
    end

    return WithLayoutValues(function(a1_2)
        -- Line: 117
        -- upvalues: a1 (val), StatsUtils (upval), FFlagPlayerListFixPlatformLeaderboardSizing (upval)
        -- upvalues: Constants (upval), Players (upval), getTeamCount (upval), Roact (upval)
        -- upvalues: PlayerEntryContainer (upval), PlayerListDisplayContainer (upval), EventConnections (upval)
        -- upvalues: ContextActionsBinder (upval), TenFootSideBar (upval)
        local EntrySizeX, v1, v2
        local ContainerPosition = a1_2.ContainerPosition
        local ContainerSize = a1_2.ContainerSize
        local AnchorPoint = a1_2.AnchorPoint

        if not a1_2.IsTenFoot and a1.props.displayOptions.performanceStatsVisible then
            ContainerPosition = ContainerPosition + UDim2.fromOffset(0, StatsUtils.ButtonHeight)
        end

        local v3 = ContainerPosition
            + UDim2.fromOffset(0, a1_2.TopBarOffset * a1.state.UiScale)
        local MaxLeaderstats = a1_2.MaxLeaderstats

        if a1.props.displayOptions.isSmallTouchDevice then
            MaxLeaderstats = a1_2.MaxLeaderstatsSmallScreen
        end

        local v4 = math.min(a1.props.gameStatsCount, MaxLeaderstats)

        if v4 > 0 then
            ContainerSize = ContainerSize
                + UDim2.new(0, (a1_2.StatEntrySizeX + a1_2.EntryPadding) * v4, 0, 0)
        end

        if not a1_2.IsTenFoot then
            EntrySizeX = a1_2.EntryBaseSizeX
                + (math.min(4, v4)) * a1_2.EntrySizeIncreasePerStat
            local v5 = ContainerSize + UDim2.new(0, a1_2.ExtraContainerPadding, 0, 0)

            if FFlagPlayerListFixPlatformLeaderboardSizing and a1.props.hasPlatformLeaderboard then
                EntrySizeX = math.max(EntrySizeX, Constants.PLATFORM_PANEL_WIDTH - v5.X.Offset)
            end

            v1 = a1_2.PlayerDropDownSizeX + a1_2.PlayerDropDownOffset
            v2 = v5.X.Offset + a1_2.ContainerPadding * 2 + v1

            if a1.props.screenSizeX - v2 < EntrySizeX then
                EntrySizeX = a1.props.screenSizeX - v2
            end

            ContainerSize = v5 + UDim2.new(0, EntrySizeX, 0, 0)
        else
            EntrySizeX = a1_2.EntrySizeX
        end

        v1 = (1 / 0)
        v2 = false

        if 6 <= Players.MaxPlayers then
            v2 = Players.MaxPlayers <= 12
        end

        if v2 then
            v1 = Players.MaxPlayers * 26
                + getTeamCount(a1.props.teams, a1.props.players) * 20
        end

        local zero = Vector2.zero

        if FFlagPlayerListFixPlatformLeaderboardSizing and a1.props.hasPlatformLeaderboard then
            v1 = math.max(v1, (Vector2.new(math.min(Constants.PLATFORM_PANEL_WIDTH, ContainerSize.X.Offset), Constants.LEGACY_PLATFORM_PANEL_MIN_HEIGHT)).Y)
        end

        local v6 = {}

        if a1_2.IsTenFoot then
            for i, v in ipairs(a1.props.players) do
                if v == Players.LocalPlayer then
                    v6.TitlePlayerEntry = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Position = UDim2.fromOffset(0, 0),
                            Size = UDim2.new(1, a1_2.EntryXOffset, 0, a1_2.PlayerEntrySizeY),
                        },
                        {
                            PlayerEntry = Roact.createElement(
                                PlayerEntryContainer,
                                {
                                    titlePlayerEntry = true,
                                    entrySizeX = EntrySizeX,
                                    player = v,
                                    playerIconInfo = a1.props.playerIconInfo[v.UserId],
                                    playerRelationship = a1.props.playerRelationship[v.UserId],
                                }
                            ),
                        }
                    )
                    break
                end
            end
        end

        v6.PlayerScrollList = Roact.createElement(
            PlayerListDisplayContainer,
            {
                screenSizeY = a1.props.screenSizeY,
                entrySize = EntrySizeX,
                isVisible = a1.state.visible,
            }
        )
        v6.EventConnections = Roact.createElement(EventConnections)
        v6.ContextActionsBindings = Roact.createElement(ContextActionsBinder)

        if a1.props.displayOptions.isTenFootInterface then
            v6.TenFootSideBar = Roact.createElement(TenFootSideBar)
        end

        local createElement_4 = Roact.createElement
        local v7 = {
            Position = v3,
            AnchorPoint = AnchorPoint,
            Size = ContainerSize,
            BackgroundTransparency = 1,
            Visible = a1.state.visible,
            ZIndex = if not a1_2.IsTenFoot then 1 else 2,
            AutoLocalize = false,
        }
        v7[Roact.Ref] = a1.rootRef

        return createElement_4(
            "Frame",
            v7,
            {
                OffsetFrame = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        Position = a1.positionOffset,
                    },
                    v6
                ),
                UISizeConstraint = Roact.createElement(
                    "UISizeConstraint",
                    {MinSize = zero, MaxSize = Vector2.new((1 / 0), v1)}
                )
                    or nil,
            }
        )
    end)
end

function u115.didMount(a1) -- Line: 240
    a1:setState({visible = a1.props.displayOptions.isVisible})
end

function u115.didUpdate(a1, a2, a3) -- Line: 246; upvalues: Otter (val), u104 (val)
    if a1.props.displayOptions.isVisible ~= a2.displayOptions.isVisible then
        if a1.props.displayOptions.isTenFootInterface then
            a1:setState({visible = a1.props.displayOptions.isVisible})
            return
        end

        if a1.props.displayOptions.isVisible then
            a1:setState({visible = true})
            a1.positionMotor:setGoal((Otter.instant(0.2)))
            a1.positionMotor:step(0)
            a1.positionMotor:setGoal((Otter.spring(0, u104)))

            return
        end

        a1.positionMotor:setGoal((Otter.spring(1.1, u104)))
    end
end

function u115.willUnmount(a1) -- Line: 267
    a1.positionMotor:destroy()

    a1.positionMotor = nil

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

return RoactRodux.connect(
    function(a1) -- Line: 276
        return {
            screenSizeX = a1.screenSize.X,
            screenSizeY = a1.screenSize.Y,
            displayOptions = a1.displayOptions,
            players = a1.players,
            playerStats = a1.playerStats,
            playerIconInfo = a1.playerIconInfo,
            playerRelationship = a1.playerRelationship,
            gameStats = a1.gameStats,
            teams = a1.teams,
        }
    end,
    nil
)(function(a1)
    -- Line: 292
    -- upvalues: useLeaderboardStore (val), Signals (val), SignalsReact (val)
    -- upvalues: FFlagPlayerListFixPlatformLeaderboardSizing (val), FFlagPlayerListTwoTabsOnLegacy (val)
    -- upvalues: usePlatformLeaderboard (val), u108 (val), Roact (val), u115 (val), Cryo (val)
    local u2 = useLeaderboardStore()
    local v1 = SignalsReact.useSignalState(
        (Signals.createComputed(function(a1_2) -- Line: 295; upvalues: u2 (val), a1 (val)
            if u2 then
                return (u2.getGameStatsList().getCount(a1_2))
            end

            return #a1.gameStats
        end))
    )
    local v2 = false

    if FFlagPlayerListFixPlatformLeaderboardSizing and FFlagPlayerListTwoTabsOnLegacy then
        local v3 = usePlatformLeaderboard()
        v2 = SignalsReact.useSignalState(if not v3 then u108 else v3.getHasActiveLeaderboard)
    end

    return Roact.createElement(
        u115,
        Cryo.Dictionary.join(
            a1,
            {gameStatsCount = v1, hasPlatformLeaderboard = v2}
        )
    )
end)