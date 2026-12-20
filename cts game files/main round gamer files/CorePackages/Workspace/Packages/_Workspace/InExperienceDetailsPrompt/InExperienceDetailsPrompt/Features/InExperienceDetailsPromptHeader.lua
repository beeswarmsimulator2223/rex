-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptHeader
-- Decompile time: 3.09 ms

local InExperienceDetailsPrompt = script:FindFirstAncestor("InExperienceDetailsPrompt")
local Parent = InExperienceDetailsPrompt.Parent
local React = require(Parent.React)

require(Parent.DataHydration)

local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local Radius = Foundation.Enums.Radius
local Sheet = Foundation.Sheet
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local InExperienceDetailsPromptSubtitle = require(InExperienceDetailsPrompt.Features.InExperienceDetailsPromptSubtitle)
local useImageLoadingState = require(InExperienceDetailsPrompt.Hooks.useImageLoadingState)

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), useScaledValue (val), useImageLoadingState (val), React (val), Sheet (val), View (val)
    -- upvalues: Image (val), Skeleton (val), Radius (val), Text (val), InExperienceDetailsPromptSubtitle (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useScaledValue(200)
    local v3 = useScaledValue(150)
    local v4 = useImageLoadingState(a1.imageUri)
    local createElement = React.createElement
    local Header = Sheet.Header
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {}
    local v7 = if not v4 then
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v1.Size.Size_1200, v1.Size.Size_1200),
                radius = Radius.Medium,
            }
        )
    else
        React.createElement(
            Image,
            {
                LayoutOrder = 1,
                Image = a1.imageUri,
                Size = UDim2.fromOffset(v1.Size.Size_1200, v1.Size.Size_1200),
                cornerRadius = UDim.new(0, v1.Radius.Medium),
            }
        )
    v6.GameIcon = v7
    local createElement_5 = React.createElement
    local v8 = {}
    local v9 = if not a1.name then
        React.createElement(
            Skeleton,
            {LayoutOrder = 1, Size = UDim2.fromOffset(v2, v1.Size.Size_600)}
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "text-heading-small content-emphasis auto-xy text-truncate-end",
                Text = a1.name,
            }
        )
    v8.Title = v9
    v9 = if not a1.creator then
        React.createElement(
            Skeleton,
            {LayoutOrder = 2, Size = UDim2.fromOffset(v3, v1.Size.Size_500)}
        )
    else
        React.createElement(
            InExperienceDetailsPromptSubtitle,
            {layoutOrder = 2, creator = a1.creator}
        )
    v8.Subtitle = v9
    v6.TextContainer = createElement_5(
        View,
        {LayoutOrder = 2, tag = "col gap-xxsmall fill auto-xy"},
        v8
    )
    v5.Content = createElement_2(
        View,
        {LayoutOrder = 1, tag = "row gap-small size-full-0 auto-y items-center padding-top-medium"},
        v6
    )

    return createElement(Header, nil, v5)
end