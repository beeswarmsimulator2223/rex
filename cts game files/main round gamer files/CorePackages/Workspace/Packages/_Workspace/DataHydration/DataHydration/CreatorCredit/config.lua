-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorCredit.config
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Http = require(Parent.Http)

return {
    pollIntervalSeconds = 30,
    quotaSummaryUrl = ("%*credit-metering-service/v1/quotaSummary"):format(Http.Url.APIS_URL),
    dailyLimitUrl = ("%*credit-metering-service/v1/dailyLimit"):format(Http.Url.APIS_URL),
}