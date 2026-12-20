-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Actions.PurchaseItemsSuccess
-- Decompile time: 0.93 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Rodux = require(Parent.Rodux)

require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)

local FFlagAXMISSaveWearFix = (require(Parent.AvatarExperienceFlags)).FFlagAXMISSaveWearFix

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 56; upvalues: FFlagAXMISSaveWearFix (val); types: a1: table
        return {
            equippableAssets = a1.equippableAssets,
            items = a1.items,
            replaceAllEquippedAssets = a1.replaceAllEquippedAssets,
            shouldClearEquippedMakeup = a1.shouldClearEquippedMakeup,
            bodyColor3s = a1.bodyColor3s,
            bodyScales = a1.bodyScales,
            bodyPartColorRangeIds = a1.bodyPartColorRangeIds,
            makeupAssetsOnHumanoid = if not FFlagAXMISSaveWearFix then nil else a1.makeupAssetsOnHumanoid,
        }
    end
)