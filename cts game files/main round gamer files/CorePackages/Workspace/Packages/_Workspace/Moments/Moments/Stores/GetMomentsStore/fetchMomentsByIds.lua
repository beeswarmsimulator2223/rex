-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.fetchMomentsByIds
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentsGetMomentsStore = require(Parent.DataHydration.MomentsGetMomentsStore)

return function(a1, a2) -- Line: 7; upvalues: MomentsGetMomentsStore (val); types: a1: table, a2: string?
    return MomentsGetMomentsStore(false).getMomentsByIds(a1, a2)
end