-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.MenuButtons.MenuButtons
-- Decompile time: 13.41 ms

local v1, v2, v3
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Constants = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)

require(CorePackages.Packages.Signals)

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local MenuButton = require(script.Parent.MenuButton)
local useSignalState = SignalsReact.useSignalState
local useLastInput = Responsive.useLastInput
local View = Foundation.View
local FFlagAddTraversalHistoryReactMenuButtons = require(RobloxGui.Modules.Settings.Flags.FFlagAddTraversalHistoryReactMenuButtons)
local FFlagGamepadIconSupportCheck = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagGamepadIconSupportCheck
local FFlagIEMFocusNavSupportNewButtons = require(RobloxGui.Modules.Settings.Flags.FFlagIEMFocusNavSupportNewButtons)

local function createMenuButtons(a1, a2, a3)
    -- Line: 33
    -- upvalues: React (val), View (val), FFlagIEMFocusNavSupportNewButtons (val), MenuButton (val)
    -- upvalues: FFlagGamepadIconSupportCheck (val), FFlagAddTraversalHistoryReactMenuButtons (val)
    -- types: a1: table, a2: string, a3: boolean
    local createElement, v1, v2
    local v3 = {}
    local v4 = #a1

    for i = 1, v4 do
        v2 = "MenuButtonContainer" .. i
        createElement = React.createElement
        v1 = {
            MenuButton = React.createElement(
                MenuButton,
                {
                    layoutOrder = 1,
                    text = v5[i].text,
                    lastInput = v6,
                    keyboardButtonImageHint = v5[i].hint.keyboardButtonImage,
                    gamepadButton = if not FFlagGamepadIconSupportCheck then nil else v5[i].hint.gamepadButton,
                    gamepadButtonImageHint = v5[i].hint.gamepadButtonImage,
                    onActivated = v5[i].onActivated,
                    isEmphasized = v5[i].isEmphasized,
                    isSmall = v7,
                    isDisabled = v5[i].getIsDisabled(),
                    addTraversalHistoryMenu = if not FFlagAddTraversalHistoryReactMenuButtons then
                        nil
                    else
                        v5[i].addTraversalHistoryMenu,
                    currentPageChangeSignal = if not FFlagAddTraversalHistoryReactMenuButtons then
                        nil
                    else
                        v5[i].currentPageChangeSignal,
                    buttonRef = if not FFlagIEMFocusNavSupportNewButtons then nil else v5[i].buttonRef,
                }
            ),
        }
        v3[v2] = (createElement(
            View,
            {
                tag = "fill row align-y-center",
                LayoutOrder = i,
                SelectionGroup = if not FFlagIEMFocusNavSupportNewButtons then nil else true,
            },
            v1
        ))
    end

    return v3
end

