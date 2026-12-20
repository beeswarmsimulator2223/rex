-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getToolAsset
-- Decompile time: 2.08 ms

return function(a1, a2) -- Line: 2
    return (a1.loadAssetForEquip(a2):andThen(function(a1) -- Line: 5
        if a1:IsA("Tool") then
            return a1
        end

        for i, v in ipairs((a1:GetChildren())) do
            if v:IsA("Tool") then
                return v
            end
        end
    end)):catch(function(a1) -- Line: 17
        return nil
    end)
end