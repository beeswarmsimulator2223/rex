-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchExperienceCaption
-- Decompile time: 1.57 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useExperienceDetails = require(Moments.Hooks.useExperienceDetails)
local Text = Foundation.Text

return function(a1) -- Line: 21; upvalues: useExperienceDetails (val), React (val), Text (val); types: a1: table
    local title
    local v1 = useExperienceDetails(if a1.title == "" then a1.universeId else nil)

    if (if a1.title == "" then v1.name or "" else a1.title) == "" then
        return nil
    end

    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end content-emphasis",
            testId = "--moments-search-experience-caption",
            LayoutOrder = a1.LayoutOrder,
            Text = title,
        }
    )
end