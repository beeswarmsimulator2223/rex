-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Actions.SetSelectedTimedOption
-- Decompile time: 0.40 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
require(Parent.AvatarExperienceModel)

return require(Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 17; types: a1: table
        return {
            itemId = a1.itemId,
            selectedTimedOptionIndex = a1.selectedTimedOptionIndex,
            itemType = a1.itemType,
        }
    end
)