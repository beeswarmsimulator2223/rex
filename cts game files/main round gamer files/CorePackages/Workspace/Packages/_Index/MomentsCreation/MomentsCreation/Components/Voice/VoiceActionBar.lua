-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.VoiceActionBar
-- Decompile time: 2.02 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local Medium = if not require(MomentsCreation.Flags.FFlagMomentsTTSCompactActionBar) then
    InputSize.Large
else
    InputSize.Medium

return function(a1)
    -- Line: 54
    -- upvalues: React (val), View (val), Button (val), FillBehavior (val), Medium (val), IconButton (val)
    -- upvalues: IconName (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Primary = React.createElement(
                View,
                {LayoutOrder = 1, tag = "fill auto-y"},
                {
                    ButtonBounds = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                            ref = a1.primaryRef,
                        },
                        {
                            Button = React.createElement(
                                Button,
                                {
                                    fillBehavior = FillBehavior.Fill,
                                    isDisabled = a1.primaryIsDisabled,
                                    isLoading = a1.primaryIsLoading,
                                    onActivated = a1.primaryOnActivated,
                                    size = Medium,
                                    text = a1.primaryText,
                                    variant = a1.primaryVariant,
                                    width = UDim.new(1, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
            Delete = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    ref = a1.deleteRef,
                },
                {
                    IconButton = React.createElement(
                        IconButton,
                        {
                            icon = IconName.TrashCan,
                            onActivated = a1.onDelete,
                            size = Medium,
                            variant = ButtonVariant.Standard,
                        }
                    ),
                }
            ),
        }
    )
end