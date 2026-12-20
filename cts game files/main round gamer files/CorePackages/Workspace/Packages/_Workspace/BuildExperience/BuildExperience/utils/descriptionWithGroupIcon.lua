-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.descriptionWithGroupIcon
-- Decompile time: 0.91 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local escapeRichText = require(BuildExperience.utils.escapeRichText)
local u19 = Foundation.Utility.getIconRichText(Foundation.Enums.IconName.TwoPeople)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: escapeRichText (val), u19 (val)
    -- types: a1: string?, a2: boolean?, a3: string?
    if not a2 then
        return a1
    end

    local v1 = a1 or (if a3 == nil then nil else escapeRichText(a3))

    if v1 ~= nil then
        return (("%* %*"):format(u19, v1))
    end

    return u19
end