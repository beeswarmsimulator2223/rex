-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.BaseComponents.EditProfileHeaderBar.EditProfileHeaderBar
-- Decompile time: 1.94 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 23
    -- upvalues: useTokens (val), React (val), View (val), IconButton (val), IconName (val), IconSize (val)
    -- upvalues: ButtonVariant (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local createElement = React.createElement
    local v3 = {
        tag = "row flex-between align-y-center gap-small size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge",
        padding = {top = UDim.new(0, v2.Margin.Large)},
    }
    local v4 = {
        HeaderBar = React.createElement(
            View,
            {tag = "row align-y-center size-0-1800 auto-x gap-small"},
            {
                BackButton = React.createElement(
                    IconButton,
                    {
                        isCircular = true,
                        LayoutOrder = 1,
                        icon = IconName.ChevronLargeLeft,
                        size = IconSize.Medium,
                        variant = ButtonVariant.Utility,
                        onActivated = a1.onClose,
                    }
                ),
                HeaderText = React.createElement(
                    Text,
                    {tag = "text-heading-small auto-xy", LayoutOrder = 2, Text = a1.headerText}
                ),
            }
        ),
    }

    if not a1.onSave then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local v5 = {
            isCircular = true,
            icon = IconName.CheckLarge,
            size = IconSize.Medium,
            variant = ButtonVariant.Utility,
            onActivated = a1.onSave,
        }
        local isLoading = a1.isLoading or a1.isDisabled == true
        v5.isDisabled = isLoading
        v1 = createElement_5(IconButton, v5)
    end

    v4.SaveButton = v1

    return createElement(View, v3, v4)
end