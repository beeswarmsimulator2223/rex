-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.GameConfigurationActions
-- Decompile time: 16.22 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydration = require(Parent.DataHydration)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local UniverseSearch = require(Parent.DataHydration.UniverseSearch)
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local GetBuildExperienceRefreshStore = require(BuildExperience.Stores.GetBuildExperienceRefreshStore)
local rehydrateGameMetadata = require(BuildExperience.utils.rehydrateGameMetadata)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local u52 = game:DefineFastInt("BuildExperienceSetAudiencesMaxRetries", 3)
local u58 = game:DefineFastInt("BuildExperienceSetAudiencesRetryDelayMs", 3000)
local u64 = game:DefineFastFlag("BuildExperienceSecondActivateAfterSetAudiences", false)
local debug = CreatorAgentChat.debug
local u68 = UrlBuilder.fromString("create:dashboard/creations/experiences/{universeId}/configure")
local u71 = UrlBuilder.fromString("create:dashboard/creations/experiences/{universeId}/experience-questionnaire")

local function saveAndPublishPlace(a1) -- Line: 52; upvalues: debug (val), CreatorAgentChat (val), HttpClient (val)
    debug.log(
        "info",
        "GameConfigurationActions save_and_publish started",
        {placeId = a1.placeId}
    )
    return HttpClient.asPromise((CreatorAgentChat.getCreatorAgentChatStore().sessionSaveAndPublish(a1)))
end

