-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Components.BulletList
-- Decompile time: 10.48 ms

local Parent = script:FindFirstAncestor("MarkdownCore").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local map = Dash.map
local MarkdownCore = script:FindFirstAncestor("MarkdownCore")
local Flags = require(MarkdownCore.Flags)
local View = Foundation.View
local Image = Foundation.Image
local Text = Foundation.Text
local u27 = {
    ItemOffset = 12,
    MarkerImage = "rbxasset://textures/StudioSharedUI/dot.png",
    MarkerSize = 4,
    Padding = 6,
    LineHeight = 18,
    TextSize = 18,
    ItemIndentation = 0,
    Font = Enum.Font.BuilderSans,
}
u27.TextColor = Color3.fromRGB(0, 0, 0)
u27.SubItemStyle = {ItemIndentation = 20, ItemOffset = 12}

local function calculateItemOffset(a1, a2) -- Line: 60; types: a1: number, a2: number
    return a2 + a1
end

local function isOrdered(a1) -- Line: 101; types: a1: string?
    return a1 and not a1:find("^*") and not a1:find("^-")
end

return function(a1)
    -- Line: 105
    -- upvalues: Foundation (val), u27 (val), Flags (val), map (val), React (val), Text (val), View (val), Image (val)
    -- upvalues: Dash (val)
    -- types: a1: table
    local u75, u81, u87, u93
    local v1 = Foundation.Hooks.useTokens()
    local TextWrapped = a1.TextWrapped
    local TextTruncate = a1.TextTruncate
    local ListStyle = a1.ListStyle

    if not ListStyle then
        ListStyle = u27
    end

    local Items = a1.Items
    local ItemIndentation = ListStyle.ItemIndentation

    if not ItemIndentation then
        ItemIndentation = u27.ItemIndentation
    end

    local Small = v1.Gap.Small
    local u31 = UDim2.new(1, -((ListStyle.MarkerSize or u27.MarkerSize) + Small), 0, 0)

    if not Flags.FFlagMarkdownAssistantParity then
        u75 = ListStyle.Font or u27.Font
        u81 = ListStyle.TextSize or u27.TextSize
        u87 = ListStyle.TextColor or u27.TextColor
        u93 = ListStyle.LineHeight or u27.LineHeight
    else
        local BodyMedium = v1.Typography.BodyMedium
        u75 = ListStyle.Font or BodyMedium.Font
        u81 = ListStyle.TextSize or BodyMedium.FontSize
        u87 = ListStyle.TextColor or v1.Color.Content.Default.Color3
        u93 = ListStyle.LineHeight or u81 * BodyMedium.LineHeight
    end

    local v2 = map(
        Items,
        function(a1, a2)
            -- Line: 133
            -- upvalues: ItemIndentation (val), ListStyle (val), u27 (upval), React (upval), Text (upval), u75 (ref)
            -- upvalues: u81 (ref), u31 (val), u87 (ref), TextTruncate (val), TextWrapped (val), View (upval), u93 (ref)
            -- upvalues: Image (upval)
            -- types: a2: number
            local v1, v2, v3, v4, v5
            local v6 = ItemIndentation
            local MarkerImage = ListStyle.MarkerImage or u27.MarkerImage
            local v7 = nil
            local Prefix = nil

            if type(a1) == "string" then
                local createElement = React.createElement
                v5 = {
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    fontStyle = {Font = u75, FontSize = u81},
                    Size = u31,
                    Text = a1,
                    textStyle = {Color3 = u87},
                    TextTruncate = TextTruncate,
                    TextWrapped = TextWrapped,
                }
                local Padding = ListStyle.Padding or u27.Padding
                v5.Padding = Padding
                v5.TextXAlignment = Enum.TextXAlignment.Left
                v3 = createElement(Text, v5)
            elseif typeof(a1) ~= "table" then
                if typeof(a1) ~= "table" or not a1.Item then
                    v3 = React.createElement(
                        View,
                        {tag = "auto-y", LayoutOrder = 2, Size = u31},
                        {ContentElement = a1}
                    )
                else
                    Prefix = a1.Prefix
                    v3 = React.createElement(
                        View,
                        {tag = "auto-y", LayoutOrder = 2, Size = u31},
                        {ContentElement = a1.Item}
                    )
                end
            elseif a1.Text then
                Prefix = a1.Prefix
                local SubItemStyle = ListStyle.SubItemStyle
                v4 = UDim2.new(1, -SubItemStyle.ItemOffset or u27.SubItemStyle.ItemOffset, 0, 0)
                v6 = SubItemStyle.ItemIndentation or v6
                MarkerImage = SubItemStyle.MarkerStyle or MarkerImage

                if v6 then
                    v7 = React.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, v6)}
                    )
                end

                v3 = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Size = v4,
                        textStyle = {Color3 = u87},
                        fontStyle = {Font = u75, FontSize = u81},
                        Text = a1.Text,
                        TextWrapped = TextWrapped,
                        TextTruncate = TextTruncate,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                )
            elseif typeof(a1) ~= "table" or not a1.Item then
                v3 = React.createElement(
                    View,
                    {tag = "auto-y", LayoutOrder = 2, Size = u31},
                    {ContentElement = a1}
                )
            else
                Prefix = a1.Prefix
                v3 = React.createElement(
                    View,
                    {tag = "auto-y", LayoutOrder = 2, Size = u31},
                    {ContentElement = a1.Item}
                )
            end

            local createElement_6 = React.createElement
            v4 = View
            v5 = {
                testId = "--markdown--bullet-list-item",
                tag = "gap-xsmall auto-xy row align-x-left align-y-top",
            }
            v5.key = tostring(a2)
            v5.LayoutOrder = a2
            local v8 = {}
            local createElement_7 = React.createElement
            local v9 = {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(ListStyle.MarkerSize or u27.MarkerSize, u93),
            }
            local v10 = {}

            if not Prefix or Prefix:find("^*") or Prefix:find("^-") then
                local createElement_9 = React.createElement
                v2 = {
                    tag = "position-center-left anchor-center-left",
                    LayoutOrder = 1,
                    Image = MarkerImage,
                    imageStyle = {Color3 = u87},
                    Size = UDim2.fromOffset(ListStyle.MarkerSize or u27.MarkerSize, ListStyle.MarkerSize or u27.MarkerSize),
                }
                v1 = createElement_9(Image, v2)
            else
                local createElement_8 = React.createElement
                v2 = {
                    tag = "position-center-left anchor-center-left",
                    Text = ("%*."):format(Prefix),
                    fontStyle = {Font = u75, FontSize = u81},
                    textStyle = {Color3 = u87},
                    Size = UDim2.fromOffset(ListStyle.MarkerSize or u27.MarkerSize, ListStyle.MarkerSize or u27.MarkerSize),
                }
                v1 = createElement_8(Text, v2)
            end

            v10.Image = v1
            v8.Marker = createElement_7(View, v9, v10)
            v8.Content = v3
            v8.Padding = v7

            return createElement_6(v4, v5, v8)
        end
    )
    local Size = a1.Size
    local Position = a1.Position
    local XY = Enum.AutomaticSize.XY

    if Size then
        if 0 < Size.X.Scale or 0 < Size.X.Offset then
            XY = Enum.AutomaticSize.Y
        end
    end

    return (React.createElement(
        View,
        {
            testId = "--markdown--bullet-list",
            tag = "col align-x-left gap-xsmall",
            AutomaticSize = XY,
            backgroundStyle = {Transparency = 1},
            LayoutOrder = a1.LayoutOrder or 1,
            Position = Position,
            Size = Size,
        },
        (Dash.assign(
            v2,
            a1.children or {}
        ))
    ))
end