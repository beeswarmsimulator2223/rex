-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ExpandableText
-- Decompile time: 15.17 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Text = Foundation.Text
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local useProperty = require(Parent.GuiObjectUtils).useProperty
local useTokens = Foundation.Hooks.useTokens
local SignalsReact = require(Parent.SignalsReact)
local TextSize = require(Parent.TextSize)
local Cryo = require(Parent.Cryo)
local u36 = {Selectable = true}

local function u37() -- Line: 18
end

local u38 = {affordance = Foundation.Enums.StateLayerAffordance.None}

local function getCompactLineMeasureText(a1) -- Line: 46; types: a1: number
    if a1 <= 0 then
        return ""
    end

    local v1 = {}

    for i = 1, a1 do
        table.insert(v1, "A")
    end

    return (table.concat(v1, "\n"))
end

local function calculateBlankLineAdjustedHeight(a1, a2, a3, a4)
    -- Line: 61
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = if not (a2 > 0) then 0 else if not (a1 > 0) then 0 else a1 / a2

    if v1 > 0 and a3 > 0 and math.floor(a3 / v1 + 0.5) + 1 == a2 then
        local v2 = a1 + v1

        if v2 < a4 then
            return (math.ceil(v2))
        end
    end

    return a1
end

return React.memo(function(a1)
    -- Line: 81
    -- upvalues: SignalsReact (val), TextSize (val), useTokens (val), Cryo (val), React (val), ControlState (val)
    -- upvalues: useLocalization (val), useProperty (val), View (val), u36 (val), u37 (val), u38 (val), Text (val)
    -- upvalues: getCompactLineMeasureText (val)
    -- types: a1: table
    local u66, v1, v2
    local u7 = (a1.text or ""):gsub("[\r\n]+$", "")
    local v3 = SignalsReact.useSignalState(function(a1) -- Line: 84; upvalues: TextSize (upval)
        return TextSize.getTextSizeStore(a1).getTextSizeOffset(a1)
    end)
    local v4 = useTokens()
    local fontStyle = a1.fontStyle or v4.Typography.CaptionLarge
    local v5 = Cryo.Dictionary.join(
        fontStyle,
        {FontSize = fontStyle.FontSize + v3}
    )
    local textStyle = a1.textStyle

    if not textStyle then
        textStyle = v4.Color.Content.Default
    end

    local v6 = a1.compactNumberOfLines or 3
    local pressedTextStyle = a1.pressedTextStyle

    if not pressedTextStyle then
        pressedTextStyle = v4.Color.Content.Muted
    end

    local v7, v8 = React.useBinding(ControlState.Default)
    local v9 = v8
    local v10 = v7:map(function(a1)
        -- Line: 101
        -- upvalues: ControlState (upval), pressedTextStyle (val), textStyle (val)
        -- types: a1: string
        if a1 ~= ControlState.Pressed and a1 ~= ControlState.SelectedPressed then
            return textStyle
        end

        return pressedTextStyle
    end)
    v7, u66 = React.useState(a1.expandedInitially or false)
    local useCallback = React.useCallback
    local v11 = {a1.onExpandChanged}
    local v12 = useCallback(
        function() -- Line: 110; upvalues: u66 (val), a1 (val)
            u66(function(a1_2) -- Line: 111; upvalues: a1 (upval)
                local v1 = not a1_2

                if a1.onExpandChanged then
                    a1.onExpandChanged(v1)
                end

                return v1
            end)
        end,
        v11
    )
    local v13 = useLocalization({
        moreText = "CommonUI.Features.Action.MoreLowercase",
        lessText = "CommonUI.Features.Action.LessLowercase",
    })
    v11 = React.useRef(nil)
    local v14 = useProperty(v11, "AbsoluteSize")
    local v15 = React.useRef(nil)
    local v16 = useProperty(v15, "AbsoluteSize")
    local v17 = React.useRef(nil)
    local v18 = useProperty(v17, "AbsoluteSize")
    local v19 = v14 and 0 < v14.X
    local Y = v18 and v18.Y or 0
    local Y_2 = v16 and v16.Y or 0
    local v20 = Y_2
    local v21 = React.useRef(nil)
    local v22 = useProperty(v21, "AbsoluteSize")
    local useMemo = React.useMemo
    local v23 = {u7, a1.avoidBlankLineClip}
    local v24 = useMemo(
        function() -- Line: 147; upvalues: a1 (val), u7 (val)
            if not a1.avoidBlankLineClip then
                return nil
            end

            local v1 = u7:find("\n\n")

            if not v1 then
                return nil
            end

            return u7:sub(1, v1 - 1)
        end,
        v23
    )

    if v24 then
        local Y_3 = v22 and v22.Y or 0
        v1 = if not (v6 > 0) then 0 else if not (Y_2 > 0) then 0 else Y_2 / v6

        if not (v1 > 0) or not (Y_3 > 0) or math.floor(Y_3 / v1 + 0.5) + 1 ~= v6 then
            v20 = Y_2
        else
            v2 = Y_2 + v1
            v20 = if not (v2 < Y) then Y_2 else math.ceil(v2)
        end
    end

    local v25 = not a1.expandedInitially and v20 + 1 < Y
    v1 = v7 or not v25
    v23 = Y
    local lessText = v13.lessText

    if v25 and not v7 then
        v23 = v20
        lessText = v13.moreText
    end

    if u7 == "" then
        return nil
    end

    v2 = if not v1 then
        {Size = UDim2.new(1, 0, 0, (math.ceil(v23)))}
    else
        {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}
    local createElement = React.createElement
    local v26 = {tag = "col size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    v26.selection = if a1.selectable == false then nil else u36
    v26.onActivated = if a1.selectable == false then nil else u37
    v26.stateLayer = if a1.selectable == false then nil else u38
    v26.ref = v11
    local v27 = {
        TextContent = if not v19 then
            nil
        else
            if v1 then
                React.createElement(
                    Text,
                    Cryo.Dictionary.join(
                        {
                            LayoutOrder = 1,
                            TextWrapped = true,
                            Text = u7,
                            fontStyle = v5,
                            textStyle = if not v25 then textStyle else v10,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            ClipsDescendants = if not v25 then nil else not v7,
                            onActivated = if not v25 then nil else v12,
                            onStateChanged = if not v25 then nil else v9,
                            selection = if not v25 then nil else {Selectable = false},
                            stateLayer = if not v25 then nil else u38,
                        },
                        v2
                    )
                )
            else
                if not (v23 > 0) then
                    nil
                else
                    React.createElement(
                        Text,
                        Cryo.Dictionary.join(
                            {
                                LayoutOrder = 1,
                                TextWrapped = true,
                                Text = u7,
                                fontStyle = v5,
                                textStyle = if not v25 then textStyle else v10,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                ClipsDescendants = if not v25 then nil else not v7,
                                onActivated = if not v25 then nil else v12,
                                onStateChanged = if not v25 then nil else v9,
                                selection = if not v25 then nil else {Selectable = false},
                                stateLayer = if not v25 then nil else u38,
                            },
                            v2
                        )
                    ),
    }
    v27.ToggleExpandButton = if not v25 then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy radius-small",
                RichText = true,
                Text = ("<u><b>%*</b></u>"):format(lessText),
                fontStyle = v5,
                textStyle = v4.Color.Content.Emphasis,
                onActivated = v12,
            }
        )
    v27.CompactTextMeasure = React.createElement(
        Text,
        {
            Visible = false,
            IgnoreLayout = true,
            LayoutOrder = 3,
            TextWrapped = true,
            ref = v15,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = getCompactLineMeasureText(v6),
            fontStyle = v5,
            textStyle = textStyle,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )
    v27.FullTextMeasure = React.createElement(
        Text,
        {
            Visible = false,
            IgnoreLayout = true,
            LayoutOrder = 4,
            TextWrapped = true,
            ref = v17,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = u7,
            fontStyle = v5,
            textStyle = textStyle,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )
    v27.PrefixMeasure = if not v24 then
        nil
    else
        React.createElement(
            Text,
            {
                Visible = false,
                IgnoreLayout = true,
                LayoutOrder = 5,
                TextWrapped = true,
                ref = v21,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = v24,
                fontStyle = v5,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            }
        )

    return createElement(View, v26, v27)
end)