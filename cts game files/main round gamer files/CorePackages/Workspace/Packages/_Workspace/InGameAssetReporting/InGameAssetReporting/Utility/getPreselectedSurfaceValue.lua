-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.Utility.getPreselectedSurfaceValue
-- Decompile time: 1.35 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
require(InGameAssetReporting.Analysis.SceneAnalysis)

function getPreselectedSurfaceValue(a1) -- Line: 14
    if a1 == nil then
        return nil
    end

    local extractedAssets = a1.extractedAssets

    if #a1.extractedPlayers > 0 then
        return "avatar"
    end

    if not (#extractedAssets.Image > 0)
        and not (#extractedAssets.Mesh > 0)
        and not (#extractedAssets.Model > 0)
        and not (#extractedAssets.Package > 0)
        and not (#extractedAssets.Video > 0) then
        if #extractedAssets.Text > 0 then
            return "text"
        end

        return nil
    end

    return "item"
end

return getPreselectedSurfaceValue