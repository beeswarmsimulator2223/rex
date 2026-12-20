-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Items.ImageItemWithTooltip
-- Decompile time: 2.02 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Tooltip = require(AvatarExperienceControlBar.Components.Tooltip)

require(AvatarExperienceControlBar.ControlBarTypes)

local ImageItem = require(script.Parent.ImageItem)

return React.forwardRef(function(a1, a2)
    -- Line: 15
    -- upvalues: FocusNavigationUtils (val), React (val), Tooltip (val), ImageItem (val), Foundation (val)
    local v1 = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.Auxiliary)
    local v2 = table.clone(a1.toolTipConfig)
    v2.LayoutOrder = a1.LayoutOrder
    v2.Visible = a1.Visible
    local open = false

    if a1.Visible ~= false then
        open = v2.open
    end

    v2.open = open
    local v3 = React.createElement(
        Tooltip,
        v2,
        React.createElement(
            ImageItem,
            {
                thumbnailUrl = a1.thumbnailUrl,
                isActive = a1.isActive,
                size = a1.size,
                onActivated = a1.onActivated,
                disabled = a1.disabled,
                enableFocusAnimation = a1.enableFocusAnimation,
                Visible = a1.Visible,
                LayoutOrder = a1.LayoutOrder,
                hideIndicator = a1.hideIndicator,
                ref = a2,
            }
        )
    )

    if a1.toolTipConfig.compact and v1 then
        return React.createElement(
            Foundation.OverlayProvider,
            {gui = v1, children = v3}
        )
    end

    return v3
end)