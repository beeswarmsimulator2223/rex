-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.OutfitDetails.ActionBar.useOutfitDetailsActionBarProps
-- Decompile time: 1.16 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation

require(script.Parent.OutfitDetailsActionBar)

local AvatarScreen = (require(Parent.AvatarExperienceNavigation)).Enums.AvatarScreen

return function(a1)
    -- Line: 17
    -- upvalues: useNavigation (val), useLocalization (val), React (val), AvatarScreen (val)
    -- types: a1: table
    local u2 = useNavigation()
    local outfitId = a1.outfitId
    local v1 = useLocalization({rename = "Feature.Avatar.Action.Rename", delete = "Feature.Avatar.Action.Delete"})
    local v2 = {u2, outfitId}
    local v3 = {u2, outfitId}

    return {
        renameText = v1.rename,
        deleteText = v1.delete,
        onRenameOutfit = React.useCallback(
            function() -- Line: 26; upvalues: u2 (val), AvatarScreen (upval), outfitId (val)
                u2.navigate(
                    AvatarScreen.RenameOutfitDialog,
                    {outfitId = outfitId}
                )
            end,
            v2
        ),
        onDeleteOutfit = React.useCallback(
            function() -- Line: 32; upvalues: u2 (val), AvatarScreen (upval), outfitId (val)
                u2.navigate(
                    AvatarScreen.DeleteOutfitDialog,
                    {outfitIds = {outfitId}}
                )
            end,
            v3
        ),
        LayoutOrder = a1.LayoutOrder,
    }
end