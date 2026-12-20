-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftAgeCheck.GiftAgeCheckView
-- Decompile time: 3.48 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Sheet = Foundation.Sheet
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local getIconRichText = Foundation.Utility.getIconRichText
local u26 = UDim2.fromScale(0.375, 0.5555555555555556)
local u30 = UDim2.fromScale(0.671875, 0.4444444444444444)

local function PictogramCard(a1)
    -- Line: 29
    -- upvalues: React (val), Foundation (val), getIconRichText (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "align-x-center align-y-center anchor-center-center size-2500-2500 stroke-emphasis radius-medium bg-surface-100",
            Position = a1.position,
            Rotation = a1.rotation,
            ZIndex = a1.zIndex,
            testId = a1.testId,
        },
        {
            Icon = React.createElement(
                Foundation.Text,
                {
                    tag = "position-center-center anchor-center-center size-1800-1800 text-display-medium text-align-x-center content-emphasis",
                    RichText = true,
                    Text = getIconRichText(a1.icon),
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 51
    -- upvalues: React (val), Sheet (val), DialogSize (val), Foundation (val), PictogramCard (val), IconName (val)
    -- upvalues: u26 (val), u30 (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            testId = "GiftAgeCheckView",
            isOpen = a1.isOpen,
            size = DialogSize.Medium,
            snapPoints = {a1.mobileSnapPoint},
            onClose = a1.onClose,
        },
        {
            Content = React.createElement(
                Sheet.Content,
                {testId = "gift-age-check-content", LayoutOrder = 1},
                {
                    Body = React.createElement(
                        Foundation.View,
                        {tag = "col align-x-center gap-small size-full-0 auto-y"},
                        {
                            Pictogram = React.createElement(
                                Foundation.View,
                                {LayoutOrder = 1, Size = a1.pictogramSize},
                                {
                                    ShieldCard = React.createElement(
                                        PictogramCard,
                                        {
                                            rotation = -15,
                                            zIndex = 1,
                                            testId = "gift-age-check-shield",
                                            icon = IconName.ShieldCheck,
                                            position = u26,
                                        }
                                    ),
                                    GiftCard = React.createElement(
                                        PictogramCard,
                                        {
                                            rotation = 15,
                                            zIndex = 2,
                                            testId = "gift-age-check-gift",
                                            icon = IconName.GiftBox,
                                            position = u30,
                                        }
                                    ),
                                }
                            ),
                            Title = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                                    testId = "gift-age-check-title",
                                    LayoutOrder = 2,
                                    Text = a1.titleText,
                                }
                            ),
                            Description = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                                    testId = "gift-age-check-description",
                                    LayoutOrder = 3,
                                    Text = a1.descriptionText,
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 2},
                {
                    ContinueButton = React.createElement(
                        Foundation.Button,
                        {
                            testId = "gift-age-check-continue",
                            text = a1.continueLabel,
                            variant = ButtonVariant.Emphasis,
                            fillBehavior = FillBehavior.Fill,
                            onActivated = a1.onContinue,
                        }
                    ),
                }
            ),
        }
    )
end)