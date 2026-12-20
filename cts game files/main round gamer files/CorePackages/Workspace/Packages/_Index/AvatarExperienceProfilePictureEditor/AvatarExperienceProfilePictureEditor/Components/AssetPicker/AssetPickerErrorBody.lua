-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerErrorBody
-- Decompile time: 1.09 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local UIBlox = require(Parent.UIBlox)
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local EmptyState = UIBlox.App.Indicator.EmptyState
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)

return function(a1)
    -- Line: 24
    -- upvalues: useLocalization (val), TextKeys (val), React (val), View (val), EmptyState (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y padding-bottom-xxlarge", LayoutOrder = a1.layoutOrder},
        {
            EmptyState = React.createElement(
                EmptyState,
                {
                    text = (useLocalization({failedMessage = TextKeys.SomethingWentWrong})).failedMessage,
                    onActivated = a1.onRetry,
                    size = UDim2.new(1, 0, 0, 187),
                    position = UDim2.fromOffset(0, 0),
                    anchorPoint = Vector2.new(0, 0),
                }
            ),
        }
    )
end