local function buildPublicAudiences(a1) -- Line: 118; upvalues: UniverseActivation (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j ~= UniverseActivation.Audience.Public
            and j ~= UniverseActivation.Audience.Friends then
            table.insert(v1, j)
        end
    end

    table.insert(v1, UniverseActivation.Audience.Public)

    return v1
end

local function updateCachedAudience(a1, a2, a3)
    -- Line: 132
    -- upvalues: UniverseConfiguration (val)
    -- types: a1: number, a2: table, a3: boolean?
    local v1 = UniverseConfiguration.getPrivacyTypeForAudiences(a2)
    local v2 = UniverseConfiguration.getUniverseConfigurationStore()

    v2.updateConfiguration(
        a1,
        {privacyType = v1, audiences = a2}
    )

    v2.updateSummary(
        a1,
        {isActive = a3, privacyType = v1, audiences = a2}
    )
end

local function hasPublicAudience(a1) -- Line: 146; upvalues: UniverseActivation (val); types: a1: table?
    local v1 = false

    if a1 ~= nil then
        v1 = table.find(a1, UniverseActivation.Audience.Public) ~= nil
    end

    return v1
end

local function audienceFailure(a1, a2) -- Line: 153; upvalues: FFlagBuildExperienceActionOutcomeTelemetry (val)
    local v1 = {stage = "set_audience"}
    local v2 = if typeof(a1) ~= "table" or a1.errorMessage == nil then
        tostring(a1)
    else
        tostring(a1.errorMessage)
    v1.errorMessage = v2
    v1.publishResult = a2
    v1.cause = if not FFlagBuildExperienceActionOutcomeTelemetry then nil else a1

    return v1
end

local function setAudiencesForPublish(a1, a2, a3)
    -- Line: 164
    -- upvalues: buildPublicAudiences (val), Promise (val), u52 (val), u58 (val), updateCachedAudience (val)
    -- upvalues: UniverseActivation (val), debug (val)
    -- types: a2: number, a3: table
    local u5 = buildPublicAudiences(a3)
    return (Promise.retryWithDelay(
        function() -- Line: 170; upvalues: a1 (val), a2 (val), u5 (val)
            return a1.setAudiences(a2, u5)
        end,
        u52,
        u58 / 1000
    )):andThen(function(a1)
        -- Line: 173
        -- upvalues: updateCachedAudience (upval), a2 (val), UniverseActivation (upval), debug (upval), Promise (upval)
        updateCachedAudience(a2, a1.audiences, true)

        local audiences = a1.audiences
        local v1 = false

        if audiences ~= nil then
            v1 = table.find(audiences, UniverseActivation.Audience.Public) ~= nil
        end

        if v1 then
            return a1
        end

        debug.log(
            "warn",
            "GameConfigurationActions set audience missing Public",
            {universeId = a2}
        )

        return Promise.reject({errorMessage = "setAudiences did not return a Public audience"})
    end)
end

return {
    PublishFailureStage = {SetAudience = "set_audience"},
    getCreatorHubConfigureUrl = function(a1) -- Line: 29; upvalues: u68 (val); types: a1: number
        return u68({universeId = a1})
    end,
    getCreatorHubAnalyticsUrl = function(a1, a2, a3) -- Line: 38; upvalues: UrlBuilder (val); types: a1: number, a2: string, a3: string?
        local v1 = UrlBuilder.fromString((("create:dashboard/creations/experiences/{universeId}/%*"):format(a2)))({universeId = a1})

        if a3 ~= nil then
            v1 = UrlBuilder.addQueryString(
                v1,
                {rangeType = a3}
            )
        end

        return v1
    end,
    publishExperience = function(a1)
        -- Line: 188
        -- upvalues: saveAndPublishPlace (val), UniverseActivation (val), setAudiencesForPublish (val), Promise (val)
        -- upvalues: audienceFailure (val), debug (val), u64 (val), rehydrateGameMetadata (val)
        -- types: a1: table
        local u41

        local function publishPlace() -- Line: 198; upvalues: saveAndPublishPlace (upval), a1 (val)
            return saveAndPublishPlace({placeId = a1.placeId, title = a1.title, description = a1.description})
        end

        if not a1.isActive then
            local u20 = UniverseActivation.getUniverseActivationStore()
            debug.log(
                "info",
                "GameConfigurationActions publish activate-and-set-audience started",
                {universeId = a1.universeId, placeId = a1.placeId}
            )

            local function setPublicAudience()
                -- Line: 223
                -- upvalues: setAudiencesForPublish (upval), u20 (val), a1 (val), u64 (upval), debug (upval)
                return (setAudiencesForPublish(u20, a1.universeId, a1.audiences)):andThen(function()
                    -- Line: 224
                    -- upvalues: u64 (upval), u20 (upval), a1 (upval), debug (upval)
                    if u64 then
                        return (u20.activate(a1.universeId)):catch(function(a1_2)
                            -- Line: 226
                            -- upvalues: debug (upval), a1 (upval)
                            debug.log(
                                "warn",
                                "GameConfigurationActions second activate failed",
                                {error = tostring(a1_2), universeId = a1.universeId}
                            )
                        end)
                    end

                    return nil
                end)
            end

            u41 = ((u20.activate(a1.universeId)):andThen(function() -- Line: 238; upvalues: publishPlace (val)
                return publishPlace()
            end)):andThen(function(a1_2)
                -- Line: 241
                -- upvalues: setAudiencesForPublish (upval), u20 (val), a1 (val), u64 (upval), debug (upval)
                -- upvalues: Promise (upval), audienceFailure (upval)
                return ((setAudiencesForPublish(u20, a1.universeId, a1.audiences)):andThen(function()
                    -- Line: 224
                    -- upvalues: u64 (upval), u20 (upval), a1 (upval), debug (upval)
                    if u64 then
                        return (u20.activate(a1.universeId)):catch(function(a1_2)
                            -- Line: 226
                            -- upvalues: debug (upval), a1 (upval)
                            debug.log(
                                "warn",
                                "GameConfigurationActions second activate failed",
                                {error = tostring(a1_2), universeId = a1.universeId}
                            )
                        end)
                    end

                    return nil
                end)):andThen(
                    function() -- Line: 242; upvalues: a1_2 (val)
                        return a1_2
                    end,
                    function(a1) -- Line: 244; upvalues: Promise (upval), audienceFailure (upval), a1_2 (val)
                        return Promise.reject((audienceFailure(a1, a1_2)))
                    end
                )
            end)
        else
            local u6 = UniverseActivation.getUniverseActivationStore()
            u41 = (saveAndPublishPlace({placeId = a1.placeId, title = a1.title, description = a1.description})):andThen(function(a1_2)
                -- Line: 210
                -- upvalues: setAudiencesForPublish (upval), u6 (val), a1 (val), Promise (upval)
                -- upvalues: audienceFailure (upval)
                return (setAudiencesForPublish(u6, a1.universeId, a1.audiences)):andThen(
                    function() -- Line: 211; upvalues: a1_2 (val)
                        return a1_2
                    end,
                    function(a1) -- Line: 213; upvalues: Promise (upval), audienceFailure (upval), a1_2 (val)
                        return Promise.reject((audienceFailure(a1, a1_2)))
                    end
                )
            end)
        end

        return (u41:finally(function() -- Line: 250; upvalues: rehydrateGameMetadata (upval), a1 (val), u41 (ref)
            rehydrateGameMetadata(a1.universeId)
            return u41
        end))
    end,
    getExperienceQuestionnaireUrl = function(a1) -- Line: 48; upvalues: u71 (val); types: a1: number
        return u71({universeId = a1})
    end,
    saveAndPublishPlace = saveAndPublishPlace,
    archiveGame = function(a1)
        -- Line: 62
        -- upvalues: debug (val), UniverseConfiguration (val), UniverseSearch (val)
        -- upvalues: GetBuildExperienceRefreshStore (val), FFlagBuildExperienceActionOutcomeTelemetry (val)
        -- upvalues: Promise (val)
        -- types: a1: number
        debug.log(
            "info",
            "GameConfigurationActions archive started",
            {universeId = a1}
        )
        return ((UniverseConfiguration.getUniverseConfigurationStore().patchConfiguration(
            a1,
            {isArchived = true}
        )):andThen(function()
            -- Line: 68
            -- upvalues: debug (upval), a1 (val), UniverseSearch (upval), GetBuildExperienceRefreshStore (upval)
            debug.log(
                "info",
                "GameConfigurationActions archive succeeded",
                {universeId = a1}
            )

            UniverseSearch.getUniverseSearchStore().invalidateAll()
            GetBuildExperienceRefreshStore().bumpRefreshTick()
        end)):catch(function(a1_2)
            -- Line: 75
            -- upvalues: debug (upval), a1 (val), FFlagBuildExperienceActionOutcomeTelemetry (upval), Promise (upval)
            debug.log(
                "warn",
                "GameConfigurationActions archive failed",
                {error = tostring(a1_2), universeId = a1}
            )

            if FFlagBuildExperienceActionOutcomeTelemetry then
                return Promise.reject(a1_2)
            end
        end)
    end,
    updateCachedAudience = updateCachedAudience,
    updateTitleDescription = function(a1, a2, a3)
        -- Line: 87
        -- upvalues: debug (val), UniverseConfiguration (val), UniverseSearch (val), DataHydration (val)
        -- types: a1: number, a2: string, a3: string
        debug.log(
            "info",
            "GameConfigurationActions title and description update started",
            {universeId = a1}
        )
        return ((UniverseConfiguration.getUniverseConfigurationStore()).patchConfiguration(
            a1,
            {name = a2, description = a3}
        )):andThen(function(a1_2)
            -- Line: 97
            -- upvalues: UniverseSearch (upval), a1 (val), a2 (val), a3 (val), DataHydration (upval), debug (upval)
            (UniverseSearch.getUniverseSearchStore()).updateSearchItem(
                a1,
                {name = a2, description = a3}
            )

            local v1 = DataHydration.Game.getGameInfoStore(false)

            if v1.updateGameInfo == nil then
                debug.log(
                    "warn",
                    "GameConfigurationActions updateGameInfo unavailable",
                    {source = "updateTitleDescription", universeId = a1}
                )
                return a1_2
            end

            v1.updateGameInfo(
                tostring(a1),
                {name = a2, description = a3}
            )

            return a1_2
        end)
    end,
}