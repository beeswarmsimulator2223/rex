-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getPartNamesInHierarchyOrder
-- Decompile time: 0.58 ms

return function(a1) -- Line: 5
    if Enum.AssetType.LeftArm == a1 then
        return {"LeftUpperArm", "LeftLowerArm", "LeftHand"}
    end

    if Enum.AssetType.RightArm == a1 then
        return {"RightUpperArm", "RightLowerArm", "RightHand"}
    end

    if Enum.AssetType.LeftLeg == a1 then
        return {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot"}
    end

    if Enum.AssetType.RightLeg == a1 then
        return {"RightUpperLeg", "RightLowerLeg", "RightFoot"}
    end

    if Enum.AssetType.DynamicHead == a1 then
        return {"Head"}
    end

    if Enum.AssetType.Torso == a1 then
        return {"LowerTorso", "UpperTorso"}
    end

    assert(false, "Invalid asset type")

    return {}
end