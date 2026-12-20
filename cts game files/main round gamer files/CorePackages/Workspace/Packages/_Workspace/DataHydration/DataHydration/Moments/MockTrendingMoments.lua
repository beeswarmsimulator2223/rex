-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.MockTrendingMoments
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

local v1 = {}

for i, j in (require(script.Parent.MomentFixtures)).buildMomentFeedItems(1, 10) do
    table.insert(v1, j.moment)
end

return v1