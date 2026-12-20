-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.TopBar
-- Decompile time: 2.72 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagAlignSideSheetWindowCloseRight = require(Parent.SharedFlags).FFlagAlignSideSheetWindowCloseRight
local FFlagAvatarWorkshopAlignCloseRight = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopAlignCloseRight)
local FFlagAvatarWorkshopFixHeaderTitleCutoff = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopFixHeaderTitleCutoff)

return function(a1)
    -- Line: 22
    -- upvalues: useLocalization (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- upvalues: FFlagAvatarWorkshopAlignCloseRight (val), React (val), Foundation (val)
    -- upvalues: FFlagAvatarWorkshopFixHeaderTitleCutoff (val)
    -- types: a1: table
    local v1 = useLocalization({headerText = a1.titleKey})
    local v2 = if FFlagAlignSideSheetWindowCloseRight then
        a1.onBack == nil
    else
        FFlagAvatarWorkshopAlignCloseRight and a1.onBack == nil
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {
        BackButton = if not a1.onBack then
            nil
        else
            React.createElement(
                Foundation.Image,
                {
                    tag = "size-600 radius-small",
                    Image = "icons/navigation/pushBack",
                    testId = "avatar-workshop-back-button",
                    LayoutOrder = 1,
                    onActivated = a1.onBack,
                }
            ),
    }
    v3.CloseButton = if a1.onBack then
        nil
    else
        if FFlagAlignSideSheetWindowCloseRight then
            if not a1.hideClose then
                React.createElement(
                    Foundation.Image,
                    {
                        tag = "size-600 radius-small",
                        Image = "icons/navigation/close",
                        testId = "avatar-workshop-close-button",
                        onActivated = a1.onClose,
                        LayoutOrder = if not v2 then 1 else 2,
                    }
                )
            else
                nil
        else
            if not FFlagAvatarWorkshopAlignCloseRight or not a1.hideClose then
                React.createElement(
                    Foundation.Image,
                    {
                        tag = "size-600 radius-small",
                        Image = "icons/navigation/close",
                        testId = "avatar-workshop-close-button",
                        onActivated = a1.onClose,
                        LayoutOrder = if not v2 then 1 else 2,
                    }
                )
            else
                nil
    v3.HeaderText = React.createElement(
        Foundation.Text,
        {
            tag = if not FFlagAvatarWorkshopAlignCloseRight then
                "auto-x text-title-large"
            else
                "fill auto-y text-title-large text-align-x-left text-truncate-end",
            Text = v1.headerText,
            LayoutOrder = if not v2 then 2 else 1,
        }
    )

    return (createElement(
        View,
        {
            tag = if FFlagAvatarWorkshopFixHeaderTitleCutoff then
                {
                    ["row align-y-center gap-medium size-full-1200 padding-x-medium"] = true,
                    ["flex-x-between"] = v2,
                }
            else
                if not FFlagAvatarWorkshopAlignCloseRight then
                    if not v2 then
                        "row align-y-center gap-medium size-full-1200 padding-x-medium"
                    else
                        "row align-y-center gap-medium size-full-1200 padding-x-medium flex-between"
                else
                    {
                        ["row align-y-center gap-medium size-full-1200 padding-x-medium"] = true,
                        ["flex-x-between"] = v2,
                    },
        },
        v3
    ))
end