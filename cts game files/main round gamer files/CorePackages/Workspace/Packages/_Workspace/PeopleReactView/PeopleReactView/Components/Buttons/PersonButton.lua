-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Buttons.PersonButton
-- Decompile time: 13.17 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local PeopleService = require(Parent.PeopleService)
local View = Foundation.View
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local useSignalState = SignalsReact.useSignalState
local GetFFlagAddPeoplePageCardLayout = (PeopleService.getService("Flags")).GetFFlagAddPeoplePageCardLayout

local function useIconName(a1, a2, a3) -- Line: 44; upvalues: React (val); types: a2: string, a3: boolean
    return React.useMemo(
        function() -- Line: 45; upvalues: a1 (val), a2 (val), a3 (val)
            if a1.animatedIcon then
                return a2
            end

            if not a1.icon then
                return ""
            end

            if a1.icon.off and a1.buttonState then
                if a3 then
                    return a1.icon.off
                end

                return a1.icon.on
            end

            return a1.icon.on
        end,
        {a2, a3, a1.icon, a1.animatedIcon, a1.buttonState}
    )
end

local function useTransparency(a1, a2) -- Line: 62; upvalues: React (val); types: a1: boolean
    return React.useMemo(
        function() -- Line: 63; upvalues: a1 (val), a2 (val)
            if a1 then
                return a2.Color.Common.Shadow.Transparency
            end

            return nil
        end,
        {a1}
    )
end

local function useButtonSize(a1, a2) -- Line: 72; upvalues: React (val); types: a1: boolean
    return React.useMemo(
        function() -- Line: 73; upvalues: a1 (val), a2 (val)
            if a1 then
                return UDim2.fromOffset(a2.Size.Size_1800 * 2, a2.Size.Size_1000)
            end

            return UDim2.fromOffset(a2.Size.Size_1000, a2.Size.Size_1000)
        end,
        {a1}
    )
end

local function MemoizedIconElement(a1)
    -- Line: 82
    -- upvalues: useTokens (val), useSignalState (val), Signals (val), useIconName (val), React (val), IconButton (val)
    -- upvalues: IconSize (val), ButtonVariant (val), Icon (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = useSignalState(a1.animatedIcon or Signals.createSignal(""))
    local v2 = useSignalState(a1.buttonState or Signals.createSignal(false))
    local u31 = useSignalState(a1.isGrayedOut or Signals.createSignal(false))
    local u40 = useIconName(a1, v1, v2)
    local v3 = {u31}
    local v4 = React.useMemo(
        function() -- Line: 63; upvalues: u31 (val), u2 (val)
            if u31 then
                return u2.Color.Common.Shadow.Transparency
            end

            return nil
        end,
        v3
    )
    local u52 = if not a1.isBuilderIcon then v4 else nil

    return React.useMemo(
        function()
            -- Line: 105
            -- upvalues: u40 (val), a1 (val), React (upval), IconButton (upval), IconSize (upval), ButtonVariant (upval)
            -- upvalues: u31 (val), Icon (upval), u52 (val)
            if u40 and u40 ~= "" then
                if a1.isBuilderIcon then
                    return (React.createElement(
                        IconButton,
                        {
                            Selectable = false,
                            icon = u40,
                            size = IconSize.Medium,
                            LayoutOrder = a1.LayoutOrder,
                            variant = ButtonVariant.Utility,
                            isDisabled = u31,
                            onActivated = a1.onActivated,
                            ref = a1.onMount,
                        }
                    ))
                end

                return (React.createElement(
                    Icon,
                    {
                        name = u40,
                        size = IconSize.Medium,
                        LayoutOrder = a1.LayoutOrder,
                        style = {Transparency = u52},
                    }
                ))
            end

            return nil
        end,
        {
            a1.isBuilderIcon,
            u40,
            a1.LayoutOrder,
            u31,
            a1.onActivated,
            a1.onMount,
            u52,
        }
    )
end

local function createTextElement(a1, a2, a3, a4, a5)
    -- Line: 140
    -- upvalues: React (val), Button (val), FillBehavior (val), ButtonVariant (val)
    -- types: a1: string, a2: boolean?, a4: function, a5: number
    if not a1 then
        return nil
    end

    return React.createElement(
        Button,
        {
            Selectable = false,
            text = a1,
            fillBehavior = FillBehavior.Fill,
            variant = if not a2 then a3 else ButtonVariant.Text,
            onActivated = a4,
            LayoutOrder = a5,
        }
    )
end

return function(a1)
    -- Line: 161
    -- upvalues: useTokens (val), useSignalState (val), Signals (val), React (val), useCursor (val), Button (val)
    -- upvalues: FillBehavior (val), ButtonVariant (val), View (val), GetFFlagAddPeoplePageCardLayout (val)
    -- upvalues: MemoizedIconElement (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local v2 = useSignalState(a1.isDisabled or Signals.createSignal(false))
    local v3 = useSignalState(not (type(a1.text) ~= "function") and a1.text or Signals.createSignal(a1.text))
    local v4 = useSignalState(not (type(a1.buttonVariant) ~= "function") and a1.buttonVariant or Signals.createSignal(a1.buttonVariant))
    local u45 = a1.text ~= nil
    local v5 = {u45}
    local v6 = React.useMemo(
        function() -- Line: 73; upvalues: u45 (val), u2 (val)
            if u45 then
                return UDim2.fromOffset(u2.Size.Size_1800 * 2, u2.Size.Size_1000)
            end

            return UDim2.fromOffset(u2.Size.Size_1000, u2.Size.Size_1000)
        end,
        v5
    )
    local v7 = useCursor({
        radius = UDim.new(0, u2.Radius.Medium),
        offset = u2.Size.Size_150,
        borderWidth = u2.Stroke.Thicker,
    })
    local onActivated = a1.onActivated
    local v8 = if v3 then
        React.createElement(
            Button,
            {
                Selectable = false,
                LayoutOrder = 2,
                text = v3,
                fillBehavior = FillBehavior.Fill,
                variant = if not v2 then v4 else ButtonVariant.Text,
                onActivated = onActivated,
            }
        )
    else
        nil
    local createElement_2 = React.createElement
    local v9 = {}

    if not GetFFlagAddPeoplePageCardLayout() then
        v1 = {["radius-medium row align-y-center align-x-center"] = a1.text ~= nil}
        v1["radius-medium row align-y-center align-x-center bg-action-standard"] = a1.text == nil
    else
        v1 = {
            ["radius-medium row align-y-center align-x-center"] = true,
            ["bg-action-standard"] = not a1.text and not a1.isBackgroundTransparent,
        }
    end

    v9.tag = v1
    v9.Size = v6
    v9.LayoutOrder = a1.LayoutOrder
    v9.onActivated = a1.onActivated
    v9.isDisabled = v2
    v9.selection = {SelectionImageObject = v7}
    v9.ref = a1.onMount

    return createElement_2(
        View,
        v9,
        {
            Icon = React.createElement(
                MemoizedIconElement,
                {
                    icon = a1.icon,
                    animatedIcon = a1.animatedIcon,
                    buttonState = a1.buttonState,
                    LayoutOrder = a1.LayoutOrder,
                    isGrayedOut = a1.isGrayedOut,
                    isBuilderIcon = a1.isBuilderIcon,
                    onActivated = a1.onActivated,
                    onMount = a1.onMount,
                }
            ),
            Text = v8,
        }
    )
end