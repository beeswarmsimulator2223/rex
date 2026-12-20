-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.fetchBuildInspirationSeeMorePage
-- Decompile time: 4.31 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SduiCapabilities = (require(Parent.SduiSharedUtilities)).SduiCapabilities
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationSduiPage = require(script.Parent.fetchBuildInspirationSduiPage)
local getBuildInspirationSeeMorePageKey = require(script.Parent.getBuildInspirationSeeMorePageKey)
local getBuildInspirationSeeMorePageUrl = require(script.Parent.getBuildInspirationSeeMorePageUrl)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: Parent (val), fetchBuildInspirationSduiPage (val), getBuildInspirationSeeMorePageKey (val)
    -- upvalues: getBuildInspirationSeeMorePageUrl (val), BuildInspirationConstants (val), SduiCapabilities (val)
    -- types: a1: string, a3: boolean?
    local spotlight_collection_page = require(Parent.ServiceContractsProto).apppageplatform.spotlightcollection.spotlight_collection_page
    return fetchBuildInspirationSduiPage(
        {
            ownsSession = false,
            configKey = getBuildInspirationSeeMorePageKey(a1),
            url = getBuildInspirationSeeMorePageUrl(),
            requestProto = spotlight_collection_page.SpotlightCollectionPageRequest,
            responseProto = spotlight_collection_page.SpotlightCollectionPageResponse,
            buildBody = function(a1_2)
                -- Line: 25
                -- upvalues: spotlight_collection_page (val), BuildInspirationConstants (upval)
                -- upvalues: SduiCapabilities (upval), a1 (val)
                return spotlight_collection_page.SpotlightCollectionPageRequest.new({
                    spotlight_collection_id = BuildInspirationConstants.SeeMoreCollectionId,
                    session_id = a1_2,
                    client_capabilities = SduiCapabilities.buildClientCapabilities(),
                    page_parameters = {[BuildInspirationConstants.SeeMoreSortParameter] = a1},
                })
            end,
        },
        a2,
        a3
    )
end