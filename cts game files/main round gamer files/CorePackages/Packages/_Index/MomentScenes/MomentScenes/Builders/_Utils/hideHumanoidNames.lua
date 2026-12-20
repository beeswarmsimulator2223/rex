-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.hideHumanoidNames
-- Decompile time: 0.57 ms

local function hideHumanoid(a1) -- Line: 8; types: a1: userdata
    a1.NameOcclusion = Enum.NameOcclusion.OccludeAll
    a1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    a1.NameDisplayDistance = 0
end

return function(a1) -- Line: 14; types: a1: userdata
    if a1:IsA("Humanoid") then
        a1.NameOcclusion = Enum.NameOcclusion.OccludeAll
        a1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        a1.NameDisplayDistance = 0
    end

    for i, j in a1:GetDescendants() do
        if j:IsA("Humanoid") then
            j.NameOcclusion = Enum.NameOcclusion.OccludeAll
            j.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            j.NameDisplayDistance = 0
        end
    end
end