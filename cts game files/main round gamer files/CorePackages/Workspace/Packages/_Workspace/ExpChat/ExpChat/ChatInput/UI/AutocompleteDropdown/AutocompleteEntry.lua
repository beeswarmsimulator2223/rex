-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.AutocompleteDropdown.AutocompleteEntry
-- Decompile time: 6.26 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Parent_2 = ExpChat.Parent
local EmojiList = require(Parent_2.EmojiList)
local useCursor = require(Parent_2.UIBlox).App.SelectionCursor.useCursor
local Config = require(ExpChat.Config)
local PresetEntryText = require(ExpChat.Autocomplete.PresetEntryText)
local FFlagExpChatPresetChatAutocompleteEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatAutocompleteEnabled)

return function(a1)
    -- Line: 16
    -- upvalues: useCursor (val), React (val), Config (val), EmojiList (val)
    -- upvalues: FFlagExpChatPresetChatAutocompleteEnabled (val), PresetEntryText (val)
    local v1 = useCursor()
    local createElement = React.createElement
    local v2 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, Config.AutocompleteEntryDefaultSizeY),
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
        ZIndex = 2,
    }
    v2[React.Event.MouseEnter] = a1.onAutocompleteDropdownHover
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {Size = UDim2.new(1, 0, 1, if not a1.isDividerVisible then 0 else -1)}
    v4.BackgroundTransparency = a1.setTransparency(not (a1.layoutOrder ~= a1.selectedIndex) and Config.AutocompleteSelectedTransparency or 1, a1.transparencyValue)
    v4.BackgroundColor3 = not (a1.layoutOrder ~= a1.selectedIndex)
        and Config.AutocompleteSelectedColor
        or nil
    v4.SelectionImageObject = v1
    v4.Text = ""
    v4.ZIndex = 3
    v4[React.Event.Activated] = a1.onAutocompleteSelected
    local v5 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 30),
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
            }
        ),
    }
    v5.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )
    local v6 = false

    if a1.autocompleteType == "emojis" then
        v6 = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                RichText = true,
                TextWrapped = true,
                LayoutOrder = 1,
                ZIndex = 2,
                AutomaticSize = Enum.AutomaticSize.XY,
                FontFace = a1.chatInputBarSettings.FontFace,
                Size = UDim2.new(0, 0, 0, 0),
                Text = string.format("%s", EmojiList[a1.result].base),
                TextColor3 = a1.chatInputBarSettings.TextColor3,
                TextSize = a1.chatInputBarSettings.TextSize,
                TextStrokeColor3 = a1.chatInputBarSettings.TextStrokeColor3,
                TextStrokeTransparency = a1.setTransparency(a1.chatInputBarSettings.TextStrokeTransparency, a1.transparencyValue),
                TextTransparency = a1.setTransparency(0, a1.transparencyValue),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            }
        )
    end

    v5.EmojiLabel = v6
    v6 = false

    if a1.autocompleteType == "emojis" then
        v6 = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                RichText = true,
                Text = "  ",
                TextSize = 14,
                TextWrapped = true,
                LayoutOrder = 2,
                ZIndex = 2,
                AutomaticSize = Enum.AutomaticSize.XY,
                FontFace = a1.chatInputBarSettings.FontFace,
                Size = UDim2.new(0, 0, 0, 0),
                TextColor3 = a1.chatInputBarSettings.TextColor3,
                TextStrokeColor3 = a1.chatInputBarSettings.TextStrokeColor3,
                TextStrokeTransparency = a1.setTransparency(a1.chatInputBarSettings.TextStrokeTransparency, a1.transparencyValue),
                TextTransparency = a1.setTransparency(0, a1.transparencyValue),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            }
        )
    end

    v5.SpaceLabel = v6
    local createElement_7 = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextWrapped = true,
        LayoutOrder = 3,
        ZIndex = 2,
        AutomaticSize = Enum.AutomaticSize.XY,
        FontFace = a1.chatInputBarSettings.FontFace,
        Size = UDim2.new(0, 0, 0, 0),
    }
    local v8 = if not FFlagExpChatPresetChatAutocompleteEnabled then
        string.format("%s", a1.result)
    else
        if a1.autocompleteType ~= "presets" then
            string.format("%s", a1.result)
        else
            PresetEntryText.decorate(a1.result, a1.chatInputBarSettings.TextSize)
    v7.Text = v8
    v7.TextColor3 = a1.chatInputBarSettings.TextColor3
    v7.TextSize = a1.chatInputBarSettings.TextSize
    v7.TextStrokeColor3 = a1.chatInputBarSettings.TextStrokeColor3
    v7.TextStrokeTransparency = a1.setTransparency(a1.chatInputBarSettings.TextStrokeTransparency, a1.transparencyValue)
    v7.TextTransparency = a1.setTransparency(0, a1.transparencyValue)
    v7.TextXAlignment = Enum.TextXAlignment.Left
    v7.TextYAlignment = Enum.TextYAlignment.Top
    v5.TextLabel = createElement_7("TextLabel", v7)
    v3.TextLabelButton = createElement_2("TextButton", v4, v5)
    local v9 = a1.isDividerVisible
        and React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
                BackgroundTransparency = a1.setTransparency(Config.ChatInputBarBorderTransparency, a1.transparencyValue),
                BackgroundColor3 = Config.ChatInputBarBorderColor3,
            }
        )
        or nil
    v3.Divider = v9

    return createElement("Frame", v2, v3)
end