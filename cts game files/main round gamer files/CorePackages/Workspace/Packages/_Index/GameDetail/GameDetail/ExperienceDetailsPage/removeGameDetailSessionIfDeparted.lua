-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.removeGameDetailSessionIfDeparted
-- Decompile time: 0.86 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(Parent.NavigationRodux)

local SessionType = require(Parent.RobloxAppSessionization).SessionType
local hasPageInCurrentRoute = require(Parent.DiscoveryRouting).hasPageInCurrentRoute

return function(a1, a2) -- Line: 11; upvalues: hasPageInCurrentRoute (val), AppPage (val), SessionType (val)
    if a1 and a2 then
        local v1 = hasPageInCurrentRoute(a2, AppPage.GameDetail, true)
            or hasPageInCurrentRoute(a2, AppPage.ExperienceDetail, true)

        if not v1 then
            a1:RemoveSession(SessionType.StructuralIdentifier.GameDetailSource)
        end
    end
end