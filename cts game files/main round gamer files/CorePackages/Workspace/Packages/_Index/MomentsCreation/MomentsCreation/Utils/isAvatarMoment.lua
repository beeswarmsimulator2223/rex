-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.isAvatarMoment
-- Decompile time: 0.69 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local MomentType = require(MomentsCreation.Enums.MomentType)

return function(a1) -- Line: 5; upvalues: MomentType (val)
    local v1 = false

    if type(a1) == "table" then
        v1 = a1.MomentType == MomentType.Avatar
    end

    return v1
end