-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.MenuButtons.MenuButton
-- Decompile time: 15.06 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local PopoverSide = Foundation.Enums.PopoverSide
local TraversalHistoryMenu = require(RobloxGui.Modules.Settings.Components.Traversal.TraversalHistoryMenu)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagAddTraversalHistoryReactMenuButtons = require(RobloxGui.Modules.Settings.Flags.FFlagAddTraversalHistoryReactMenuButtons)
local FFlagIEMFocusNavSupportNewButtons = require(RobloxGui.Modules.Settings.Flags.FFlagIEMFocusNavSupportNewButtons)
local FFlagGamepadIconSupportCheck = SharedFlags.FFlagGamepadIconSupportCheck

local function v1(a1) -- Line: 45; types: a1: number
    return a1 + (1 - a1) * 0.5
end

local function KeyLabelIcon(a1, a2)
    -- Line: 49
    -- upvalues: useTokens (val), React (val), View (val), Text (val)
    -- types: a1: string?, a2: boolean
    local Transparency_2, Transparency_4
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {LayoutOrder = 1, tag = "size-1000-700 row align-x-center align-y-center radius-medium"}
    local v3 = {Color3 = v1.Color.ActionStandard.Background.Color3}

    if not a2 then
        Transparency_2 = v1.Color.ActionStandard.Background.Transparency
    else
        local Transparency = v1.Color.ActionStandard.Background.Transparency
        Transparency_2 = Transparency + (1 - Transparency) * 0.5
    end

    v3.Transparency = Transparency_2
    v2.backgroundStyle = v3
    v3 = {}
    local createElement_2 = React.createElement
    local v4 = {tag = "text-title-small", Text = a1}
    local v5 = {Color3 = v1.Color.ActionStandard.Foreground.Color3}

    if not a2 then
        Transparency_4 = v1.Color.ActionStandard.Foreground.Transparency
    else
        local Transparency_3 = v1.Color.ActionStandard.Foreground.Transparency
        Transparency_4 = Transparency_3 + (1 - Transparency_3) * 0.5
    end

    v5.Transparency = Transparency_4
    v4.textStyle = v5
    v3.HotkeyText = createElement_2(Text, v4)

    return createElement(View, v2, v3)
end

local function Hint(a1)
    -- Line: 71
    -- upvalues: Utility (val), Responsive (val), React (val), Image (val), KeyLabelIcon (val)
    if Utility:IsSmallTouchScreen() then
        return nil
    end

    if a1.lastInput ~= Responsive.Input.Pointer
        and a1.lastInput ~= Responsive.Input.Directional then
        if a1.lastInput == Responsive.Input.Pointer then
            return KeyLabelIcon(a1.keyboardHint, a1.isDisabled)
        end

        if a1.lastInput == Responsive.Input.Directional then
            return React.createElement(
                Image,
                {
                    Image = a1.gamepadButtonImageHint,
                    imageStyle = {
                        Color3 = a1.foregroundStyle.Color3,
                        Transparency = if not a1.isDisabled then a1.foregroundStyle.Transparency else 0.5,
                    },
                    tag = {["size-600"] = not a1.isSmall, ["size-500"] = a1.isSmall},
                }
            )
        end

        return nil
    end

    local v1 = a1.lastInput ~= Responsive.Input.Directional
    local createElement_2 = React.createElement
    local v2 = {}
    local gamepadButtonImageHint = if a1.lastInput ~= Responsive.Input.Directional then
        a1.keyboardButtonImageHint
    else
        a1.gamepadButtonImageHint
    v2.Image = gamepadButtonImageHint
    v2.imageStyle = {
        Color3 = a1.foregroundStyle.Color3,
        Transparency = if not a1.isDisabled then a1.foregroundStyle.Transparency else 0.5,
    }
    v2.tag = {
        ["size-700"] = not v1 and a1.isSmall,
        ["size-800"] = not v1 and not a1.isSmall,
        ["size-900"] = v1 and a1.isSmall,
        ["size-1000"] = v1 and not a1.isSmall,
    }

    return createElement_2(Image, v2)
end

local function ButtonText(a1) -- Line: 109; upvalues: React (val), Text (val)
    return React.createElement(
        Text,
        {
            LayoutOrder = 2,
            Text = a1.text,
            textStyle = {
                Color3 = a1.foregroundStyle.Color3,
                Transparency = if not a1.isDisabled then a1.foregroundStyle.Transparency else 0.5,
            },
            tag = {
                ["auto-x"] = true,
                ["text-title-medium"] = not a1.isSmall,
                ["text-title-small"] = a1.isSmall,
                ["content-action-standard"] = not a1.isEmphasized,
                ["content-action-soft-emphasis"] = a1.isEmphasized,
            },
        }
    )
end

