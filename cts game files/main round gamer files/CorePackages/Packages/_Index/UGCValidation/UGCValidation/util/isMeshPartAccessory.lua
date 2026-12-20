-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.isMeshPartAccessory
-- Decompile time: 0.86 ms

return function(a1) -- Line: 1; types: a1: userdata
    if a1:IsA("Accessory") then
        local Handle = a1:FindFirstChild("Handle")

        if Handle and Handle:IsA("MeshPart") then
            return true
        end
    end

    return false
end