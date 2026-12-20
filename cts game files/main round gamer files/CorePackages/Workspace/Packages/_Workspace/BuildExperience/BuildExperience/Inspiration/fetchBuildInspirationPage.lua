-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.fetchBuildInspirationPage
-- Decompile time: 2.99 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SduiCapabilities = (require(Parent.SduiSharedUtilities)).SduiCapabilities
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationSduiPage = require(script.Parent.fetchBuildInspirationSduiPage)
local getBuildInspirationPageUrl = require(script.Parent.getBuildInspirationPageUrl)

return function(a1, a2)
    -- Line: 13
    -- upvalues: Parent (val), fetchBuildInspirationSduiPage (val), BuildInspirationConstants (val)
    -- upvalues: getBuildInspirationPageUrl (val), SduiCapabilities (val)
    -- types: a2: boolean?
    local build_page = require(Parent.ServiceContractsProto).apppageplatform.build.build_page
    return fetchBuildInspirationSduiPage(
        {
            ownsSession = true,
            configKey = BuildInspirationConstants.ConfigKey,
            url = getBuildInspirationPageUrl(),
            requestProto = build_page.BuildPageRequest,
            responseProto = build_page.BuildPageResponse,
            buildBody = function(a1)
                -- Line: 24
                -- upvalues: build_page (val), BuildInspirationConstants (upval), SduiCapabilities (upval)
                return build_page.BuildPageRequest.new({
                    page_id = BuildInspirationConstants.PageId,
                    session_id = a1,
                    client_capabilities = SduiCapabilities.buildClientCapabilities(),
                })
            end,
        },
        a1,
        a2
    )
end