local function supportsButton(a1, a2)
    -- Line: 144
    -- upvalues: FFlagGamepadIconSupportCheck (val), Responsive (val), UserInputService (val)
    -- types: a1: string
    if FFlagGamepadIconSupportCheck and a2 and a1 == Responsive.Input.Directional then
        return UserInputService:GamepadSupports(UserInputService:GetLastInputType(), a2)
    end

    return true
end

return React.memo(function(a1)
    -- Line: 151
    -- upvalues: useTokens (val), FFlagIEMFocusNavSupportNewButtons (val)
    -- upvalues: FFlagAddTraversalHistoryReactMenuButtons (val), React (val), supportsButton (val)
    -- upvalues: FFlagGamepadIconSupportCheck (val), UserInputService (val), Responsive (val), View (val), Hint (val)
    -- upvalues: ButtonText (val), Utility (val), Image (val), KeyLabelIcon (val), Text (val)
    -- upvalues: TraversalHistoryMenu (val), PopoverSide (val)
    -- types: a1: table
    local Transparency_2, createElement_6, gamepadButtonImageHint, v1, v2
    local v3 = useTokens()
    local buttonRef = if not FFlagIEMFocusNavSupportNewButtons then
        if not FFlagAddTraversalHistoryReactMenuButtons then nil else React.useRef(nil)
    else
        a1.buttonRef
    local Background = if not a1.isEmphasized then
        v3.Color.ActionStandard.Background
    else
        v3.Color.ActionSoftEmphasis.Background
    local Foreground = if not a1.isEmphasized then
        v3.Color.ActionStandard.Foreground
    else
        v3.Color.ActionSoftEmphasis.Foreground
    local v4, u37 = React.useState(supportsButton(a1.lastInput, a1.gamepadButton))
    local useEffect = React.useEffect
    local v5 = {a1.gamepadButton, a1.lastInput}

    useEffect(
        function()
            -- Line: 161
            -- upvalues: FFlagGamepadIconSupportCheck (upval), a1 (val), UserInputService (upval), u37 (val)
            -- upvalues: supportsButton (upval)
            local u10 = nil

            if FFlagGamepadIconSupportCheck and a1.gamepadButton then
                u10 = UserInputService.LastInputTypeChanged:Connect(function()
                    -- Line: 164
                    -- upvalues: u37 (upval), supportsButton (upval), a1 (upval)
                    u37(supportsButton(a1.lastInput, a1.gamepadButton))
                end)
            end

            return function() -- Line: 169; upvalues: u10 (ref)
                if u10 then
                    u10:Disconnect()
                end
            end
        end,
        v5
    )

    local v6 = a1.lastInput ~= Responsive.Input.Directional
    local createElement = React.createElement
    local v7 = {
        onActivated = a1.onActivated,
        isDisabled = a1.isDisabled,
        LayoutOrder = a1.layoutOrder,
    }
    local v8 = {Color3 = Background.Color3}

    if not a1.isDisabled then
        Transparency_2 = Background.Transparency
    else
        local Transparency = Background.Transparency
        Transparency_2 = Transparency + (1 - Transparency) * 0.5
    end

    v8.Transparency = Transparency_2
    v7.backgroundStyle = v8
    v7.tag = {
        ["fill auto-x row align-y-center align-x-center gap-small radius-medium"] = true,
        ["size-0-1200"] = not a1.isSmall,
        ["size-0-1000"] = a1.isSmall,
        ["bg-action-standard"] = not a1.isEmphasized,
        ["bg-action-soft-emphasis"] = a1.isEmphasized,
    }
    v7.ref = if FFlagAddTraversalHistoryReactMenuButtons then
        buttonRef
    else
        if not FFlagIEMFocusNavSupportNewButtons then nil else buttonRef
    v7.Selectable = if not FFlagIEMFocusNavSupportNewButtons then nil else true
    v8 = {}

    if not FFlagAddTraversalHistoryReactMenuButtons then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {tag = "auto-xy row align-y-center align-x-center grow gap-small"},
            {
                Hint = if not FFlagGamepadIconSupportCheck then
                    React.createElement(
                        Hint,
                        {
                            lastInput = a1.lastInput,
                            gamepadButtonImageHint = a1.gamepadButtonImageHint,
                            keyboardButtonImageHint = a1.keyboardButtonImageHint,
                            isDisabled = a1.isDisabled,
                            foregroundStyle = Foreground,
                            isSmall = a1.isSmall,
                        }
                    )
                else
                    if not v4 then
                        nil
                    else
                        React.createElement(
                            Hint,
                            {
                                lastInput = a1.lastInput,
                                gamepadButtonImageHint = a1.gamepadButtonImageHint,
                                keyboardButtonImageHint = a1.keyboardButtonImageHint,
                                isDisabled = a1.isDisabled,
                                foregroundStyle = Foreground,
                                isSmall = a1.isSmall,
                            }
                        ),
                ButtonText = React.createElement(
                    ButtonText,
                    {
                        text = a1.text,
                        isDisabled = a1.isDisabled,
                        foregroundStyle = Foreground,
                        isEmphasized = a1.isEmphasized,
                        isSmall = a1.isSmall,
                    }
                ),
            }
        )
    end

    v8.Button = v1

    if not FFlagGamepadIconSupportCheck then
        if FFlagAddTraversalHistoryReactMenuButtons or Utility:IsSmallTouchScreen() then
            v1 = nil
        elseif a1.lastInput == Responsive.Input.Pointer
            or a1.lastInput == Responsive.Input.Directional then
            createElement_6 = React.createElement
            v2 = {}
            gamepadButtonImageHint = if a1.lastInput ~= Responsive.Input.Directional then
                a1.keyboardButtonImageHint
            else
                a1.gamepadButtonImageHint
            v2.Image = gamepadButtonImageHint
            v2.imageStyle = {
                Color3 = Foreground.Color3,
                Transparency = if not a1.isDisabled then Foreground.Transparency else 0.5,
            }
            v2.tag = {
                ["size-700"] = not v6 and a1.isSmall,
                ["size-800"] = not v6 and not a1.isSmall,
                ["size-900"] = v6 and a1.isSmall,
                ["size-1000"] = v6 and not a1.isSmall,
            }
            v1 = createElement_6(Image, v2)
        else
            v1 = if a1.lastInput == Responsive.Input.Pointer then
                KeyLabelIcon(a1.keyboardHint, a1.isDisabled)
            else
                if a1.lastInput ~= Responsive.Input.Directional then
                    nil
                else
                    React.createElement(
                        Image,
                        {
                            Image = a1.gamepadButtonImageHint,
                            imageStyle = {
                                Color3 = Foreground.Color3,
                                Transparency = if not a1.isDisabled then Foreground.Transparency else 0.5,
                            },
                            tag = {["size-600"] = not a1.isSmall, ["size-500"] = a1.isSmall},
                        }
                    )
        end
    elseif not v4 or FFlagAddTraversalHistoryReactMenuButtons or Utility:IsSmallTouchScreen() then
        v1 = nil
    elseif a1.lastInput == Responsive.Input.Pointer
        or a1.lastInput == Responsive.Input.Directional then
        createElement_6 = React.createElement
        v2 = {}
        gamepadButtonImageHint = if a1.lastInput ~= Responsive.Input.Directional then
            a1.keyboardButtonImageHint
        else
            a1.gamepadButtonImageHint
        v2.Image = gamepadButtonImageHint
        v2.imageStyle = {
            Color3 = Foreground.Color3,
            Transparency = if not a1.isDisabled then Foreground.Transparency else 0.5,
        }
        v2.tag = {
            ["size-700"] = not v6 and a1.isSmall,
            ["size-800"] = not v6 and not a1.isSmall,
            ["size-900"] = v6 and a1.isSmall,
            ["size-1000"] = v6 and not a1.isSmall,
        }
        v1 = createElement_6(Image, v2)
    else
        v1 = if a1.lastInput == Responsive.Input.Pointer then
            KeyLabelIcon(a1.keyboardHint, a1.isDisabled)
        else
            if a1.lastInput ~= Responsive.Input.Directional then
                nil
            else
                React.createElement(
                    Image,
                    {
                        Image = a1.gamepadButtonImageHint,
                        imageStyle = {
                            Color3 = Foreground.Color3,
                            Transparency = if not a1.isDisabled then Foreground.Transparency else 0.5,
                        },
                        tag = {["size-600"] = not a1.isSmall, ["size-500"] = a1.isSmall},
                    }
                )
    end

    v8.Hint = v1
    v8.ButtonText = if FFlagAddTraversalHistoryReactMenuButtons then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = a1.text,
                textStyle = {
                    Color3 = Foreground.Color3,
                    Transparency = if not a1.isDisabled then Foreground.Transparency else 0.5,
                },
                tag = {
                    ["auto-x"] = true,
                    ["text-title-medium"] = not a1.isSmall,
                    ["text-title-small"] = a1.isSmall,
                    ["content-action-standard"] = not a1.isEmphasized,
                    ["content-action-soft-emphasis"] = a1.isEmphasized,
                },
            }
        )

    if not FFlagAddTraversalHistoryReactMenuButtons or not a1.addTraversalHistoryMenu then
        v1 = nil
    else
        local createElement_8 = React.createElement
        v2 = {
            idleButtonStateIsDown = true,
            isDarkOnDarkMode = true,
            anchorRef = buttonRef,
            currentPageChangeSignal = a1.currentPageChangeSignal,
        }
        local Bottom = if not a1.isSmall then PopoverSide.Top else PopoverSide.Bottom
        v2.menuSide = Bottom
        v1 = createElement_8(TraversalHistoryMenu, v2)
    end

    v8.TraversalHistoryMenu = v1

    return createElement(View, v7, v8)
end)