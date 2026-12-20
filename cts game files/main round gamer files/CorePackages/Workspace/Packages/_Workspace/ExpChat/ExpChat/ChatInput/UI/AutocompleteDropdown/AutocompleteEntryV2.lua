-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.AutocompleteDropdown.AutocompleteEntryV2
-- Decompile time: 5.14 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local EmojiList = require(Parent.EmojiList)
local useCursor = require(Parent.UIBlox).App.SelectionCursor.useCursor
local Config = require(ExpChat.Config)
local PresetEntryText = require(ExpChat.Autocomplete.PresetEntryText)
local highlightMatchedText = require(ExpChat.Autocomplete.highlightMatchedText)

return function(a1)
    -- Line: 43
    -- upvalues: Foundation (val), useCursor (val), highlightMatchedText (val), PresetEntryText (val), React (val)
    -- upvalues: Config (val), EmojiList (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = useCursor()
    local chatInputBarSettings = a1.chatInputBarSettings
    local v3 = a1.layoutOrder == a1.selectedIndex
    local Size_1000 = v1.Size.Size_1000
    local v4 = highlightMatchedText(a1.result, a1.query, chatInputBarSettings.TextColor3:Lerp(chatInputBarSettings.BackgroundColor3, 0.3))

    if a1.autocompleteType == "presets" then
        v4 = PresetEntryText.decorate(v4, chatInputBarSettings.TextSize)
    end

    local createElement = React.createElement
    local v5 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(1, 0, 0, Size_1000),
        ZIndex = 2,
    }
    v5[React.Event.MouseEnter] = a1.onAutocompleteDropdownHover
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = if not v3 then nil else Config.AutocompleteSelectedColor,
        BackgroundTransparency = a1.setTransparency(if not v3 then 1 else Config.AutocompleteSelectedTransparency, a1.transparencyValue),
        SelectionImageObject = v2,
        Size = UDim2.new(1, 0, 0, Size_1000),
        Text = "",
        ZIndex = 3,
    }
    v7[React.Event.Activated] = a1.onAutocompleteSelected
    v6.TextLabelButton = createElement_2(
        "TextButton",
        v7,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Medium)}
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v1.Padding.Small),
                    PaddingRight = UDim.new(0, v1.Padding.Small),
                    PaddingTop = UDim.new(0, v1.Padding.XSmall),
                    PaddingBottom = UDim.new(0, v1.Padding.XSmall),
                }
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, v1.Gap.Medium),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            EmojiLabel = if a1.autocompleteType ~= "emojis" then
                nil
            else
                React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        ZIndex = 2,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        FontFace = chatInputBarSettings.FontFace,
                        Size = UDim2.fromOffset(v1.Size.Size_600, 0),
                        Text = EmojiList[a1.result].base,
                        TextColor3 = chatInputBarSettings.TextColor3,
                        TextSize = chatInputBarSettings.TextSize,
                        TextStrokeColor3 = chatInputBarSettings.TextStrokeColor3,
                        TextStrokeTransparency = a1.setTransparency(chatInputBarSettings.TextStrokeTransparency, a1.transparencyValue),
                        TextTransparency = a1.setTransparency(0, a1.transparencyValue),
                    }
                ),
            TextLabel = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    RichText = true,
                    TextWrapped = true,
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    FontFace = chatInputBarSettings.FontFace,
                    Size = UDim2.new(),
                    Text = v4,
                    TextColor3 = chatInputBarSettings.TextColor3,
                    TextSize = chatInputBarSettings.TextSize,
                    TextStrokeColor3 = chatInputBarSettings.TextStrokeColor3,
                    TextStrokeTransparency = a1.setTransparency(chatInputBarSettings.TextStrokeTransparency, a1.transparencyValue),
                    TextTransparency = a1.setTransparency(0, a1.transparencyValue),
                    TextXAlignment = Enum.TextXAlignment.Left,
                },
                {
                    UIFlexItem = React.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Fill}
                    ),
                }
            ),
        }
    )

    return createElement("Frame", v5, v6)
end