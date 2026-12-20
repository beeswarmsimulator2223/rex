-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.ConsoleFocusScrollView
-- Decompile time: 27.65 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local CoreGuiCommon = require(Parent.CoreGuiCommon)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)

require(Parent.LeaderboardStore)

local ScrollView = Foundation.ScrollView
local PlayerListVisibilityStore = require(Parent_2.Common.PlayerListVisibilityStore)
local PlayerContextualMenuStore = require(Parent_2.Common.PlayerContextualMenuStore)
local TeamListView = require(Parent_2.Components.Presentation.TeamListView)
local useGamepadStickScroll = CoreGuiCommon.Hooks.useGamepadStickScroll
local FFlagFixLeaderboardFocusError = require(Parent_2.Flags.FFlagFixLeaderboardFocusError)

local function isGamepad() -- Line: 31; upvalues: UserInputService (val)
    return UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil
end

return function(a1)
    -- Line: 55
    -- upvalues: React (val), SignalsReact (val), PlayerListVisibilityStore (val), PlayerContextualMenuStore (val)
    -- upvalues: UserInputService (val), useGamepadStickScroll (val), FFlagFixLeaderboardFocusError (val)
    -- upvalues: GuiService (val), ContextActionService (val), TeamListView (val), ScrollView (val)
    -- types: a1: table
    local players, v1, v2, v3
    local u274 = React.useRef(nil)
    local u278 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u17 = SignalsReact.useSignalState(PlayerListVisibilityStore.getEffectiveVisible)
    local u24 = SignalsReact.useSignalState(PlayerContextualMenuStore.getMenuData) ~= nil
    local u28 = u17

    if u28 then
        u28 = not u24
    end

    local allTeams = a1.allTeams
    local isGamepadOverride = if a1.isGamepadOverride == nil then
        UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil
    else
        a1.isGamepadOverride
    local scrollingFrameRef = a1.scrollViewProps.scrollingFrameRef
    local v4 = {u12, scrollingFrameRef}
    local v5 = React.useCallback(
        function(a1) -- Line: 73; upvalues: u12 (val), scrollingFrameRef (val); types: a1: userdata?
            u12.current = a1

            if typeof(scrollingFrameRef) == "function" then
                scrollingFrameRef(a1)
                return
            end

            if scrollingFrameRef ~= nil then
                scrollingFrameRef.current = a1
            end
        end,
        v4
    )

    useGamepadStickScroll({
        actionName = "RbxPlayerListReskinGamepadStickScroll",
        scrollingFrameRef = if not FFlagFixLeaderboardFocusError then u278 else u12,
        enabled = u28,
        contextActionServiceOverride = a1.contextActionServiceOverride,
        runServiceOverride = a1.runServiceOverride,
    })

    local u79 = React.useRef(Enum.OverrideMouseIconBehavior.None)
    local u83 = React.useRef(nil)
    local u87 = React.useRef(false)
    local u91 = React.useRef(false)

    local function restoreHud()
        -- Line: 95
        -- upvalues: u91 (val), UserInputService (upval), u79 (val), GuiService (upval), u278 (val), u83 (val)
        -- upvalues: u87 (val)
        if not u91.current then
            return
        end

        UserInputService.OverrideMouseIconBehavior = u79.current
        u79.current = Enum.OverrideMouseIconBehavior.None
        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and u278.current and SelectedCoreObject:IsDescendantOf(u278.current) then
            GuiService.SelectedCoreObject = u83.current
        end

        u83.current = nil
        u91.current = false
        u87.current = false
    end

    local function releaseRosterSelection() -- Line: 110; upvalues: GuiService (upval), u278 (val), u87 (val)
        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject and u278.current and SelectedCoreObject:IsDescendantOf(u278.current) then
            GuiService.SelectedCoreObject = nil
        end

        u87.current = false
    end

    local v6 = {u17, u24, isGamepadOverride}

    React.useEffect(
        function()
            -- Line: 119
            -- upvalues: u17 (val), u91 (val), UserInputService (upval), u79 (val), GuiService (upval), u278 (val)
            -- upvalues: u83 (val), u87 (val), u24 (val), isGamepadOverride (val), u274 (val)
            -- upvalues: PlayerListVisibilityStore (upval), PlayerContextualMenuStore (upval)
            if not u17 then
                if u91.current then
                    UserInputService.OverrideMouseIconBehavior = u79.current
                    u79.current = Enum.OverrideMouseIconBehavior.None
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if SelectedCoreObject
                        and u278.current
                        and SelectedCoreObject:IsDescendantOf(u278.current) then
                        GuiService.SelectedCoreObject = u83.current
                    end

                    u83.current = nil
                    u91.current = false
                    u87.current = false
                end

                return function() -- Line: 122
                end
            end

            if u24 then
                local SelectedCoreObject_2 = GuiService.SelectedCoreObject

                if SelectedCoreObject_2
                    and u278.current
                    and SelectedCoreObject_2:IsDescendantOf(u278.current) then
                    GuiService.SelectedCoreObject = nil
                end

                u87.current = false

                return function() -- Line: 127
                end
            end

            if not u87.current and isGamepadOverride and u274.current then
                if not u91.current then
                    u83.current = GuiService.SelectedCoreObject
                    u79.current = UserInputService.OverrideMouseIconBehavior
                    u91.current = true
                end

                GuiService.SelectedCoreObject = u274.current
                UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
                u87.current = true
            end

            return function()
                -- Line: 142
                -- upvalues: PlayerListVisibilityStore (upval), u91 (upval), UserInputService (upval), u79 (upval)
                -- upvalues: GuiService (upval), u278 (upval), u83 (upval), u87 (upval)
                -- upvalues: PlayerContextualMenuStore (upval)
                if PlayerListVisibilityStore.getEffectiveVisible(false) then
                    if PlayerContextualMenuStore.getMenuData(false) ~= nil then
                        local SelectedCoreObject_2 = GuiService.SelectedCoreObject

                        if SelectedCoreObject_2
                            and u278.current
                            and SelectedCoreObject_2:IsDescendantOf(u278.current) then
                            GuiService.SelectedCoreObject = nil
                        end

                        u87.current = false
                    end

                    return
                end

                if not u91.current then
                    return
                end

                UserInputService.OverrideMouseIconBehavior = u79.current
                u79.current = Enum.OverrideMouseIconBehavior.None
                local SelectedCoreObject = GuiService.SelectedCoreObject

                if SelectedCoreObject
                    and u278.current
                    and SelectedCoreObject:IsDescendantOf(u278.current) then
                    GuiService.SelectedCoreObject = u83.current
                end

                u83.current = nil
                u91.current = false
                u87.current = false
            end
        end,
        v6
    )

    v6 = {u28, allTeams, isGamepadOverride}
    React.useEffect(
        function()
            -- Line: 151
            -- upvalues: u28 (val), isGamepadOverride (val), u274 (val), u87 (val), u91 (val), u83 (val)
            -- upvalues: GuiService (upval), u79 (val), UserInputService (upval)
            if u28 and isGamepadOverride and u274.current then
                if u87.current then
                    GuiService.SelectedCoreObject = u274.current
                    return
                end

                if not u91.current then
                    u83.current = GuiService.SelectedCoreObject
                    u79.current = UserInputService.OverrideMouseIconBehavior
                    u91.current = true
                end

                GuiService.SelectedCoreObject = u274.current
                UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
                u87.current = true
            end
        end,
        v6
    )

    v6 = {u28}
    React.useEffect(
        function()
            -- Line: 176
            -- upvalues: u28 (val), ContextActionService (upval), PlayerContextualMenuStore (upval)
            -- upvalues: PlayerListVisibilityStore (upval)
            if not u28 then
                return function() -- Line: 178
                end
            end

            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "RbxPlayerListReskinGamepadClose",
                function(a1, a2, a3)
                    -- Line: 180
                    -- upvalues: PlayerContextualMenuStore (upval), PlayerListVisibilityStore (upval)
                    if a2 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    PlayerContextualMenuStore.closeContextMenu()
                    PlayerListVisibilityStore.setVisible(false)

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonB
            )

            return function() -- Line: 191; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("RbxPlayerListReskinGamepadClose")
            end
        end,
        v6
    )

    local leaderboardStore = a1.leaderboardStore
    local statColumns = a1.statColumns
    local statWidth = a1.statWidth
    local rowHeight = a1.rowHeight
    local columnHeaderHeight = a1.columnHeaderHeight
    local hasNonNeutralTeams = a1.hasNonNeutralTeams
    local localPlayer = a1.localPlayer
    local onActivated = a1.onActivated
    local v7 = {}

    for k, v in pairs(allTeams) do
        if v then
            table.insert(v7, k)
        end
    end

    table.sort(
        v7,
        function(a1, a2) -- Line: 211; upvalues: allTeams (val)
            if a1 == "Neutral" and a2 ~= "Neutral" then
                return false
            end

            if a2 == "Neutral" and a1 ~= "Neutral" then
                return true
            end

            local v1 = allTeams[a1]
            local v2 = allTeams[a2]
            local v3 = if not v1 then 0 else if not v1.order then 0 else v1.order(false)
            local v4 = if not v2 then 0 else if not v2.order then 0 else v2.order(false)

            if v3 ~= v4 then
                return v3 < v4
            end

            return (tostring(a1)) < tostring(a2)
        end
    )

    local v8 = false
    local v9 = {}

    for i, i2 in ipairs(v7) do
        v1 = allTeams[i2]
        players = v1 and v1.players and next(v1.players.getAllData(false)) ~= nil
        v2 = nil

        if not v8 and players then
            v2 = u274
            v8 = true
        end

        v3 = ("Team_%*"):format((tostring(i2)))
        v9[v3] = (React.createElement(
            TeamListView,
            {
                teamEntry = v1,
                isNeutral = i2 == "Neutral",
                hasNonNeutralTeams = hasNonNeutralTeams,
                leaderboardStore = leaderboardStore,
                statColumns = statColumns,
                statWidth = statWidth,
                rowHeight = rowHeight,
                columnHeaderHeight = columnHeaderHeight,
                onActivated = onActivated,
                localPlayer = localPlayer,
                firstRowRefForward = v2,
            }
        ))
    end

    local v10 = table.clone(a1.scrollViewProps)
    v10.ref = u278

    if FFlagFixLeaderboardFocusError then
        v10.scrollingFrameRef = v5
    end

    return React.createElement(ScrollView, v10, v9)
end