return function(a1)
    -- Line: 73
    -- upvalues: React (val), Utility (val), useSignalState (val), FFlagIEMFocusNavSupportNewButtons (val)
    -- upvalues: useLocalization (val), Constants (val), useLastInput (val)
    -- upvalues: FFlagAddTraversalHistoryReactMenuButtons (val), ContextActionService (val), UserInputService (val)
    -- upvalues: View (val), createMenuButtons (val)
    -- types: a1: table
    local v1 = React.useState(Utility:IsSmallTouchScreen())
    useSignalState(a1.getCanRespawn)

    local u15 = React.useRef(nil)
    local u19 = React.useRef(nil)

    if FFlagIEMFocusNavSupportNewButtons then
        local useEffect = React.useEffect
        local v2 = {a1.setResumeMenuButton}

        useEffect(
            function() -- Line: 82; upvalues: a1 (val), u19 (val)
                if a1.setResumeMenuButton then
                    a1.setResumeMenuButton(u19.current)
                end
            end,
            v2
        )
    end

    local u30, u31 = React.useBinding("")
    local u35, u36 = React.useBinding("")
    local u40, u41 = React.useBinding("")
    local u50 = useLocalization({
        LeaveGame = Constants.LeaveGameLocalizedKey,
        Respawn = Constants.RespawnLocalizedKey,
        Resume = Constants.ResumeLocalizedKey,
    })
    local v3 = useLastInput()
    local useMemo = React.useMemo
    local v4 = {u50, a1.onLeaveGame, a1.onRespawn, a1.onResume, a1.getCanRespawn}
    local u65 = useMemo(
        function()
            -- Line: 100
            -- upvalues: u50 (val), u30 (val), u31 (val), a1 (val), Constants (upval)
            -- upvalues: FFlagAddTraversalHistoryReactMenuButtons (upval), u15 (val), u35 (val), u36 (val), u40 (val)
            -- upvalues: u41 (val), FFlagIEMFocusNavSupportNewButtons (upval), u19 (val)
            return {
                {
                    name = "LeaveGameButton",
                    isEmphasized = false,
                    text = u50.LeaveGame,
                    hint = {
                        keyboard = "L",
                        keyboardButtonImage = "icons/controls/keys/key_l",
                        gamepadButton = Enum.KeyCode.ButtonX,
                        gamepadButtonImage = u30,
                        setGamepadButtonImage = u31,
                    },
                    getIsDisabled = function() -- Line: 113
                        return false
                    end,
                    onActivated = function() -- Line: 116; upvalues: a1 (upval), Constants (upval)
                        a1.onLeaveGame(Constants.AnalyticsMenuButtonSource)
                    end,
                    hotkeys = {Enum.KeyCode.L, Enum.KeyCode.ButtonX},
                    hotkeyFunc = function() -- Line: 120; upvalues: a1 (upval), Constants (upval)
                        a1.onLeaveGame(Constants.AnalyticsMenuHotkeySource)
                    end,
                    addTraversalHistoryMenu = if not FFlagAddTraversalHistoryReactMenuButtons then nil else true,
                    currentPageChangeSignal = if not FFlagAddTraversalHistoryReactMenuButtons then nil else a1.currentPageChangeSignal,
                    buttonRef = u15,
                },
                {
                    name = "ResetButton",
                    isEmphasized = false,
                    text = u50.Respawn,
                    hint = {
                        keyboard = "R",
                        keyboardButtonImage = "icons/controls/keys/key_r",
                        gamepadButton = Enum.KeyCode.ButtonY,
                        gamepadButtonImage = u35,
                        setGamepadButtonImage = u36,
                    },
                    getIsDisabled = function() -- Line: 138; upvalues: a1 (upval)
                        return not a1.getCanRespawn(false)
                    end,
                    onActivated = function() -- Line: 141; upvalues: a1 (upval), Constants (upval)
                        a1.onRespawn(Constants.AnalyticsMenuButtonSource)
                    end,
                    hotkeys = {Enum.KeyCode.R, Enum.KeyCode.ButtonY},
                    hotkeyFunc = function() -- Line: 145; upvalues: a1 (upval), Constants (upval)
                        a1.onRespawn(Constants.AnalyticsMenuHotkeySource)
                    end,
                },
                {
                    name = "ResumeButton",
                    isEmphasized = true,
                    text = u50.Resume,
                    hint = {
                        keyboard = "ESC",
                        keyboardButtonImage = "icons/controls/keys/key_esc",
                        gamepadButton = Enum.KeyCode.ButtonStart,
                        gamepadButtonImage = u40,
                        setGamepadButtonImage = u41,
                    },
                    getIsDisabled = function() -- Line: 160
                        return false
                    end,
                    onActivated = function() -- Line: 163; upvalues: a1 (upval), Constants (upval)
                        a1.onResume(Constants.AnalyticsMenuButtonSource)
                    end,
                    hotkeyFunc = function() -- Line: 166; upvalues: a1 (upval), Constants (upval)
                        a1.onResume(Constants.AnalyticsMenuHotkeySource)
                    end,
                    hotkeys = {Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart},
                    buttonRef = if not FFlagIEMFocusNavSupportNewButtons then nil else u19,
                },
            }
        end,
        v4
    )
    local u70 = React.useCallback(
        function(a1_2) -- Line: 175; upvalues: a1 (val), ContextActionService (upval); types: a1_2: table
            local hotkeyFunc, hotkeys, name, v1

            if not a1.getVisibility() then
                return
            end

            local v2 = #a1_2
            local v3 = a1_2

            for i = 1, v2 do
                if v3[i].hotkeyFunc ~= nil then
                    v1 = ContextActionService
                    name = v3[i].name
                    hotkeyFunc = v3[i].hotkeyFunc
                    hotkeys = v3[i].hotkeys

                    v1:BindCoreAction(name, hotkeyFunc, false, (unpack(hotkeys)))
                end
            end
        end,
        {}
    )
    local u75 = React.useCallback(
        function(a1) -- Line: 192; upvalues: ContextActionService (upval); types: a1: table
            local v1 = #a1

            for i = 1, v1 do
                ContextActionService:UnbindCoreAction(a1[i].name)
            end
        end,
        {}
    )
    local u80 = React.useCallback(
        function(a1_2)
            -- Line: 198
            -- upvalues: u75 (val), UserInputService (upval), a1 (val), u70 (val)
            -- types: a1_2: table
            local v1

            local function v2(a1, a2)
                -- Line: 199
                -- upvalues: u75 (upval), a1_2 (val)
                -- types: a1: function, a2: function
                return function() -- Line: 200; upvalues: a2 (val), u75 (upval), a1_2 (upval), a1 (val)
                    if not a2() then
                        u75(a1_2)
                        a1()
                    end
                end
            end

            local function v3(a1, a2)
                -- Line: 208
                -- upvalues: u75 (upval), a1_2 (val)
                -- types: a1: function, a2: function
                return function(a1_3, a2_2, a3) -- Line: 209; upvalues: a1 (val), a2 (val), u75 (upval), a1_2 (upval)
                    if a2_2 == Enum.UserInputState.Begin then
                        local u4 = a1
                        local u5 = a2

                        ;(function() -- Line: 200; upvalues: u5 (val), u75 (upval), a1_2 (upval), u4 (val)
                            if not u5() then
                                u75(a1_2)
                                u4()
                            end
                        end)()
                    end
                end
            end

            local v4 = #a1_2

            for i = 1, v4 do
                v1 = a1_2[i]
                local onActivated = a1_2[i].onActivated
                local getIsDisabled = a1_2[i].getIsDisabled

                function v1.onActivated()
                    -- Line: 200
                    -- upvalues: getIsDisabled (val), u75 (upval), a1_2 (val), onActivated (val)
                    if not getIsDisabled() then
                        u75(a1_2)
                        onActivated()
                    end
                end

                v1 = a1_2[i]
                local hotkeyFunc = a1_2[i].hotkeyFunc
                local getIsDisabled_2 = a1_2[i].getIsDisabled

                function v1.hotkeyFunc(a1, a2, a3)
                    -- Line: 209
                    -- upvalues: hotkeyFunc (val), getIsDisabled_2 (val), u75 (upval), a1_2 (val)
                    if a2 == Enum.UserInputState.Begin then
                        local u4 = hotkeyFunc
                        local u5 = getIsDisabled_2

                        ;(function() -- Line: 200; upvalues: u5 (val), u75 (upval), a1_2 (upval), u4 (val)
                            if not u5() then
                                u75(a1_2)
                                u4()
                            end
                        end)()
                    end
                end

                a1_2[i].hint.setGamepadButtonImage(UserInputService:GetImageForKeyCode(a1_2[i].hint.gamepadButton))
            end

            a1.setAddMenuKeyBindings(function() -- Line: 224; upvalues: u70 (upval), a1_2 (val)
                u70(a1_2)
            end)

            a1.setRemoveMenuKeyBindings(function() -- Line: 227; upvalues: u75 (upval), a1_2 (val)
                u75(a1_2)
            end)

            return a1_2
        end,
        {}
    )
    local v5 = {u65}
    local u86 = React.useMemo(
        function() -- Line: 234; upvalues: u80 (val), u65 (val)
            return u80(u65)
        end,
        v5
    )
    local v6 = {u86}

    React.useEffect(
        function() -- Line: 238; upvalues: UserInputService (upval), u86 (val)
            local u5 = UserInputService.GamepadConnected:Connect(function()
                -- Line: 239
                -- upvalues: u86 (upval), UserInputService (upval)
                local v1 = #u86

                for i = 1, v1 do
                    u86[i].hint.setGamepadButtonImage(UserInputService:GetImageForKeyCode(u86[i].hint.gamepadButton))
                end
            end)
            return function() -- Line: 247; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v6
    )

    return React.createElement(
        View,
        {
            tag = {
                ["size-full row align-y-center"] = true,
                ["gap-small"] = not v1,
                ["gap-xsmall"] = v1,
            },
        },
        (createMenuButtons(u86, v3, v1))
    )
end