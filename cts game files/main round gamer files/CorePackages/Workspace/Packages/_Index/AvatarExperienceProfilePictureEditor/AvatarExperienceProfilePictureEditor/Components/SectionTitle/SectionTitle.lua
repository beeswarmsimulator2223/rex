-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitle
-- Decompile time: 1.06 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local SectionTitleLabel = require(script.Parent.SectionTitleLabel)

return function(a1) -- Line: 21; upvalues: React (val), View (val), SectionTitleLabel (val); types: a1: table
    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a1.layoutOrder},
        {
            TitleRow = React.createElement(
                View,
                {tag = "auto-xy padding-y-xsmall"},
                {
                    Label = React.createElement(
                        SectionTitleLabel,
                        {title = a1.title, leadingIconName = a1.leadingIconName}
                    ),
                }
            ),
        }
    )
end