-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameDeveloperProduct.GameDeveloperProductUrlBuilder
-- Decompile time: 0.73 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)

return {
    buildStatusesUrl = (require(Parent.UrlBuilder)).UrlBuilder.new({
        path = "game-transactions/v1/receipts",
        query = "playerId={playerId}&placeId={placeId}&status=pending&locationType=ExperienceDetailPage",
        base = Http.Url.APIS_URL,
    }),
}