-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionHeader
-- Decompile time: 0.85 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)

require(Parent.Foundation)

local SectionTitle = require(script.Parent.SectionTitle)
local SectionTitleWithAction = require(script.Parent.SectionTitleWithAction)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), SectionTitleWithAction (val), SectionTitle (val)
    -- types: a1: table
    if a1.onBack then
        return React.createElement(
            SectionTitleWithAction,
            {
                variant = "back",
                title = a1.title,
                leadingIconName = a1.leadingIconName,
                onActivated = a1.onBack,
            }
        )
    end

    return React.createElement(
        SectionTitle,
        {title = a1.title, leadingIconName = a1.leadingIconName}
    )
end