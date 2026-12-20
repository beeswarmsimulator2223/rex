-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.notifyCommunityMembershipChanged
-- Decompile time: 0.57 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local DataHydration = require(Parent.DataHydration)

return function() -- Line: 10; upvalues: DataHydration (val)
    DataHydration.Group.getGroupInfoStore(false).notifyMembershipChanged()
end