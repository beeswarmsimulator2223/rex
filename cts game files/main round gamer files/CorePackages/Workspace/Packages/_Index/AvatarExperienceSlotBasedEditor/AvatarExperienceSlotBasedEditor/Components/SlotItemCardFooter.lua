-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.SlotItemCardFooter
-- Decompile time: 2.25 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Responsive = require(Parent.Responsive)

return function(a1)
    -- Line: 16
    -- upvalues: useTokens (val), Responsive (val), React (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = Responsive.useOrientation() == Responsive.BreakpointConfig.Enum.Portrait
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, v2.Gap.XSmall),
    }
    v5.ItemCardFooterLayout = createElement_2("UIListLayout", v6)

    if not a1.title then
        v1 = nil
    else
        local v7
        local createElement_3 = React.createElement
        v6 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v8 = {}
        local createElement_4 = React.createElement
        local v9 = {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0, v2.Gap.XXSmall),
        }
        v8.ItemCardFooterInfoLayout = createElement_4("UIListLayout", v9)

        if not a1.title then
            v7 = nil
        else
            local createElement_5 = React.createElement
            v9 = {LayoutOrder = 1, textStyle = v2.Color.Content.Emphasis}
            local CaptionSmall = if not v3 then
                v2.Typography.CaptionMedium
            else
                v2.Typography.CaptionSmall
            v9.fontStyle = CaptionSmall
            v9.Text = a1.title
            v9.TextXAlignment = if not a1.TextXAlignment then
                Enum.TextXAlignment.Left
            else
                a1.TextXAlignment
            v9.Size = UDim2.fromScale(1, 0)
            v9.AutomaticSize = Enum.AutomaticSize.Y
            v9.TextTruncate = Enum.TextTruncate.SplitWord
            v7 = createElement_5(Text, v9)
        end

        v8.ItemCardFooterInfoTitle = v7
        v1 = createElement_3("Frame", v6, v8)
    end

    v5.ItemCardFooterInfo = v1

    return createElement("Frame", v4, v5)
end