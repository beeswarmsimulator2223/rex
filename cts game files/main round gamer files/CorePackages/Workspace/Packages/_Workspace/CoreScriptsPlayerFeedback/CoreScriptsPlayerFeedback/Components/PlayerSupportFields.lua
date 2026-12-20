-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PlayerSupportFields
-- Decompile time: 10.32 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Dropdown = Foundation.Dropdown
local TextArea = Foundation.TextArea
local Checkbox = Foundation.Checkbox
local InputSize = Foundation.Enums.InputSize
local InputVariant = Foundation.Enums.InputVariant

return function(a1)
    -- Line: 44
    -- upvalues: Foundation (val), React (val), View (val), Text (val), Dropdown (val), InputSize (val)
    -- upvalues: InputVariant (val), TextArea (val), Checkbox (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local labels = a1.labels
    local createElement = React.createElement
    local v3 = {
        CategorySection = React.createElement(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 1},
            {
                Label = React.createElement(
                    Text,
                    {
                        tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
                        LayoutOrder = 1,
                        Text = labels.CategoryLabel,
                        textStyle = v2.Color.Content.Emphasis,
                    }
                ),
                DropdownBorder = React.createElement(
                    View,
                    {
                        tag = "auto-y radius-medium",
                        LayoutOrder = 2,
                        Size = UDim2.new(1, -v2.Stroke.Standard * 2, 0, 0),
                        Position = UDim2.new(0, v2.Stroke.Standard, 0, 0),
                        stroke = {
                            Color = v2.Color.Stroke.Default.Color3,
                            Thickness = v2.Stroke.Standard,
                            Transparency = v2.Color.Stroke.Default.Transparency,
                        },
                        cornerRadius = UDim.new(0, v2.Radius.Medium),
                    },
                    {
                        Dropdown = React.createElement(
                            Dropdown.Root,
                            {
                                label = "",
                                value = if a1.category == "" then nil else a1.category,
                                placeholder = labels.CategoryPlaceholder,
                                items = a1.categoryOptions,
                                size = InputSize.Medium,
                                variant = InputVariant.Utility,
                                width = UDim.new(1, 0),
                                onItemChanged = function(a1_2) -- Line: 82; upvalues: a1 (val)
                                    a1.setCategory((tostring(a1_2)))
                                end,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v4 = {
        tag = "col gap-small size-full-0 auto-y",
        LayoutOrder = 2,
        GroupTransparency = if a1.category ~= "" then 0 else 0.75,
    }
    local v5 = {
        Label = React.createElement(
            Text,
            {
                tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
                LayoutOrder = 1,
                Text = labels.DescriptionLabel,
                textStyle = v2.Color.Content.Emphasis,
            }
        ),
        InputBorderSlot = React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = 2},
            {
                InputBorder = React.createElement(
                    View,
                    {
                        tag = "auto-y radius-medium",
                        Size = UDim2.new(1, -v2.Stroke.Standard * 2, 0, 0),
                        Position = UDim2.new(0, v2.Stroke.Standard, 0, 0),
                        stroke = {
                            Color = v2.Color.Stroke.Default.Color3,
                            Thickness = v2.Stroke.Standard,
                            Transparency = v2.Color.Stroke.Default.Transparency,
                        },
                        cornerRadius = UDim.new(0, v2.Radius.Medium),
                    },
                    {
                        Input = React.createElement(
                            TextArea,
                            {
                                label = "",
                                hint = "",
                                numLines = 4,
                                text = a1.description,
                                onChanged = a1.setDescription,
                                placeholder = a1.descriptionPlaceholder,
                                width = UDim.new(1, 0),
                                variant = InputVariant.Utility,
                                size = InputSize.Medium,
                                isDisabled = a1.category == "",
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_11 = React.createElement
    local v6 = {
        tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left text-align-y-top",
        LayoutOrder = 3,
        Text = labels.DescriptionHint,
        textStyle = v2.Color.Content.Emphasis,
    }
    v5.Hint = createElement_11(Text, v6)
    v3.Description = createElement_6(View, v4, v5)
    v3.CapturesSection = if not a1.captureSection then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = 3},
            {Content = a1.captureSection}
        )

    if not a1.hideShareUserId then
        local createElement_13 = React.createElement
        v4 = {
            tag = "col gap-xsmall size-full-0 auto-y",
            LayoutOrder = if not a1.captureSection then 3 else 4,
        }
        v5 = {}
        local createElement_14 = React.createElement
        v6 = {LayoutOrder = 1}
        local ShareUserIdLabelRequired = if not a1.forceShareUserId then
            labels.ShareUserIdLabel
        else
            labels.ShareUserIdLabelRequired
        v6.label = ShareUserIdLabelRequired
        v6.isChecked = a1.shareUserId
        v6.isDisabled = a1.forceShareUserId
        v6.onActivated = a1.setShareUserId
        v6.size = InputSize.Medium
        v5.Checkbox = createElement_14(Checkbox, v6)
        v5.HintRow = React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = 2,
                padding = {
                    left = UDim.new(0, v2.Size.Size_600 + v2.Gap.Medium),
                },
            },
            {
                Hint = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                        Text = labels.ShareUserIdHint,
                    }
                ),
            }
        )
        v1 = createElement_13(View, v4, v5)
    else
        v1 = nil
    end

    v3.ShareCheckboxRow = v1
    v3.AllowCreatorReplyRow = if not a1.setAllowCreatorReply then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = if not a1.captureSection then 4 else 5},
            {
                Checkbox = React.createElement(
                    Checkbox,
                    {
                        label = labels.AllowCreatorReplyLabel or "",
                        isChecked = a1.allowCreatorReply ~= false,
                        onActivated = a1.setAllowCreatorReply,
                        size = InputSize.Medium,
                    }
                ),
            }
        )

    return createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 1},
        v3
    )
end