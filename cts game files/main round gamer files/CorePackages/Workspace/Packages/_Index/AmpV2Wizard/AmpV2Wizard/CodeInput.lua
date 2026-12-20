-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.CodeInput
-- Decompile time: 6.03 ms

local UserInputService = game:GetService("UserInputService")
local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local FFlagAmpV2WizardCodeInputAspectRatio = require(AmpV2Wizard.FFlagAmpV2WizardCodeInputAspectRatio)

local function noop(a1) -- Line: 45; types: a1: string
end

return function(a1)
    -- Line: 66
    -- upvalues: noop (val), useTokens (val), React (val), FFlagAmpV2WizardCodeInputAspectRatio (val)
    -- upvalues: UserInputService (val), View (val), Text (val)
    -- types: a1: table
    local createElement, v1, v2, v3, v4, v5, v6, v7, v8
    local value = a1.value
    local onChanged = a1.onChanged
    local onComplete = a1.onComplete

    if not onComplete then
        onComplete = noop
    end

    local isMasked = a1.isMasked
    local u8 = a1.length or 6
    local v9 = useTokens()
    local v10, u419 = React.useState(false)
    local u385 = React.useRef(nil)
    local u23 = React.useRef("")
    local v11 = nil
    local v12 = nil

    if FFlagAmpV2WizardCodeInputAspectRatio then
        local v13
        v13, v2 = React.useBinding(64)
        v11 = v13
        local u34 = v2
        v12 = React.useCallback(
            function(a1) -- Line: 83; upvalues: u34 (ref); types: a1: userdata
                u34((math.round(a1.AbsoluteSize.X * 1.3333333333333333)))
            end,
            {}
        )
    end

    local u303 = React.useCallback(
        function() -- Line: 88; upvalues: u385 (val), UserInputService (upval)
            local current = u385.current

            if current == nil then
                return
            end

            if UserInputService.OnScreenKeyboardVisible
                and UserInputService:GetFocusedTextBox() == current then
                return
            end

            current:ReleaseFocus()

            task.defer(function() -- Line: 101; upvalues: u385 (upval)
                local current = u385.current

                if current ~= nil then
                    current:CaptureFocus()
                end
            end)
        end,
        {}
    )
    local u51 = React.useCallback(
        function() -- Line: 109; upvalues: u385 (val)
            local current = u385.current

            if current ~= nil then
                current:ReleaseFocus()
            end
        end,
        {}
    )
    local v14 = {u303, u51}

    React.useImperativeHandle(
        a1.controlRef,
        function() -- Line: 116; upvalues: u303 (val), u51 (val)
            return {focus = u303, releaseFocus = u51}
        end,
        v14
    )

    local v15 = {u303}
    React.useEffect(
        function() -- Line: 123; upvalues: u303 (val)
            u303()
        end,
        v15
    )

    v15 = {onChanged, onComplete, u8}
    v2 = React.useCallback(
        function(a1)
            -- Line: 127
            -- upvalues: u8 (val), u23 (val), onChanged (val), onComplete (val)
            -- types: a1: userdata
            local v1 = a1.Text:gsub("%D", "")

            if u8 < #v1 then
                v1 = v1:sub(1, u8)
            end

            if a1.Text ~= v1 then
                a1.Text = v1
            end

            if v1 == u23.current then
                return
            end

            u23.current = v1
            onChanged(v1)

            if #v1 == u8 then
                a1:ReleaseFocus()
                onComplete(v1)
            end
        end,
        v15
    )
    local v16 = {}

    for i = 1, u8 do
        v3 = value:sub(i, i)
        v4 = v3 ~= ""
        v5 = v10 and i == #value + 1
        v6 = ("Box_%*"):format(i)
        createElement = React.createElement
        v7 = {
            tag = "col align-x-center align-y-center gap-small size-0-full padding-small radius-medium bg-shift-200",
            testId = "code-input-box",
            flexItem = {FlexMode = Enum.UIFlexMode.Fill},
        }
        v7.onAbsoluteSizeChanged = if not FFlagAmpV2WizardCodeInputAspectRatio then
            nil
        else
            if i ~= 1 then nil else v12
        v7.LayoutOrder = i
        v7.onActivated = u303
        v7.stroke = if not v5 then
            nil
        else
            {
                Color = v9.Color.System.Emphasis.Color3,
                Transparency = v9.Color.System.Emphasis.Transparency,
                Thickness = v9.Stroke.Thick,
            }
        v8 = {
            Digit = if not v4 or isMasked then
                nil
            else
                React.createElement(
                    Text,
                    {tag = "auto-xy text-title-large content-emphasis", Text = v3}
                ),
        }
        v8.Dot = if not v4 or not isMasked then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "radius-circle",
                    Size = UDim2.fromOffset(8, 8),
                    backgroundStyle = v9.Color.Content.Emphasis,
                }
            )
        v16[v6] = (createElement(View, v7, v8))
    end

    local createElement_4 = React.createElement
    local v17 = {tag = "size-full-0"}
    v3 = if not FFlagAmpV2WizardCodeInputAspectRatio then
        UDim2.new(1, 0, 0, 64)
    else
        if v11 == nil then
            UDim2.new(1, 0, 0, 64)
        else
            v11:map(function(a1) -- Line: 199; types: a1: number
                return UDim2.new(1, 0, 0, a1)
            end)
    v17.Size = v3
    v17.LayoutOrder = v1.LayoutOrder
    v3 = {
        Boxes = React.createElement(
            View,
            {tag = "row gap-medium size-full"},
            v16
        ),
    }
    local createElement_5 = React.createElement
    v6 = {
        Size = UDim2.fromOffset(1, 1),
        BackgroundTransparency = 1,
        TextTransparency = 1,
        TextSize = 1,
        Text = value,
        ClearTextOnFocus = false,
        ManualFocusRelease = true,
        OverlayNativeInput = true,
        TextInputType = Enum.TextInputType.Number,
        ref = u385,
        [React.Change.Text] = v2,
    }

    v6[React.Event.Focused] = function() -- Line: 220; upvalues: u419 (val)
        u419(true)
    end

    v6[React.Event.FocusLost] = function() -- Line: 223; upvalues: u419 (val)
        u419(false)
    end

    v3.HiddenInput = createElement_5("TextBox", v6)

    return createElement_4(View, v17, v3)
end