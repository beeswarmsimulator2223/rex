-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.OutfitDetails.ActionBar.OutfitDetailsActionBar
-- Decompile time: 1.60 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Constants = require(AvatarExperienceSlotBasedEditor.Constants)

return function(a1) -- Line: 17; upvalues: React (val), Foundation (val), Constants (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "col bg-surface-0",
            Size = UDim2.new(1, 0, 0, Constants.ActionBarHeight),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Divider = React.createElement(
                Foundation.Divider,
                {LayoutOrder = 1}
            ),
            Buttons = React.createElement(
                Foundation.View,
                {
                    tag = "row align-x-right align-y-center fill gap-small size-full-0 padding-x-medium",
                    LayoutOrder = 2,
                },
                {
                    RenameButton = React.createElement(
                        Foundation.Button,
                        {
                            LayoutOrder = 1,
                            text = a1.renameText,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            size = Foundation.Enums.ButtonSize.Medium,
                            onActivated = a1.onRenameOutfit,
                        }
                    ),
                    DeleteButton = React.createElement(
                        Foundation.Button,
                        {
                            LayoutOrder = 2,
                            text = a1.deleteText,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            size = Foundation.Enums.ButtonSize.Medium,
                            onActivated = a1.onDeleteOutfit,
                        }
                    ),
                }
            ),
        }
    )
end