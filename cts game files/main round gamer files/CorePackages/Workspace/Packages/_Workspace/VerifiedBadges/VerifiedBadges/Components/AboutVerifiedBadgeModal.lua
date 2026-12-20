-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.Components.AboutVerifiedBadgeModal
-- Decompile time: 22.33 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local Parent = VerifiedBadges.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local constants = require(VerifiedBadges.constants)
local u29 = UDim.new(0, 24)
local u33 = UDim.new(0, 12)

local function selectScreenSize(a1) -- Line: 20
    return a1.ScreenSize
end

return function(a1)
    -- Line: 24
    -- upvalues: UIBlox (val), useSelector (val), selectScreenSize (val), useLocalization (val), React (val), u29 (val)
    -- upvalues: u33 (val), constants (val)
    -- types: a1: table
    local v1 = UIBlox.Core.Style.useStyle()
    local v2 = useSelector(selectScreenSize)
    local v3 = useLocalization({
        titleText = "Feature.ProfileBadges.VerifiedBadgeInfoTitle",
        bodyText = "Feature.ProfileBadges.VerifiedBadgeInfo",
        learnMoreText = "Feature.ProfileBadges.VerifiedBadgeInfoLink",
    })

    return React.createElement(
        UIBlox.App.Dialog.Modal.PartialPageModal,
        {
            title = v3.titleText,
            screenSize = v2,
            buttonStackProps = {
                buttons = {
                    {
                        buttonType = UIBlox.App.Button.Enum.ButtonType.PrimarySystem,
                        props = {
                            onActivated = React.useCallback(
                                function() -- Line: 40; upvalues: a1 (val)
                                    if a1.onConfirm then
                                        a1.onConfirm()
                                    end
                                end,
                                {a1}
                            ),
                            text = v3.learnMoreText,
                        },
                    },
                },
            },
            contentPadding = u29,
            onCloseClicked = React.useCallback(
                function() -- Line: 34; upvalues: a1 (val)
                    if a1.onClose then
                        a1.onClose()
                    end
                end,
                {a1}
            ),
        },
        {
            Wrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = u33,
                        }
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {PaddingTop = u33, PaddingBottom = u33}
                    ),
                    Icon = React.createElement(
                        UIBlox.App.Text.StyledTextLabel,
                        {
                            layoutOrder = 1,
                            fluidSizing = false,
                            text = constants.VERIFIED_EMOJI,
                            fontStyle = v1.Font.Title,
                            colorStyle = v1.Theme.TextEmphasis,
                            automaticSize = Enum.AutomaticSize.XY,
                        }
                    ),
                    Body = React.createElement(
                        UIBlox.App.Text.StyledTextLabel,
                        {
                            layoutOrder = 2,
                            fluidSizing = false,
                            text = v3.bodyText,
                            fontStyle = v1.Font.Body,
                            colorStyle = v1.Theme.TextMuted,
                            size = UDim2.fromScale(1, 0),
                            automaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                }
            ),
        }
    )
end