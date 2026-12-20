-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.getHomeSortDetailPageKey
-- Decompile time: 0.55 ms

local Home = script:FindFirstAncestor("Home")
local HomeSortDetailConstants = require(Home.HomeSortDetailPage.HomeSortDetailConstants)

return function(a1, a2) -- Line: 5; upvalues: HomeSortDetailConstants (val); types: a1: string?, a2: number?
    local v1 = if a1 == nil then "Unknown" else if a1 ~= "" then a1 else "Unknown"

    if a2 ~= nil then
        return (("%*-%*-%*"):format(HomeSortDetailConstants.ConfigKeyPrefix, v1, a2))
    end

    return (("%*-%*"):format(HomeSortDetailConstants.ConfigKeyPrefix, v1))
end