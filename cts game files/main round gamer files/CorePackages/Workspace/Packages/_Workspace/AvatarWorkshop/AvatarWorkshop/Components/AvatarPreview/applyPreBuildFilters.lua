-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.applyPreBuildFilters
-- Decompile time: 0.57 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

return function(a1, a2) -- Line: 11; types: a2: table
    local v1 = {
        humanoidDescription = a1.humanoidDescription:Clone(),
        rigType = a1.rigType,
        gearId = a1.gearId,
    }

    for i, j in a2 do
        v1 = j(v1)
    end

    return v1
end