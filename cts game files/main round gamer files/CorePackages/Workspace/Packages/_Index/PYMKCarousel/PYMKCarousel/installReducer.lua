-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer
-- Decompile time: 0.70 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local Rodux = dependencies.Rodux
local RoduxNetworking = dependencies.RoduxNetworking
local RoduxAnalytics = require(script.RoduxAnalytics)
local Users = require(script.Users)
local Friends = require(script.Friends)

require(PYMKCarousel.Common.OmniTypes)

return function(a1)
    -- Line: 12
    -- upvalues: Rodux (val), Users (val), Friends (val), RoduxNetworking (val), RoduxAnalytics (val)
    if a1.contentType and a1.treatmentType then
        return (Rodux.combineReducers({
            Users = Users(a1),
            Friends = Friends(a1),
            NetworkStatus = RoduxNetworking.installReducer(),
            Analytics = RoduxAnalytics(a1),
        }))
    end

    return nil
end