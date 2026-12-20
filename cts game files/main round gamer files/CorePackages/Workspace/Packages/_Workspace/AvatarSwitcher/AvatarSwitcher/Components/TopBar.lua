-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.TopBar
-- Decompile time: 3.14 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagAlignSideSheetWindowCloseRight = (require(Parent.SharedFlags)).FFlagAlignSideSheetWindowCloseRight

return function(a1)
    -- Line: 16
    -- upvalues: useLocalization (val), React (val), Foundation (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- types: a1: table
    return (React.createElement(
        Foundation.View,
        {
            tag = {
                ["row flex-x-between align-y-center gap-medium size-full-1200 padding-x-medium"] = FFlagAlignSideSheetWindowCloseRight,
                ["row align-y-center gap-medium size-full-1200 padding-x-medium"] = not FFlagAlignSideSheetWindowCloseRight,
            },
        },
        {
            CloseButton = if not FFlagAlignSideSheetWindowCloseRight or not a1.hideClose then
                React.createElement(
                    Foundation.Image,
                    {
                        tag = "size-600 radius-small",
                        Image = "icons/navigation/close",
                        onActivated = a1.onClose,
                        LayoutOrder = if not FFlagAlignSideSheetWindowCloseRight then nil else 2,
                    }
                )
            else
                nil,
            HeaderText = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-x text-title-large",
                    Text = (useLocalization({headerText = "Feature.AvatarSwitcher.Heading.SwitchAvatar"})).headerText,
                    LayoutOrder = if not FFlagAlignSideSheetWindowCloseRight then 2 else 1,
                }
            ),
        }
    ))
end