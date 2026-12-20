-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitleLabel
-- Decompile time: 1.27 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 19
    -- upvalues: React (val), Text (val), Icon (val), IconSize (val), View (val)
    -- types: a1: table
    local v1 = {
        Title = React.createElement(
            Text,
            {
                tag = "auto-xy text-heading-small content-emphasis",
                Text = a1.title,
                LayoutOrder = if not a1.leadingIconName then 1 else 2,
            }
        ),
    }

    if a1.leadingIconName then
        v1.LeadingIcon = React.createElement(
            Icon,
            {LayoutOrder = 1, name = a1.leadingIconName, size = IconSize.Medium}
        )
    end

    return React.createElement(
        View,
        {
            tag = if not a1.leadingIconName then "auto-xy" else "row align-y-center gap-xsmall auto-xy",
            LayoutOrder = a1.layoutOrder,
        },
        v1
    )
end