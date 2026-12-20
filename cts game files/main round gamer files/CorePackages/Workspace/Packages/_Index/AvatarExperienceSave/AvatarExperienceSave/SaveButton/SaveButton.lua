-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.SaveButton.SaveButton
-- Decompile time: 0.91 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(AvatarExperienceSave.SaveButton.useSaveButtonProps)

return function(a1) -- Line: 14; upvalues: Foundation (val), React (val)
    local v1 = Foundation.Hooks.useTokens()
    local v2 = a1.text or "Save"
    local createElement = React.createElement
    local Button = Foundation.Button
    local v3 = {
        text = v2,
        isDisabled = a1.disabled,
        size = Foundation.Enums.InputSize.Medium,
    }
    local Standard = if not a1.disabled then
        Foundation.Enums.ButtonVariant.Emphasis
    else
        Foundation.Enums.ButtonVariant.Standard
    v3.variant = Standard
    v3.onActivated = a1.onActivated
    v3.width = UDim.new(0, v1.Size.Size_2300)
    v3.LayoutOrder = a1.LayoutOrder

    return createElement(Button, v3)
end