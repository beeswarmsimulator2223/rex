-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Api.getGameItemDetailsUrl
-- Decompile time: 1.02 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = require(Parent.Http).Url

require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local FStringDebugGameItemDetailsMockPageIdentifier = require(ExperienceStoreServerDrivenUi.Flags.FStringDebugGameItemDetailsMockPageIdentifier)
local u25 = UrlBuilder.new({path = "experience-store/v1beta1/universes/{universeId}/game-item-details", base = Url.APIS_URL})
local u29 = UrlBuilder.new({path = "landing-page-api/mock-api", base = Url.APIS_URL})

return function(a1)
    -- Line: 22
    -- upvalues: FStringDebugGameItemDetailsMockPageIdentifier (val), UrlBuilder (val), u29 (val), u25 (val)
    if FStringDebugGameItemDetailsMockPageIdentifier ~= "" then
        return UrlBuilder.addQueryString(
            u29(),
            {pageidentifier = FStringDebugGameItemDetailsMockPageIdentifier}
        )
    end

    return UrlBuilder.addQueryString(
        u25({universeId = a1.universeId}),
        {itemId = a1.itemId, itemType = a1.itemType}
    )
end