-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.Filters.CheckboxButtonItem
-- Decompile time: 14.85 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local Text = Foundation.Text
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Focusable = (require(Parent.RoactGamepad)).Focusable
local ExpandingFrame = require(script.Parent.ExpandingFrame)
local FFlagAXCatalogSpecialFeaturesFilter = (require(Parent.AvatarExperienceFlags)).FFlagAXCatalogSpecialFeaturesFilter

local function CheckboxButtonItem(a1)
    -- Line: 75
    -- upvalues: useTokens (val), useStyle (val), React (val), FFlagAXCatalogSpecialFeaturesFilter (val), View (val)
    -- upvalues: StyledTextLabel (val), Text (val), Focusable (val), Checkbox (val), InputSize (val)
    -- upvalues: ExpandingFrame (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = useStyle()
    local useCallback = React.useCallback
    local v2 = {a1.onActivated, a1.id}
    local v3 = useCallback(
        function() -- Line: 78; upvalues: a1 (val)
            if a1.onActivated then
                a1.onActivated(a1.id)
            end
        end,
        v2
    )
    local itemHeight = a1.itemHeight

    if not itemHeight then
        itemHeight = u2.Size.Size_900
    end

    local u18 = React.useRef(nil)
    local v4, u24 = React.useBinding(itemHeight)
    local useCallback_2 = React.useCallback
    local v5 = {itemHeight, a1.hideDivider, u24, a1.onHeightChanged}
    local u35 = useCallback_2(
        function(a1_2)
            -- Line: 90
            -- upvalues: itemHeight (val), a1 (val), FFlagAXCatalogSpecialFeaturesFilter (upval), u2 (val), u24 (val)
            -- types: a1_2: userdata?
            local v1 = itemHeight

            if a1_2 then
                v1 = v1 + a1_2.AbsoluteSize.Y
            end

            if not a1.hideDivider then
                v1 = v1 + (if not FFlagAXCatalogSpecialFeaturesFilter then u2.Size.Size_50 else 1)
            end

            u24(v1)

            if a1.onHeightChanged then
                a1.onHeightChanged(v1)
            end
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 104; upvalues: u35 (val), u18 (val)
            u35(u18.current)
        end,
        {}
    )

    local expandedView = a1.expandedView and a1.isSelected == true
    v5 = nil

    if FFlagAXCatalogSpecialFeaturesFilter and not a1.hideDivider then
        v5 = React.createElement(
            "Frame",
            {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 1),
            },
            {
                Line = React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -12, 0, 0),
                        Size = UDim2.new(1, -24, 1, 0),
                        BackgroundColor3 = u2.Color.Stroke.Emphasis.Color3,
                        BackgroundTransparency = u2.Color.Stroke.Emphasis.Transparency,
                    }
                ),
            }
        )
    end

    local createElement_3 = React.createElement
    local v6 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = v4:map(function(a1) -- Line: 133
            return UDim2.new(1, 0, 0, a1)
        end),
        LayoutOrder = a1.layoutOrder,
        ref = a1.frameRef,
        NextSelectionLeft = a1.NextSelectionLeft,
        NextSelectionRight = a1.NextSelectionRight,
        NextSelectionUp = a1.NextSelectionUp,
        NextSelectionDown = a1.NextSelectionDown,
    }
    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            }
        ),
    }
    local createElement_5 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        Size = if not FFlagAXCatalogSpecialFeaturesFilter then nil else UDim2.new(1, 0, 0, itemHeight),
    }
    v8.tag = if not FFlagAXCatalogSpecialFeaturesFilter then
        "size-full row items-center padding-left-large padding-y-medium padding-right-none"
    else
        "row items-center"
    v8.padding = if not FFlagAXCatalogSpecialFeaturesFilter then
        nil
    else
        {
            left = UDim.new(0, 24),
            top = UDim.new(0, 12),
            bottom = UDim.new(0, 12),
            right = UDim.new(0, 12),
        }
    v8.ref = a1.defaultChildRef
    v8.NextSelectionDown = if not expandedView then nil else u18
    v8.SelectionImageObject = a1.SelectionImageObject
    local v9 = {}
    local createElement_6 = React.createElement
    local v10 = {}
    local v11 = if not FFlagAXCatalogSpecialFeaturesFilter then
        UDim2.new(1, -u2.Size.Size_400 - u2.Size.Size_400, 1, 0)
    else
        UDim2.new(1, -24, 1, 0)
    v10.Size = v11
    v10.BackgroundTransparency = 1
    v10.Text = ""
    v10.Active = not a1.isDisabled
    local Activated = React.Event.Activated
    v10[Activated] = if a1.isDisabled then nil else v3
    v10.LayoutOrder = 1
    v11 = {}
    local customView = a1.customView
        and React.createElement(
            View,
            {tag = "gui-object-defaults", LayoutOrder = 1, Size = UDim2.new(1, 0, 1, 0)},
            {CustomView = a1.customView}
        )
    v11.CustomViewFrame = customView
    local text = a1.text

    if text then
        text = not a1.customView

        if text then
            if not FFlagAXCatalogSpecialFeaturesFilter then
                text = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "text-title-medium content-default text-align-x-left auto-y",
                        Size = UDim2.new(1, 0, 1, 0),
                        Text = a1.text,
                    }
                )
            else
                local createElement_8 = React.createElement
                local v12 = {layoutOrder = 1, size = UDim2.new(1, 0, 1, 0)}
                local TextEmphasis = if not a1.isSelected then
                    v1.Theme.TextDefault
                else
                    v1.Theme.TextEmphasis
                v12.colorStyle = TextEmphasis
                v12.fontStyle = v1.Font.Header2
                v12.text = a1.text
                v12.textXAlignment = Enum.TextXAlignment.Left
                text = createElement_8(StyledTextLabel, v12)
            end
        end
    end

    v11.TitleText = text
    v9.ClickableTextArea = createElement_6("TextButton", v10, v11)
    local v13 = if not FFlagAXCatalogSpecialFeaturesFilter then
        React.createElement(
            Focusable[Checkbox],
            {
                label = "",
                LayoutOrder = 3,
                isChecked = a1.isSelected,
                isDisabled = a1.isDisabled,
                onActivated = v3,
                size = InputSize.Medium,
            }
        )
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromOffset(u2.Size.Size_600, u2.Size.Size_600),
            },
            {
                UIScale = React.createElement(
                    "UIScale",
                    {Scale = 24 / u2.Size.Size_600}
                ),
                Checkbox = React.createElement(
                    Focusable[Checkbox],
                    {
                        label = "",
                        isChecked = a1.isSelected,
                        isDisabled = a1.isDisabled,
                        onActivated = v3,
                        size = InputSize.Medium,
                    }
                ),
            }
        )
    v9.RightContent = v13
    v7.Contents = createElement_5(View, v8, v9)
    local expandedView_2 = a1.expandedView
        and React.createElement(
            Focusable[ExpandingFrame],
            {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, a1.expandedViewHeight or 0),
                isExpanded = a1.isSelected == true,
                onAbsoluteSizeChanged = u35,
                ref = u18,
                NextSelectionUp = a1.defaultChildRef,
            },
            {ExpandedView = a1.expandedView}
        )
    v7.ExpandingFrame = expandedView_2
    v7.Divider = v5

    return createElement_3("Frame", v6, v7)
end

return React.forwardRef(function(a1, a2) -- Line: 245; upvalues: React (val), CheckboxButtonItem (val), Cryo (val)
    return React.createElement(
        CheckboxButtonItem,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)