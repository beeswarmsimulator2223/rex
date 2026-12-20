-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Hooks.useLogFocusNavigationTelemetry
-- Decompile time: 9.91 ms

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local focusNavigationTelemetry = require(UiShellEvents.Analytics.focusNavigationTelemetry)
local u34 = game:DefineFastFlag("LogFocusNavExitTriggerKey", false)

local function isHoldAction(a1) -- Line: 23; types: a1: string
    return string.find(a1, "^HoldTo") ~= nil
end

local function getFocusNavEntryExitInputType(a1) -- Line: 27; upvalues: UserInputService (val)
    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        return "Gamepad"
    end

    if a1 == "None" then
        return nil
    end

    return a1
end

local function isFocusNavActive(a1, a2, a3) -- Line: 35; types: a2: boolean, a3: boolean
    local v1 = true

    if a1 ~= "Focus" then
        v1 = a2 and not a3
    end

    return v1
end

return function(a1)
    -- Line: 39
    -- upvalues: FocusNavigationUtils (val), React (val), focusNavigationTelemetry (val), GuiService (val)
    -- upvalues: UserInputService (val), u34 (val), ReactFocusNavigation (val)
    -- types: a1: string?
    local u3, u4 = FocusNavigationUtils.useLastInputMode()
    local u7 = FocusNavigationUtils.useLastInputMethod()
    local u10 = FocusNavigationUtils.useGamepadCursorEnabled()
    local u14 = React.useRef(false)
    local u18 = React.useRef(nil)
    local v1 = {u3, u7}

    React.useEffect(
        function() -- Line: 49; upvalues: u14 (val), u3 (val), u7 (val), focusNavigationTelemetry (upval)
            if not u14.current and u3 == "Focus" and u7 == "Keyboard" then
                u14.current = true
                focusNavigationTelemetry.logKeyboardFocusModeEntered()
            end
        end,
        v1
    )

    v1 = {u3, u7, u4, u10, a1}
    React.useEffect(
        function()
            -- Line: 61
            -- upvalues: u18 (val), GuiService (upval), u3 (val), u10 (val), u7 (val), UserInputService (upval)
            -- upvalues: u34 (upval), u4 (val), focusNavigationTelemetry (upval), a1 (val)
            local function logFocusNavEntryExit()
                -- Line: 62
                -- upvalues: u18 (upval), GuiService (upval), u3 (upval), u10 (upval), u7 (upval)
                -- upvalues: UserInputService (upval), u34 (upval), u4 (upval), focusNavigationTelemetry (upval)
                -- upvalues: a1 (upval)
                local v1
                local current = u18.current
                local v2 = GuiService.SelectedCoreObject ~= nil
                local v3 = true

                if u3 ~= "Focus" then
                    v3 = v2 and not u10
                end

                local v4 = u7
                local v5 = if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
                    if v4 ~= "None" then v4 else nil
                else
                    "Gamepad"

                if v3 and current == nil then
                    if u34 then
                        v4 = if v5 ~= "Keyboard" then nil else u4
                        u18.current = {inputType = v5, startTime = os.clock(), triggerKey = v4}

                        focusNavigationTelemetry.logFocusNavToggled({
                            entry = "enter",
                            input_type = v5,
                            page = a1,
                            keyboard_navigation_trigger = if not v4 then nil else v4.Name,
                        })

                        return
                    end

                    u18.current = {inputType = v5, startTime = os.clock()}
                    local logFocusNavToggled_2 = focusNavigationTelemetry.logFocusNavToggled
                    v1 = {entry = "enter", input_type = v5, page = a1}
                    v1.keyboard_navigation_trigger = if v5 ~= "Keyboard" then
                        nil
                    else
                        if not u4 then nil else u4.Name

                    logFocusNavToggled_2(v1)

                    return
                end

                if not v3 and current ~= nil then
                    u18.current = nil
                    local logFocusNavToggled_3 = focusNavigationTelemetry.logFocusNavToggled
                    v1 = {entry = "exit", input_type = v5, page = a1}
                    v1.keyboard_navigation_trigger = if not u34 then
                        nil
                    else
                        if not current.triggerKey then nil else current.triggerKey.Name
                    v1.keyboard_navigation_duration = if current.inputType ~= "Keyboard" then
                        nil
                    else
                        math.floor(((os.clock()) - current.startTime) * 1000)

                    logFocusNavToggled_3(v1)
                end
            end

            logFocusNavEntryExit()

            local u11 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(logFocusNavEntryExit)

            return function() -- Line: 108; upvalues: u11 (val)
                u11:Disconnect()
            end
        end,
        v1
    )

    v1 = {u3, u10, a1}
    local u43 = React.useCallback(
        function(a1_2, a2, a3)
            -- Line: 115
            -- upvalues: u3 (val), u10 (val), focusNavigationTelemetry (upval), a1 (val), FocusNavigationUtils (upval)
            -- types: a1_2: string
            local v1 = true

            if u3 ~= "Focus" then
                v1 = not u10
            end

            if not v1 then
                return
            end

            focusNavigationTelemetry.logFocusNavShortcutToggle({
                btn = if not a2 then "Unknown" else a2.Name,
                action = a1_2,
                page = a1,
                input_type = if not a3 then nil else FocusNavigationUtils.getInputMethod(a3),
            })
        end,
        v1
    )
    local v2 = {u43}

    React.useEffect(
        function() -- Line: 130; upvalues: FocusNavigationUtils (upval), u43 (val)
            local u5 = FocusNavigationUtils.ButtonHoldCompletedSignal:connect(u43)
            return function() -- Line: 132; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v2
    )

    v2 = {u43}
    ReactFocusNavigation.useEventDispatched(
        (React.useCallback(
            function(a1) -- Line: 137; upvalues: u43 (val)
                local eventData = a1.eventData

                if not a1.synthetic
                    and eventData
                    and eventData.UserInputState == Enum.UserInputState.Begin
                    and not (string.find(a1.eventName, "^HoldTo") ~= nil) then
                    u43(a1.eventName, eventData.KeyCode, eventData.UserInputType)
                end
            end,
            v2
        ))
    )
end