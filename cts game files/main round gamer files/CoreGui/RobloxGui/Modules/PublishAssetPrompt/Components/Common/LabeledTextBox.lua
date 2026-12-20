-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.LabeledTextBox
-- Decompile time: 2.49 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local Cryo = require(CorePackages.Packages.Cryo)
local useStyle = UIBlox.Core.Style.useStyle
local NameTextBox = require(script.Parent.NameTextBox)
local u31 = {textBoxHeight = 30, topPadding = 0}

return function(a1)
    -- Line: 45
    -- upvalues: Cryo (val), u31 (val), useStyle (val), React (val), normalizeFontFace (val), NameTextBox (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u31, a1)
    local v2 = useStyle()
    local Font = v2.Font

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 19 + v1.textBoxHeight + v1.topPadding),
            LayoutOrder = v1.LayoutOrder,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, 4),
                }
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, v1.topPadding)}
            ),
            TextboxLabel = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 15),
                    FontFace = normalizeFontFace(v2.Tokens.Typography.CaptionLarge.Font),
                    Text = v1.labelText,
                    TextSize = Font.BaseSize * Font.CaptionHeader.RelativeSize,
                    TextColor3 = v2.Theme.TextDefault.Color,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Textbox = React.createElement(
                NameTextBox,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, v1.textBoxHeight),
                    maxLength = v1.maxLength,
                    onNameUpdated = v1.onTextUpdated,
                    defaultName = v1.defaultText,
                    centerText = v1.centerText,
                    nameTextBoxRef = v1.textBoxRef,
                    invalidInputText = v1.invalidInputText,
                }
            ),
        }
    )
end