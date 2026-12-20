-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getAssetInfoUtil
-- Decompile time: 2.51 ms

local Parent = script.Parent.Parent
local isCreatorStoreAssetType = require(Parent.Utils.isCreatorStoreAssetType)

require(Parent.Promise)

return {
    isAssetValid = function(a1) -- Line: 17; upvalues: isCreatorStoreAssetType (val)
        if not isCreatorStoreAssetType(a1.type) then
            return true
        end

        if a1.id and a1.type and a1.typeId and a1.creator then
            return true
        end

        return false
    end,
    fromAsset = function(a1) -- Line: 29
        return {
            id = a1.id,
            type = a1.type,
            typeId = a1.typeId,
            creator = a1.creator,
            description = a1.description,
            isPublicDomainEnabled = a1.isPublicDomainEnabled,
            name = a1.name,
        }
    end,
}