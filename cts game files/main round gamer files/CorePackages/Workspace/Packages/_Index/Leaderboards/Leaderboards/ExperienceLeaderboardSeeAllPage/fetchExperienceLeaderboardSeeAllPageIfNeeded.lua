-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Leaderboards.Leaderboards.ExperienceLeaderboardSeeAllPage.fetchExperienceLeaderboardSeeAllPageIfNeeded
-- Decompile time: 1.32 ms

local Leaderboards = script:FindFirstAncestor("Leaderboards")
local Parent = Leaderboards.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local getExperienceLeaderboardSeeAllUrl = require(Leaderboards.ExperienceLeaderboardSeeAllPage.getExperienceLeaderboardSeeAllUrl)
local getExperienceLeaderboardSeeAllPageKey = require(Leaderboards.ExperienceLeaderboardSeeAllPage.getExperienceLeaderboardSeeAllPageKey)
local u26 = {}

return function(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: getExperienceLeaderboardSeeAllUrl (val), getExperienceLeaderboardSeeAllPageKey (val), u26 (val)
    -- upvalues: Parent (val), getSduiApiStore (val), SduiResponseType (val), AppPage (val)
    -- upvalues: SduiApiStorePostConfigContentType (val), SduiCapabilities (val), getSduiTemplateStore (val)
    -- types: a1: string, a2: string?, a4: boolean?
    local v1 = getExperienceLeaderboardSeeAllUrl()
    local v2 = getExperienceLeaderboardSeeAllPageKey(a1)
    local v3 = false

    if a2 ~= nil then
        v3 = u26[v2] ~= a2
    end

    u26[v2] = a2 or false
    local see_all = require(Parent.ServiceContractsProto).apppageplatform.experienceleaderboard.see_all

    ;(getSduiApiStore()).fetchIfNeeded(
        {
            enableTemplateCache = true,
            responseType = SduiResponseType.Protobuf,
            url = v1,
            surfaceKey = AppPage.ExperienceLeaderboardSeeAll,
            configKey = v2,
            loadTimer = a3,
            apiProto = see_all.ExperienceLeaderboardSeeAllResponse,
            postConfig = {
                contentType = SduiApiStorePostConfigContentType.Proto,
                protoMessage = see_all.ExperienceLeaderboardSeeAllRequest,
                body = see_all.ExperienceLeaderboardSeeAllRequest.new({
                    universe_id = tonumber(a1),
                    initial_tab = a2,
                    client_capabilities = SduiCapabilities.buildClientCapabilities(),
                    cached_roblox_component_to_template_id = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.ExperienceLeaderboardSeeAll),
                }),
            },
        },
        a4 or v3
    )

    return v1
end