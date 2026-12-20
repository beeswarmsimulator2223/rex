-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SaveAvatarFlow.SaveAvatarFlowView
-- Decompile time: 3.24 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local AddAvatarDialog = require(AvatarWorkshop.Components.AddAvatarDialog.AddAvatarDialog)
local DuplicateAvatarDialog = require(AvatarWorkshop.Components.DuplicateAvatarDialog.DuplicateAvatarDialog)
local NameAvatarDialog = require(AvatarWorkshop.Components.NameAvatarDialog.NameAvatarDialog)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local SaveAvatarFlowStepEnum = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)

return function(a1)
    -- Line: 29
    -- upvalues: SaveAvatarFlowStepEnum (val), React (val), DuplicateAvatarDialog (val), AddAvatarDialog (val)
    -- upvalues: NameAvatarDialog (val)
    -- types: a1: table
    if a1.step == SaveAvatarFlowStepEnum.DuplicateNotice then
        return React.createElement(
            DuplicateAvatarDialog,
            {
                outfitName = a1.duplicateOutfitName,
                onConfirm = a1.onConfirmDuplicate,
                onCancel = a1.onCancel,
            }
        )
    end

    if a1.step == SaveAvatarFlowStepEnum.AddAvatar then
        return React.createElement(
            AddAvatarDialog,
            {onConfirm = a1.onConfirmAvatar, onCancel = a1.onCancel}
        )
    end

    if a1.step == SaveAvatarFlowStepEnum.NameAvatar then
        return React.createElement(
            NameAvatarDialog,
            {
                defaultName = a1.defaultName,
                onConfirm = a1.onConfirmName,
                onCancel = a1.onCancel,
            }
        )
    end

    return nil
end