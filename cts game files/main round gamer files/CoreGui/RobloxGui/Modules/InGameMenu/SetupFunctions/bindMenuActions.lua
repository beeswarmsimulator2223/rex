-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.SetupFunctions.bindMenuActions
-- Decompile time: 6.20 ms

local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local DevConsoleMaster = require(CoreGui.RobloxGui.Modules.DevConsoleMaster)
local Parent = script.Parent.Parent
local OpenSystemMenu = require(Parent.Thunks.OpenSystemMenu)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local SetRespawning = require(Parent.Actions.SetRespawning)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local NavigateBack = require(Parent.Actions.NavigateBack)
local SetCurrentZone = require(Parent.Actions.SetCurrentZone)
local Pages = require(Parent.Components.Pages)
local Constants = require(Parent.Resources.Constants)

return function(a1)
    -- Line: 31
    -- upvalues: Pages (val), SetCurrentPage (val), Constants (val), OpenSystemMenu (val), CloseMenu (val)
    -- upvalues: ContextActionService (val), DevConsoleMaster (val), UserInputService (val), UserGameSettings (val)
    -- upvalues: SetRespawning (val), NavigateBack (val), SetCurrentZone (val)
    local Escape = Enum.KeyCode.Escape
    ContextActionService:BindCoreAction(
        "ToggleInGameMenu",
        function(a1_2, a2, a3)
            -- Line: 32
            -- upvalues: a1 (val), Pages (upval), SetCurrentPage (upval), Constants (upval), OpenSystemMenu (upval)
            -- upvalues: CloseMenu (upval)
            if a2 ~= Enum.UserInputState.Begin then
                return
            end

            local v1 = a1:getState()
            local isMenuOpen = v1.isMenuOpen
            local v2 = Pages.pagesByKey[v1.menuPage]

            if v2 and v2.isModal then
                a1:dispatch((SetCurrentPage(Constants.defaultPageKey)))
                return
            end

            if not isMenuOpen or v1.menuPage == Constants.InitalPageKey then
                a1:dispatch((OpenSystemMenu(Constants.AnalyticsMenuOpenTypes.Keyboard)))
                return
            end

            a1:dispatch(CloseMenu)
        end,
        false,
        Escape
    )

    local F9 = Enum.KeyCode.F9
    ContextActionService:BindCoreAction(
        "ToggleDeveloperConsole",
        function(a1, a2) -- Line: 59; upvalues: DevConsoleMaster (upval)
            if a1 ~= "ToggleDeveloperConsole" or a2 ~= Enum.UserInputState.Begin then
                return
            end

            DevConsoleMaster:ToggleVisibility()
        end,
        false,
        F9
    )

    local F7 = Enum.KeyCode.F7
    ContextActionService:BindCoreAction(
        "TogglePerformanceStats",
        function(a1, a2) -- Line: 71; upvalues: UserInputService (upval), UserGameSettings (upval)
            if not UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                and not UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
                return Enum.ContextActionResult.Pass
            end

            if a1 ~= "TogglePerformanceStats" or a2 ~= Enum.UserInputState.Begin then
                return
            end

            UserGameSettings.PerformanceStatsVisible = not UserGameSettings.PerformanceStatsVisible
        end,
        false,
        F7
    )

    local L = Enum.KeyCode.L
    local ButtonX = Enum.KeyCode.ButtonX

    ContextActionService:BindCoreAction(
        "LeaveGame",
        function(a1_2, a2, a3)
            -- Line: 90
            -- upvalues: a1 (val), Pages (upval), SetCurrentPage (upval), Constants (upval)
            local v1 = a1:getState()

            if a2 == Enum.UserInputState.Begin and v1.isMenuOpen then
                if Pages.pagesByKey[v1.menuPage].isModal then
                    return Enum.ContextActionResult.Pass
                end

                a1:dispatch((SetCurrentPage(Constants.LeaveGamePromptPageKey)))

                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        L,
        ButtonX
    )

    local R = Enum.KeyCode.R
    local ButtonY = Enum.KeyCode.ButtonY

    ContextActionService:BindCoreAction(
        "ResetCharacter",
        function(a1_2, a2, a3)
            -- Line: 107
            -- upvalues: a1 (val), Pages (upval), Constants (upval), SetRespawning (upval)
            local v1 = a1:getState()

            if a2 == Enum.UserInputState.Begin and v1.isMenuOpen then
                if not v1.respawn.enabled
                    or Pages.pagesByKey[v1.menuPage].isModal
                    or v1.menuPage == Constants.InitalPageKey then
                    return Enum.ContextActionResult.Pass
                end

                a1:dispatch((SetRespawning(true)))

                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        R,
        ButtonY
    )

    local ButtonB = Enum.KeyCode.ButtonB
    ContextActionService:BindCoreAction(
        "NavigateBack",
        function(a1_2, a2, a3)
            -- Line: 132
            -- upvalues: a1 (val), Pages (upval), DevConsoleMaster (upval), CloseMenu (upval), NavigateBack (upval)
            local v1 = a1:getState()
            local parentPage = Pages.pagesByKey[v1.menuPage].parentPage
            local Visibility = DevConsoleMaster:GetVisibility()

            if a2 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            if not v1.isMenuOpen and not Visibility then
                return Enum.ContextActionResult.Pass
            end

            if Visibility then
                DevConsoleMaster:SetVisibility(false)
            elseif parentPage ~= nil or v1.respawn.dialogOpen then
                a1:dispatch((NavigateBack()))
            else
                a1:dispatch(CloseMenu)
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        ButtonB
    )

    local function canBumperSwitch() -- Line: 159; upvalues: a1 (val)
        local v1 = a1:getState()
        local isMenuOpen = false

        if v1.menuPage ~= "Controls" then
            isMenuOpen = v1.isMenuOpen
                and not v1.respawn.dialogOpen
                    and not v1.report.dialogOpen and not v1.report.reportSentOpen
        end

        return isMenuOpen
    end

    local ButtonL1 = Enum.KeyCode.ButtonL1

    ContextActionService:BindCoreAction(
        "LeftBumperSwitchToZone0",
        function(a1_2, a2, a3) -- Line: 169; upvalues: a1 (val), SetCurrentZone (upval)
            if a2 == Enum.UserInputState.Begin then
                local v1 = a1:getState()
                local isMenuOpen = false

                if v1.menuPage ~= "Controls" then
                    isMenuOpen = v1.isMenuOpen
                        and not v1.respawn.dialogOpen
                            and not v1.report.dialogOpen and not v1.report.reportSentOpen
                end

                if isMenuOpen then
                    a1:dispatch((SetCurrentZone(0)))
                    return Enum.ContextActionResult.Sink
                end
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        ButtonL1
    )

    local ButtonR1 = Enum.KeyCode.ButtonR1
    ContextActionService:BindCoreAction(
        "RightBumperSwitchToZone1",
        function(a1_2, a2, a3) -- Line: 179; upvalues: a1 (val), SetCurrentZone (upval)
            if a2 == Enum.UserInputState.Begin then
                local v1 = a1:getState()
                local isMenuOpen = false

                if v1.menuPage ~= "Controls" then
                    isMenuOpen = v1.isMenuOpen
                        and not v1.respawn.dialogOpen
                            and not v1.report.dialogOpen and not v1.report.reportSentOpen
                end

                if isMenuOpen then
                    a1:dispatch((SetCurrentZone(1)))
                    return Enum.ContextActionResult.Sink
                end
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        ButtonR1
    )
end