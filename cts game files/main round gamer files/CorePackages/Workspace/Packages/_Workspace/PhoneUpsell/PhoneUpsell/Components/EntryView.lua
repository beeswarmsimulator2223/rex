-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.EntryView
-- Decompile time: 4.65 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local mergeProps = require(PhoneUpsell.Utils.mergeProps)

local function noOp() -- Line: 33
end

local u42 = {isButtonDisabled = false, isExtraButtonDisabled = false, onClose = noOp, onExtraButtonClick = noOp}

local function getButtonStackProps(a1, a2, a3, a4, a5, a6)
    -- Line: 42
    -- upvalues: ButtonType (val)
    -- types: a1: string, a2: function, a3: boolean, a4: string, a5: function, a6: boolean
    local v1 = {
        {
            buttonType = ButtonType.PrimarySystem,
            props = {onActivated = a2, text = a1, isDisabled = a3},
        },
    }

    if a4 and a4 ~= "" then
        table.insert(
            v1,
            1,
            {
                buttonType = ButtonType.Secondary,
                props = {onActivated = a5, text = a4, isDisabled = a6},
            }
        )
    end

    return {buttonHeight = 48, forcedFillDirection = Enum.FillDirection.Vertical, buttons = v1}
end

return function(a1)
    -- Line: 78
    -- upvalues: mergeProps (val), u42 (val), getPartialPageModalMiddleContentWidth (val), useStyle (val)
    -- upvalues: useLocalization (val), React (val), PartialPageModal (val), getButtonStackProps (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1 = mergeProps(u42, a1)
    local v2 = getPartialPageModalMiddleContentWidth(v1.screenSize.X)
    local v3 = {
        titleKey = v1.titleKey,
        descriptionKey = v1.descriptionKey,
        buttonKey = v1.buttonKey,
    }

    if v1.extraButtonKey and v1.extraButtonKey ~= "" then
        v3.extraButtonKey = v1.extraButtonKey
    end

    local v4 = useStyle()
    useLocalization(v3)

    local v5 = {
        titleKey = "Before you leave",
        descriptionKey = "This experience would be even more exciting with Voice Chat turned on. Unlock now before your next session.",
        buttonKey = "Unlock voice chat",
        extraButtonKey = "Leave experience",
    }

    return React.createElement(
        PartialPageModal,
        {
            title = v5.titleKey,
            screenSize = v1.screenSize,
            buttonStackProps = getButtonStackProps(v5.buttonKey, v1.onButtonClick, v1.isButtonDisabled, v5.extraButtonKey, v1.onExtraButtonClick, v1.isExtraButtonDisabled),
            onCloseClicked = v1.onClose,
        },
        {
            Middle = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                {
                    ContentPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 12),
                            PaddingBottom = UDim.new(0, 24),
                        }
                    ),
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, 6),
                        }
                    ),
                    BodyText = React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 0,
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            RichText = true,
                            Text = v5.descriptionKey,
                            TextSize = v4.Font.BaseSize,
                            TextColor3 = v4.Theme.TextDefault.Color,
                            TextTransparency = v4.Theme.TextDefault.Transparency,
                            FontFace = normalizeFontFace(v4.Tokens.Typography.BodyLarge.Font),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Size = UDim2.new(0, v2, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                }
            ),
        }
    )
end