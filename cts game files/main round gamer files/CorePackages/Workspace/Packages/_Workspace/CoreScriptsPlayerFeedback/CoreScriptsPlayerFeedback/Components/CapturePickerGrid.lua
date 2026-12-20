-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.CapturePickerGrid
-- Decompile time: 15.26 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(CoreScriptsPlayerFeedback.CaptureTypes)

local getCaptureKey = require(CoreScriptsPlayerFeedback.Utils.getCaptureKey)
local u32 = React.memo(function(a1) -- Line: 28; upvalues: React (val), Checkbox (val); types: a1: table
    local capture = a1.capture
    local v1 = capture.CaptureType == Enum.CaptureType.Video
    local u9 = a1.isDisabled == true

    return React.createElement(
        "ImageButton",
        {
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Image = "",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromScale(1, 1),
            [React.Event.Activated] = React.useCallback(
                function() -- Line: 46; upvalues: a1 (val)
                    a1.onPreview()
                end,
                {a1.onPreview}
            ),
        },
        {
            DisabledOverlay = if not u9 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 0.5,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                        Size = UDim2.fromScale(1, 1),
                    }
                ),
            Preview = if v1 then
                nil
            else
                React.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 1,
                        ImageContent = Content.fromObject(capture),
                        ScaleType = Enum.ScaleType.Crop,
                        Size = UDim2.fromScale(1, 1),
                    }
                ),
            CheckboxOverlay = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
                {
                    Checkbox = React.createElement(
                        Checkbox,
                        {
                            label = "",
                            AnchorPoint = Vector2.new(1, 0),
                            isChecked = a1.isSelected,
                            onActivated = React.useCallback(
                                function() -- Line: 40; upvalues: u9 (val), a1 (val)
                                    if not u9 then
                                        a1.onToggle()
                                    end
                                end,
                                {u9, a1.onToggle}
                            ),
                            Position = UDim2.new(1, -4, 0, 4),
                        }
                    ),
                }
            ),
        }
    )
end)

return (React.memo(function(a1)
    -- Line: 107
    -- upvalues: useLocalization (val), React (val), getCaptureKey (val), u32 (val), View (val), Text (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local v1, v2
    local v3 = 0

    for i, j in a1.selectedKeys do
        if j then
            v3 = v3 + 1
        end
    end

    local v4 = a1.maxSelections <= v3
    local v5 = useLocalization({
        loading = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Loading",
        empty = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Empty",
        selectionHint = {
            "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Picker.NumSelected",
            count = tostring(v3),
            max = tostring(a1.maxSelections),
        },
    })
    local v6 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
            }
        ),
    }
    v6.UIGridLayout = React.createElement(
        "UIGridLayout",
        {
            CellPadding = UDim2.new(0, 4, 0, 4),
            CellSize = UDim2.new(0.3333333333333333, -3, 0, 100),
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local v7 = nil
    local v8 = nil

    for k, n in a1.captures, v7, v8 do
        v1 = getCaptureKey(n)
        v2 = a1.selectedKeys[v1] == true
        v6[v1] = (React.createElement(
            u32,
            {
                capture = n,
                isSelected = v2,
                isDisabled = v4 and not v2,
                onToggle = function() -- Line: 153; upvalues: a1 (val), n (val)
                    a1.onToggle(n)
                end,
                onPreview = function() -- Line: 156; upvalues: a1 (val), n (val)
                    a1.onPreview(n)
                end,
                LayoutOrder = k,
            }
        ))
    end

    local createElement_3 = React.createElement
    v8 = {tag = "col gap-small size-full-0 auto-y", Size = UDim2.new(1, 0, 0, 360)}
    local v9 = {
        Hint = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-right content-muted",
                LayoutOrder = 1,
                Text = v5.selectionHint,
            }
        ),
    }
    local createElement_5 = React.createElement
    v2 = {
        tag = "fill size-full-0",
        LayoutOrder = 2,
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = ScrollBarVisibility.Auto,
        },
        onCanvasPositionChanged = function(a1_2) -- Line: 180; upvalues: a1 (val); types: a1_2: userdata
            if a1.hasMore and not a1.isLoading then
                local Y = a1_2.AbsoluteCanvasSize.Y
                local Y_2 = a1_2.AbsoluteWindowSize.Y

                if Y <= Y_2 then
                    return
                end

                if Y - Y_2 - a1_2.CanvasPosition.Y <= 20 then
                    a1.onLoadMore()
                end
            end
        end,
    }
    local v10 = {}
    local createElement_6 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, -12, 0, 0),
    }
    local v12 = {}
    local v13 = if not a1.isLoading then
        if #a1.captures ~= 0 then
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                v6
            )
        else
            React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-medium text-align-x-center content-muted",
                    Text = v5.empty,
                }
            )
    else
        if #a1.captures == 0 then
            React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-medium text-align-x-center content-muted",
                    Text = v5.loading,
                }
            )
        else
            if #a1.captures ~= 0 then
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(1, 0, 0, 0),
                    },
                    v6
                )
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-align-x-center content-muted",
                        Text = v5.empty,
                    }
                )
    v12.Grid = v13
    v10.Content = createElement_6("Frame", v11, v12)
    v9.Scroll = createElement_5(ScrollView, v2, v10)

    return createElement_3(View, v8, v9)
end))