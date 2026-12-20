-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.DuplicateAvatarDialog.useDuplicateAvatarDialogViewModel
-- Decompile time: 0.82 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useCanUseCustomOutfitNames = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local escapeRichText = require(AvatarWorkshop.Utils.escapeRichText)

require(script.Parent.DuplicateAvatarDialogView)

return function(a1)
    -- Line: 24
    -- upvalues: useCanUseCustomOutfitNames (val), useLocalization (val), escapeRichText (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.Avatar.Label.Title.DuplicateAvatar",
        add = "Feature.Avatar.Label.Add",
        cancel = "Feature.Avatar.Action.Cancel",
        body = if not (useCanUseCustomOutfitNames() and a1.outfitName ~= "") then
            "Feature.Avatar.Label.Message.DuplicateAvatar"
        else
            {
                "Feature.Avatar.Message.AddAvatarAgain",
                prevAvatar = escapeRichText(a1.outfitName),
            },
    })
    return {
        title = v1.title,
        body = v1.body,
        addText = v1.add,
        cancelText = v1.cancel,
        onConfirm = a1.onConfirm,
        onCancel = a1.onCancel,
    }
end