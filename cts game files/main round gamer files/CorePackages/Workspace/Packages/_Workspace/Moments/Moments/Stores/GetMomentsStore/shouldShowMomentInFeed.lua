-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.shouldShowMomentInFeed
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentStatus = require(Parent.MomentsTypes).Enums.MomentStatus

return function(a1) -- Line: 11; upvalues: MomentStatus (val)
    if a1.status == MomentStatus.Deleted or a1.isModerated == true then
        return false
    end

    return true
end