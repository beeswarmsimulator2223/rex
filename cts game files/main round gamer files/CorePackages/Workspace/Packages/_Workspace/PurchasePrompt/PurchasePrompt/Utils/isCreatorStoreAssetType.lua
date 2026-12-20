-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isCreatorStoreAssetType
-- Decompile time: 1.37 ms

local Parent = script.Parent.Parent

function isCreatorStoreAssetType(a1) -- Line: 3; types: a1: string
    if a1 ~= nil and type(a1) == "string" then
        for i, j in {"Model", "Plugin", "Audio", "Decal", "FontFamily", "MeshPart", "Video"} do
            if a1 == j then
                return true
            end
        end

        return false
    end

    return false
end

return isCreatorStoreAssetType