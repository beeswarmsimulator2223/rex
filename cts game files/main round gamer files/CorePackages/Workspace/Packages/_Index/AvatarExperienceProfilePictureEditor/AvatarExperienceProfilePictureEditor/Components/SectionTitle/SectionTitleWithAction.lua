-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitleWithAction
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant

require(script.Parent.SectionTitle)

local SectionTitleLabel = require(script.Parent.SectionTitleLabel)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), View (val), SectionTitleLabel (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: IconVariant (val)
    local v1 = a1.variant == "back"
    local createElement = React.createElement
    local v2 = {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder}
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        tag = "row align-y-center gap-xsmall auto-xy padding-y-xsmall",
        onActivated = a1.onActivated,
    }
    local v5 = {
        Label = React.createElement(
            SectionTitleLabel,
            {
                title = a1.title,
                leadingIconName = a1.leadingIconName,
                layoutOrder = if not v1 then 1 else 2,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v6 = {}
    local ChevronLargeLeft = if not v1 then IconName.ChevronLargeRight else IconName.ChevronLargeLeft
    v6.name = ChevronLargeLeft
    v6.size = IconSize.Medium
    v6.variant = IconVariant.Filled
    v6.LayoutOrder = if not v1 then 2 else 1
    v5.Chevron = createElement_4(Icon, v6)
    v3.TitleRow = createElement_2(View, v4, v5)

    return createElement(View, v2, v3)
end