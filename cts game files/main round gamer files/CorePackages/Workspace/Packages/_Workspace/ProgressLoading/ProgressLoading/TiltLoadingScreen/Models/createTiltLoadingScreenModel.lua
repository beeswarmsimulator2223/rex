-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Models.createTiltLoadingScreenModel
-- Decompile time: 78.91 ms

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent_2 = Parent.Parent
local Signals = require(Parent_2.Signals)
local Http = require(Parent_2.Http)
local DataHydration = require(Parent_2.DataHydration)
local QueueExperimentation = require(Parent_2.SocialExperiments).QueueExperimentation
local CachedPolicyService = require(Parent_2.CachedPolicyService)
local MarketplaceGetMarketplaceAssetStore = require(Parent_2.DataHydration.MarketplaceGetMarketplaceAssetStore)
local LoadingScreenTelemetry = require(Parent.LoadingScreenTelemetry)
local SharedFlags = require(Parent_2.SharedFlags)
local Constants = require(TiltLoadingScreen.Constants)
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local ExperienceService = game:GetService("ExperienceService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local FFlagEnableLuaAppsFollowUserId = SharedFlags.FFlagEnableLuaAppsFollowUserId
local FFlagLoadingScreenSharedUniverseId = SharedFlags.FFlagLoadingScreenSharedUniverseId
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver
local EngineFeature = game:GetEngineFeature("QueuePositionEnabled")
local u75 = game:GetEngineFeature("ExperienceServiceFollowUserIdEnabled") and FFlagEnableLuaAppsFollowUserId
local EngineFeature_2 = game:GetEngineFeature("PlaceJoinStateEnabled")
local u84 = Http.NetworkLayers.requestInternalWrapper(HttpService)

local function defaultFetchUniverseId(a1) -- Line: 83; upvalues: Http (val), u84 (val); types: a1: number
    local v1, v2 = u84(string.format("%suniverses/v1/places/%d/universe", Http.Url.APIS_URL, a1), "GET"):await()

    if v1 and v2 and v2.responseBody then
        return v2.responseBody.universeId
    end

    return nil
end

local function defaultFetchProductInfo(a1) -- Line: 92; upvalues: MarketplaceService (val); types: a1: number
    return (MarketplaceService:GetProductInfoAsync(a1))
end

local function defaultFetchPlayerLocalizationChoice(a1)
    -- Line: 96
    -- upvalues: u84 (val), Http (val)
    -- types: a1: string
    return (u84(string.format("%sv1/user-localization-settings/player-choice/%s", Http.Url.GAME_INTERNATIONALIZATION_URL, a1), "GET")):andThen(function(a1_2)
        -- Line: 104
        -- upvalues: a1 (val)
        if not a1_2 or not a1_2.responseBody then
            error({
                errorType = "PlayerLocalizationChoiceResponseError",
                responseCode = a1_2 and a1_2.responseCode,
                errorMessage = if not a1_2 then "No response" else "Missing response body",
                customFields = {universeId = a1},
            })
        end

        local responseBody = a1_2.responseBody

        if responseBody.IsPlayerChoiceEnabled == nil then
            error({
                errorType = "PlayerLocalizationChoiceMissingKey",
                errorMessage = "Missing IsPlayerChoiceEnabled in response body",
                responseCode = a1_2.responseCode,
                customFields = {universeId = a1, responseBody = responseBody},
            })
        end

        return responseBody
    end)
end

local function getQueueTreatment()
    -- Line: 127
    -- upvalues: EngineFeature_2 (val), QueueExperimentation (val), Constants (val)
    if not EngineFeature_2 then
        return nil
    end

    if QueueExperimentation.getIsAutoJoinNewServerEnabled() then
        return Constants.AUTO_JOIN_TREATMENT
    end

    if QueueExperimentation.getIsJoinNewServerButtonEnabled() then
        return Constants.JOIN_NEW_SERVER_TREATMENT
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 140
    -- upvalues: ExperienceService (val), GuiService (val), defaultFetchUniverseId (val), defaultFetchProductInfo (val)
    -- upvalues: CachedPolicyService (val), defaultFetchPlayerLocalizationChoice (val)
    -- upvalues: MarketplaceGetMarketplaceAssetStore (val), createDataCache (val), createDataResolver (val)
    -- upvalues: LoadingScreenTelemetry (val), Signals (val), FFlagLoadingScreenSharedUniverseId (val)
    -- upvalues: EngineFeature_2 (val), QueueExperimentation (val), Constants (val), u75 (val), EngineFeature (val)
    -- upvalues: UserInputService (val)
    -- types: a1: number, a2: table?, a3: number?
    local fetchIsSubjectToChinaPolicies, fetchPlayerLocalizationChoice, fetchProductInfo, fetchUniverseId, v1
    local dataModel = if not a2 then game else if not a2.dataModel then game else a2.dataModel
    local experienceService = if not a2 then
        ExperienceService
    else
        if not a2.experienceService then ExperienceService else a2.experienceService
    local guiService = if not a2 then
        GuiService
    else
        if not a2.guiService then GuiService else a2.guiService

    if not a2 then
        fetchUniverseId = defaultFetchUniverseId
    else
        fetchUniverseId = a2.fetchUniverseId

        if not fetchUniverseId then
            fetchUniverseId = defaultFetchUniverseId
        end
    end

    if not a2 then
        fetchProductInfo = defaultFetchProductInfo
    else
        fetchProductInfo = a2.fetchProductInfo

        if not fetchProductInfo then
            fetchProductInfo = defaultFetchProductInfo
        end
    end

    if not a2 then
        function fetchIsSubjectToChinaPolicies() -- Line: 153; upvalues: CachedPolicyService (upval)
            return CachedPolicyService:IsSubjectToChinaPolicies()
        end
    else
        fetchIsSubjectToChinaPolicies = a2.fetchIsSubjectToChinaPolicies

        if not fetchIsSubjectToChinaPolicies then
            function fetchIsSubjectToChinaPolicies() -- Line: 153; upvalues: CachedPolicyService (upval)
                return CachedPolicyService:IsSubjectToChinaPolicies()
            end
        end
    end

    if not a2 then
        fetchPlayerLocalizationChoice = defaultFetchPlayerLocalizationChoice
    else
        fetchPlayerLocalizationChoice = a2.fetchPlayerLocalizationChoice

        if not fetchPlayerLocalizationChoice then
            fetchPlayerLocalizationChoice = defaultFetchPlayerLocalizationChoice
        end
    end

    local function readServerStatusText() -- Line: 159; upvalues: guiService (val)
        if not guiService.GetUiMessage then
            return ""
        end

        local success, err = pcall(guiService.GetUiMessage, guiService)

        if success and type(err) == "string" then
            return err
        end

        return ""
    end

    local u44 = MarketplaceGetMarketplaceAssetStore(false)
    local u46 = createDataCache()
    local u52 = createDataResolver({
        supportsMultiGet = false,
        cache = u46,
        logError = function(a1) -- Line: 171; upvalues: LoadingScreenTelemetry (upval)
            if type(a1) == "table" then
                LoadingScreenTelemetry.countPlayerLocalizationChoiceFailed({responseCode = a1.responseCode, errorType = a1.errorType})
                return
            end

            LoadingScreenTelemetry.countPlayerLocalizationChoiceFailed({errorType = "PlayerLocalizationChoiceFetchError"})
        end,
        fetchFn = function(a1) -- Line: 183; upvalues: fetchPlayerLocalizationChoice (val); types: a1: string
            return fetchPlayerLocalizationChoice(a1)
        end,
    })
    local PlaceId = if a3 ~= nil then a1 else if not (a1 > 0) then dataModel.PlaceId else a1
    local u106, u107 = Signals.createSignal(if not (PlaceId > 0) then 0 else PlaceId)
    local GameId = if a3 == nil then dataModel.GameId else a3
    local getJoiningUniverseId = if not FFlagLoadingScreenSharedUniverseId then
        nil
    else
        if not a2 then nil else a2.getJoiningUniverseId
    local v2, u136 = Signals.createSignal(if not (GameId > 0) then 0 else GameId)
    local u139 = getJoiningUniverseId or v2
    local AUTO_JOIN_TREATMENT = if a3 == nil then
        if EngineFeature_2 then
            if not QueueExperimentation.getIsAutoJoinNewServerEnabled() then
                if not QueueExperimentation.getIsJoinNewServerButtonEnabled() then
                    nil
                else
                    Constants.JOIN_NEW_SERVER_TREATMENT
            else
                Constants.AUTO_JOIN_TREATMENT
        else
            nil
    else
        nil
    local v3 = Signals.createSignal(AUTO_JOIN_TREATMENT)
    local v4, u167 = Signals.createSignal("")
    local u171, u172 = Signals.createSignal(nil)
    local createSignal_3 = Signals.createSignal

    if a3 ~= nil then
        v1 = ""
    elseif guiService.GetUiMessage then
        local success, err = pcall(guiService.GetUiMessage, guiService)
        v1 = if not success then "" else if type(err) ~= "string" then "" else err
    else
        v1 = ""
    end

    local v5, u201 = createSignal_3(v1)
    local u205, u206 = Signals.createSignal(0)
    local v6, u211 = Signals.createSignal(false)
    local v7 = Signals.createComputed(function(a1) -- Line: 208; upvalues: u106 (val), u44 (val)
        local v1 = u106(a1)

        if v1 <= 0 then
            return nil
        end

        local v2 = u44.getMarketplaceAssetInfo((tostring(v1))).data(a1)

        if v2 then
            return {
                name = v2.name,
                creatorName = v2.creatorName,
                creatorHasVerifiedBadge = v2.creatorHasVerifiedBadge,
            }
        end

        return nil
    end)
    local u233 = false
    local v8 = Signals.createComputed(function(a1)
        -- Line: 224
        -- upvalues: u139 (val), u233 (ref), LoadingScreenTelemetry (upval), u52 (val)
        local v1 = u139(a1)

        if v1 <= 0 then
            if not u233 then
                u233 = true
                LoadingScreenTelemetry.countAutoTranslateZeroUniverseId()
            end

            return nil
        end

        local v2 = u52.getAndFetchItem((tostring(v1))).data(a1)

        if v2 then
            return v2.IsPlayerChoiceEnabled
        end

        return nil
    end)
    local u251 = false
    local u252 = false
    local u253 = nil
    local u254 = nil
    local u255 = nil
    local u256 = nil
    local u257 = nil
    local u258 = nil
    local u259 = nil
    local u260 = false
    local u261 = false

    local function cancel(a1) -- Line: 250; types: a1: thread?
        if a1 and coroutine.status(a1) ~= "dead" then
            task.cancel(a1)
        end
    end

    local function disconnect(a1) -- Line: 256; types: a1: userdata?
        if a1 then
            a1:Disconnect()
        end

        return nil
    end

    local function readFollowUserId() -- Line: 263; upvalues: u75 (upval), experienceService (val)
        if u75 and experienceService.GetFollowUserId then
            local success, err = pcall(experienceService.GetFollowUserId, experienceService)

            if success and type(err) == "number" then
                return err
            end

            return 0
        end

        return 0
    end

    local function readExposureFollowUserId() -- Line: 271; upvalues: experienceService (val)
        if not experienceService.GetFollowUserId then
            return 0
        end

        local success, err = pcall(experienceService.GetFollowUserId, experienceService)

        if success and type(err) == "number" then
            return err
        end

        return 0
    end

    local function readQueuePosition() -- Line: 279; upvalues: EngineFeature (upval), experienceService (val)
        if EngineFeature and experienceService.GetQueuePosition then
            local success, err = pcall(experienceService.GetQueuePosition, experienceService)

            if success and type(err) == "number" then
                return err
            end

            return nil
        end

        return nil
    end

    local function updateQueuePosition()
        -- Line: 287
        -- upvalues: u172 (val), EngineFeature (upval), experienceService (val)
        local v1

        if not EngineFeature then
            v1 = nil
        elseif experienceService.GetQueuePosition then
            local success, err = pcall(experienceService.GetQueuePosition, experienceService)
            v1 = if not success then nil else if type(err) ~= "number" then nil else err
        else
            v1 = nil
        end

        u172(v1)
    end

    local function logQueueExposureIfNeeded(a1)
        -- Line: 291
        -- upvalues: u260 (ref), Constants (upval), u106 (val), experienceService (val), QueueExperimentation (upval)
        -- types: a1: string
        if not u260 and a1 == Constants.QUEUED_STATE then
            local v1 = u106(false)

            if not (v1 <= 0) then
                if experienceService.GetFollowUserId then
                    local success, err = pcall(experienceService.GetFollowUserId, experienceService)
                    v1 = if not success then 0 else if type(err) ~= "number" then 0 else err
                else
                    v1 = 0
                end

                if not (v1 <= 0) and QueueExperimentation.isInExperiment() then
                    u260 = true
                    QueueExperimentation.logExposure()
                end
            end
        end
    end

    local function updateJoinState(a1)
        -- Line: 305
        -- upvalues: u167 (val), Constants (upval), u172 (val), u260 (ref), u106 (val), experienceService (val)
        -- upvalues: QueueExperimentation (upval)
        -- types: a1: string?
        if type(a1) ~= "string" then
            return
        end

        u167(a1)

        if a1 ~= Constants.QUEUED_STATE then
            u172(nil)
        end

        if not u260 and a1 == Constants.QUEUED_STATE then
            local v1 = u106(false)

            if not (v1 <= 0) then
                if experienceService.GetFollowUserId then
                    local success, err = pcall(experienceService.GetFollowUserId, experienceService)
                    v1 = if not success then 0 else if type(err) ~= "number" then 0 else err
                else
                    v1 = 0
                end

                if not (v1 <= 0) then
                    if not QueueExperimentation.isInExperiment() then
                        return
                    end

                    u260 = true
                    QueueExperimentation.logExposure()
                end
            end
        end
    end

    local function resolveUniverseId(a1)
        -- Line: 316
        -- upvalues: u252 (ref), u139 (val), u136 (val), u254 (ref)
        -- types: a1: number
        if not u252 and not (a1 <= 0) and not (0 < (u139(false))) then
            u136(a1)

            local v1 = u254

            if v1 then
                v1:Disconnect()
            end

            u254 = nil
        end
    end

    local function watchUniverseId()
        -- Line: 324
        -- upvalues: u254 (ref), u252 (ref), getJoiningUniverseId (val), u139 (val), dataModel (val), u136 (val)
        local v1 = u254

        if v1 then
            v1:Disconnect()
        end

        u254 = nil

        if not u252 and not getJoiningUniverseId and not (0 < (u139(false))) then
            u254 = (dataModel:GetPropertyChangedSignal("GameId")):Connect(function()
                -- Line: 329
                -- upvalues: dataModel (upval), u252 (upval), u139 (upval), u136 (upval), u254 (upval)
                local GameId = dataModel.GameId

                if not u252 and not (GameId <= 0) then
                    if 0 < (u139(false)) then
                        return
                    end

                    u136(GameId)

                    local v1 = u254

                    if v1 then
                        v1:Disconnect()
                    end

                    u254 = nil
                end
            end)
            local GameId = dataModel.GameId

            if not u252 and not (GameId <= 0) then
                if 0 < (u139(false)) then
                    return
                end

                u136(GameId)

                local v2 = u254

                if v2 then
                    v2:Disconnect()
                end

                u254 = nil
            end
        end
    end

    local function fetchUniverseIdForPlace(a1)
        -- Line: 335
        -- upvalues: getJoiningUniverseId (val), u139 (val), u259 (ref), fetchUniverseId (val), u252 (ref), u106 (val)
        -- upvalues: u136 (val), u254 (ref)
        -- types: a1: number
        if not getJoiningUniverseId then
            local v1 = u139(false)

            if not (v1 > 0) then
                v1 = u259

                if v1 and coroutine.status(v1) ~= "dead" then
                    task.cancel(v1)
                end

                u259 = task.defer(function()
                    -- Line: 340
                    -- upvalues: fetchUniverseId (upval), a1 (val), u252 (upval), u106 (upval), u139 (upval)
                    -- upvalues: u136 (upval), u254 (upval)
                    local success, err = pcall(fetchUniverseId, a1)

                    if not u252
                        and a1 == u106(false)
                        and success
                        and type(err) == "number"
                        and not u252
                        and not (err <= 0) then
                        if 0 < (u139(false)) then
                            return
                        end

                        u136(err)

                        local v1 = u254

                        if v1 then
                            v1:Disconnect()
                        end

                        u254 = nil
                    end
                end)
            end
        end
    end

    local function fetchGameDataForPlace(a1)
        -- Line: 348
        -- upvalues: u258 (ref), fetchProductInfo (val), u252 (ref), u106 (val), u44 (val)
        -- types: a1: number
        local v1 = u258

        if v1 and coroutine.status(v1) ~= "dead" then
            task.cancel(v1)
        end

        u258 = task.defer(function()
            -- Line: 350
            -- upvalues: fetchProductInfo (upval), a1 (val), u252 (upval), u106 (upval), u44 (upval)
            local success, err = pcall(fetchProductInfo, a1)

            if not success then
                print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                return
            end

            if not u252 and a1 == u106(false) then
                local Creator = err.Creator
                local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                local v1 = tostring(a1)
                local v2 = {name = err.Name or ""}
                v2.creatorName = Creator and Creator.Name or ""
                v2.creatorHasVerifiedBadge = if not Creator then
                    false
                else
                    Creator.HasVerifiedBadge == true

                updateMarketplaceAssetInfo(v1, v2)
            end
        end)
    end

    local function resolveChinaPolicy()
        -- Line: 369
        -- upvalues: fetchIsSubjectToChinaPolicies (val), u252 (ref), u211 (val)
        task.defer(function()
            -- Line: 372
            -- upvalues: fetchIsSubjectToChinaPolicies (upval), u252 (upval), u211 (upval)
            local success, err = pcall(fetchIsSubjectToChinaPolicies)

            if not u252 and success and type(err) == "boolean" then
                u211(err)
            end
        end)
    end

    local function beginRequests(a1)
        -- Line: 380
        -- upvalues: u258 (ref), fetchProductInfo (val), u252 (ref), u106 (val), u44 (val), getJoiningUniverseId (val)
        -- upvalues: u139 (val), u259 (ref), fetchUniverseId (val), u136 (val), u254 (ref)
        -- types: a1: number
        if a1 <= 0 then
            return
        end

        local v1 = u258

        if v1 and coroutine.status(v1) ~= "dead" then
            task.cancel(v1)
        end

        u258 = task.defer(function()
            -- Line: 350
            -- upvalues: fetchProductInfo (upval), a1 (val), u252 (upval), u106 (upval), u44 (upval)
            local success, err = pcall(fetchProductInfo, a1)

            if not success then
                print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                return
            end

            if not u252 and a1 == u106(false) then
                local Creator = err.Creator
                local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                local v1 = tostring(a1)
                local v2 = {name = err.Name or ""}
                v2.creatorName = Creator and Creator.Name or ""
                v2.creatorHasVerifiedBadge = if not Creator then
                    false
                else
                    Creator.HasVerifiedBadge == true

                updateMarketplaceAssetInfo(v1, v2)
            end
        end)

        if not getJoiningUniverseId then
            if (u139(false)) > 0 then
                return
            end

            v1 = u259

            if v1 and coroutine.status(v1) ~= "dead" then
                task.cancel(v1)
            end

            u259 = task.defer(function()
                -- Line: 340
                -- upvalues: fetchUniverseId (upval), a1 (val), u252 (upval), u106 (upval), u139 (upval), u136 (upval)
                -- upvalues: u254 (upval)
                local success, err = pcall(fetchUniverseId, a1)

                if not u252
                    and a1 == u106(false)
                    and success
                    and type(err) == "number"
                    and not u252
                    and not (err <= 0) then
                    if 0 < (u139(false)) then
                        return
                    end

                    u136(err)

                    local v1 = u254

                    if v1 then
                        v1:Disconnect()
                    end

                    u254 = nil
                end
            end)
        end
    end

    local function resolvePlaceId(a1)
        -- Line: 388
        -- upvalues: u252 (ref), u106 (val), u107 (val), u253 (ref), u258 (ref), fetchProductInfo (val), u44 (val)
        -- upvalues: getJoiningUniverseId (val), u139 (val), u259 (ref), fetchUniverseId (val), u136 (val), u254 (ref)
        -- types: a1: number
        if not u252 and not (a1 <= 0) and u106(false) ~= a1 then
            u107(a1)

            local v1 = u253

            if v1 then
                v1:Disconnect()
            end

            u253 = nil

            if a1 <= 0 then
                return
            end

            local v2 = u258

            if v2 and coroutine.status(v2) ~= "dead" then
                task.cancel(v2)
            end

            u258 = task.defer(function()
                -- Line: 350
                -- upvalues: fetchProductInfo (upval), a1 (val), u252 (upval), u106 (upval), u44 (upval)
                local success, err = pcall(fetchProductInfo, a1)

                if not success then
                    print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                    return
                end

                if not u252 and a1 == u106(false) then
                    local Creator = err.Creator
                    local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                    local v1 = tostring(a1)
                    local v2 = {name = err.Name or ""}
                    v2.creatorName = Creator and Creator.Name or ""
                    v2.creatorHasVerifiedBadge = if not Creator then
                        false
                    else
                        Creator.HasVerifiedBadge == true

                    updateMarketplaceAssetInfo(v1, v2)
                end
            end)

            if not getJoiningUniverseId then
                if (u139(false)) > 0 then
                    return
                end

                v2 = u259

                if v2 and coroutine.status(v2) ~= "dead" then
                    task.cancel(v2)
                end

                u259 = task.defer(function()
                    -- Line: 340
                    -- upvalues: fetchUniverseId (upval), a1 (val), u252 (upval), u106 (upval), u139 (upval)
                    -- upvalues: u136 (upval), u254 (upval)
                    local success, err = pcall(fetchUniverseId, a1)

                    if not u252
                        and a1 == u106(false)
                        and success
                        and type(err) == "number"
                        and not u252
                        and not (err <= 0) then
                        if 0 < (u139(false)) then
                            return
                        end

                        u136(err)

                        local v1 = u254

                        if v1 then
                            v1:Disconnect()
                        end

                        u254 = nil
                    end
                end)
            end
        end
    end

    return {
        getAssetInfo = v7,
        getFollowUserId = u205,
        getIsAutoTranslated = v8,
        getIsSubjectToChinaPolicies = v6,
        getJoinState = v4,
        getQueuePosition = u171,
        getQueueTreatment = v3,
        getServerStatusText = v5,
        getUniverseId = u139,
        launchExperience = function() -- Line: 476; upvalues: u106 (val), experienceService (val)
            local v1 = u106(false)

            if v1 > 0 and experienceService.LaunchExperience then
                experienceService:LaunchExperience({placeId = v1})
            end
        end,
        logQueuedStateButtonClick = function(a1, a2)
            -- Line: 490
            -- upvalues: AUTO_JOIN_TREATMENT (val), LoadingScreenTelemetry (upval), u75 (upval), u205 (val), u106 (val)
            -- upvalues: EngineFeature (upval), u171 (val), u139 (val)
            -- types: a1: string, a2: number?
            if not AUTO_JOIN_TREATMENT then
                return
            end

            LoadingScreenTelemetry.logQueuedStateButtonClick({
                buttonName = a1,
                joinTargetUserId = if not u75 then nil else u205(false),
                placeId = u106(false),
                positionInQueue = if not EngineFeature then nil else u171(false),
                timeElapsedMs = a2,
                universeId = u139(false),
            })
        end,
        showConnectionHealth = function() -- Line: 483; upvalues: guiService (val), u261 (ref)
            if guiService.ShowStatsBasedOnInputString then
                u261 = true
                guiService:ShowStatsBasedOnInputString("ConnectionHealth")
            end
        end,
        start = function()
            -- Line: 398
            -- upvalues: u251 (ref), u252 (ref), a3 (val), fetchIsSubjectToChinaPolicies (val), u211 (val), u106 (val)
            -- upvalues: u258 (ref), fetchProductInfo (val), u44 (val), getJoiningUniverseId (val), u139 (val)
            -- upvalues: u259 (ref), fetchUniverseId (val), u136 (val), u254 (ref), u253 (ref), dataModel (val)
            -- upvalues: u107 (val), watchUniverseId (val), u206 (val), u75 (upval), experienceService (val)
            -- upvalues: guiService (val), u257 (ref), u201 (val), QueueExperimentation (upval), u167 (val)
            -- upvalues: Constants (upval), u172 (val), u260 (ref), u255 (ref), updateJoinState (val)
            -- upvalues: EngineFeature (upval), u256 (ref), updateQueuePosition (val)
            if not u251 and not u252 then
                local v1, v2
                u251 = true

                if a3 ~= nil then
                    task.defer(function()
                        -- Line: 372
                        -- upvalues: fetchIsSubjectToChinaPolicies (upval), u252 (upval), u211 (upval)
                        local success, err = pcall(fetchIsSubjectToChinaPolicies)

                        if not u252 and success and type(err) == "boolean" then
                            u211(err)
                        end
                    end)

                    local u9 = u106(false)

                    if u9 <= 0 then
                        return
                    end

                    v1 = u258

                    if v1 and coroutine.status(v1) ~= "dead" then
                        task.cancel(v1)
                    end

                    u258 = task.defer(function()
                        -- Line: 350
                        -- upvalues: fetchProductInfo (upval), u9 (val), u252 (upval), u106 (upval), u44 (upval)
                        local success, err = pcall(fetchProductInfo, u9)

                        if not success then
                            print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                            return
                        end

                        if not u252 and u9 == u106(false) then
                            local Creator = err.Creator
                            local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                            local v1 = tostring(u9)
                            local v2 = {name = err.Name or ""}
                            v2.creatorName = Creator and Creator.Name or ""
                            v2.creatorHasVerifiedBadge = if not Creator then
                                false
                            else
                                Creator.HasVerifiedBadge == true

                            updateMarketplaceAssetInfo(v1, v2)
                        end
                    end)

                    if not getJoiningUniverseId then
                        if (u139(false)) > 0 then
                            return
                        end

                        v1 = u259

                        if v1 and coroutine.status(v1) ~= "dead" then
                            task.cancel(v1)
                        end

                        u259 = task.defer(function()
                            -- Line: 340
                            -- upvalues: fetchUniverseId (upval), u9 (val), u252 (upval), u106 (upval), u139 (upval)
                            -- upvalues: u136 (upval), u254 (upval)
                            local success, err = pcall(fetchUniverseId, u9)

                            if not u252
                                and u9 == u106(false)
                                and success
                                and type(err) == "number"
                                and not u252
                                and not (err <= 0) then
                                if 0 < (u139(false)) then
                                    return
                                end

                                u136(err)

                                local v1 = u254

                                if v1 then
                                    v1:Disconnect()
                                end

                                u254 = nil
                            end
                        end)
                    end

                    return
                end

                if (u106(false)) <= 0 then
                    u253 = (dataModel:GetPropertyChangedSignal("PlaceId")):Connect(function()
                        -- Line: 409
                        -- upvalues: dataModel (upval), u252 (upval), u106 (upval), u107 (upval), u253 (upval)
                        -- upvalues: u258 (upval), fetchProductInfo (upval), u44 (upval), getJoiningUniverseId (upval)
                        -- upvalues: u139 (upval), u259 (upval), fetchUniverseId (upval), u136 (upval), u254 (upval)
                        local PlaceId = dataModel.PlaceId

                        if not u252 and not (PlaceId <= 0) then
                            if u106(false) == PlaceId then
                                return
                            end

                            u107(PlaceId)

                            local v1 = u253

                            if v1 then
                                v1:Disconnect()
                            end

                            u253 = nil

                            if PlaceId <= 0 then
                                return
                            end

                            local v2 = u258

                            if v2 and coroutine.status(v2) ~= "dead" then
                                task.cancel(v2)
                            end

                            u258 = task.defer(function()
                                -- Line: 350
                                -- upvalues: fetchProductInfo (upval), PlaceId (val), u252 (upval), u106 (upval)
                                -- upvalues: u44 (upval)
                                local success, err = pcall(fetchProductInfo, PlaceId)

                                if not success then
                                    print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                                    return
                                end

                                if not u252 and PlaceId == u106(false) then
                                    local Creator = err.Creator
                                    local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                                    local v1 = tostring(PlaceId)
                                    local v2 = {name = err.Name or ""}
                                    v2.creatorName = Creator and Creator.Name or ""
                                    v2.creatorHasVerifiedBadge = if not Creator then
                                        false
                                    else
                                        Creator.HasVerifiedBadge == true

                                    updateMarketplaceAssetInfo(v1, v2)
                                end
                            end)

                            if not getJoiningUniverseId then
                                if (u139(false)) > 0 then
                                    return
                                end

                                v2 = u259

                                if v2 and coroutine.status(v2) ~= "dead" then
                                    task.cancel(v2)
                                end

                                u259 = task.defer(function()
                                    -- Line: 340
                                    -- upvalues: fetchUniverseId (upval), PlaceId (val), u252 (upval), u106 (upval)
                                    -- upvalues: u139 (upval), u136 (upval), u254 (upval)
                                    local success, err = pcall(fetchUniverseId, PlaceId)

                                    if not u252
                                        and PlaceId == u106(false)
                                        and success
                                        and type(err) == "number"
                                        and not u252
                                        and not (err <= 0) then
                                        if 0 < (u139(false)) then
                                            return
                                        end

                                        u136(err)

                                        local v1 = u254

                                        if v1 then
                                            v1:Disconnect()
                                        end

                                        u254 = nil
                                    end
                                end)
                            end
                        end
                    end)
                end

                watchUniverseId()

                task.defer(function()
                    -- Line: 372
                    -- upvalues: fetchIsSubjectToChinaPolicies (upval), u252 (upval), u211 (upval)
                    local success, err = pcall(fetchIsSubjectToChinaPolicies)

                    if not u252 and success and type(err) == "boolean" then
                        u211(err)
                    end
                end)

                if not u75 then
                    v1 = 0
                elseif experienceService.GetFollowUserId then
                    local success, err = pcall(experienceService.GetFollowUserId, experienceService)
                    v1 = if not success then 0 else if type(err) ~= "number" then 0 else err
                else
                    v1 = 0
                end

                u206(v1)

                if guiService.UiMessageChanged then
                    u257 = guiService.UiMessageChanged:Connect(function(a1, a2) -- Line: 417; upvalues: u201 (upval)
                        if a1 == Enum.UiMessageType.UiMessageInfo and type(a2) == "string" then
                            u201(a2)
                        end
                    end)
                end

                local v3 = u201

                if guiService.GetUiMessage then
                    local success_2, err_2 = pcall(guiService.GetUiMessage, guiService)
                    v1 = if not success_2 then "" else if type(err_2) ~= "string" then "" else err_2
                else
                    v1 = ""
                end

                v3(v1)

                if QueueExperimentation.isInExperiment() then
                    if experienceService.GetPlaceJoinState then
                        local success_3, err_3 = pcall(experienceService.GetPlaceJoinState, experienceService)

                        if success_3 and type(err_3) == "string" then
                            u167(err_3)

                            if err_3 ~= Constants.QUEUED_STATE then
                                u172(nil)
                            end

                            if not u260 and err_3 == Constants.QUEUED_STATE then
                                v2 = u106(false)

                                if not (v2 <= 0) then
                                    if experienceService.GetFollowUserId then
                                        local success_4, err_4 = pcall(experienceService.GetFollowUserId, experienceService)
                                        v2 = if not success_4 then
                                            0
                                        else
                                            if type(err_4) ~= "number" then 0 else err_4
                                    else
                                        v2 = 0
                                    end

                                    if not (v2 <= 0) and QueueExperimentation.isInExperiment() then
                                        u260 = true
                                        QueueExperimentation.logExposure()
                                    end
                                end
                            end
                        end
                    end

                    if experienceService.PlaceJoinStateChanged then
                        u255 = experienceService.PlaceJoinStateChanged:Connect(updateJoinState)
                    end

                    if EngineFeature and experienceService.QueuePositionChanged then
                        u256 = experienceService.QueuePositionChanged:Connect(updateQueuePosition)
                    end

                    if EngineFeature then
                        if not EngineFeature then
                            v1 = nil
                        elseif experienceService.GetQueuePosition then
                            local success_5, err_5 = pcall(experienceService.GetQueuePosition, experienceService)
                            v1 = if not success_5 then
                                nil
                            else
                                if type(err_5) ~= "number" then nil else err_5
                        else
                            v1 = nil
                        end

                        u172(v1)
                    end
                end

                if not ((u106(false)) <= 0) then
                    local u246 = u106(false)

                    if u246 <= 0 then
                        return
                    end

                    v1 = u258

                    if v1 and coroutine.status(v1) ~= "dead" then
                        task.cancel(v1)
                    end

                    u258 = task.defer(function()
                        -- Line: 350
                        -- upvalues: fetchProductInfo (upval), u246 (val), u252 (upval), u106 (upval), u44 (upval)
                        local success, err = pcall(fetchProductInfo, u246)

                        if not success then
                            print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                            return
                        end

                        if not u252 and u246 == u106(false) then
                            local Creator = err.Creator
                            local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                            local v1 = tostring(u246)
                            local v2 = {name = err.Name or ""}
                            v2.creatorName = Creator and Creator.Name or ""
                            v2.creatorHasVerifiedBadge = if not Creator then
                                false
                            else
                                Creator.HasVerifiedBadge == true

                            updateMarketplaceAssetInfo(v1, v2)
                        end
                    end)

                    if not getJoiningUniverseId then
                        if (u139(false)) > 0 then
                            return
                        end

                        v1 = u259

                        if v1 and coroutine.status(v1) ~= "dead" then
                            task.cancel(v1)
                        end

                        u259 = task.defer(function()
                            -- Line: 340
                            -- upvalues: fetchUniverseId (upval), u246 (val), u252 (upval), u106 (upval), u139 (upval)
                            -- upvalues: u136 (upval), u254 (upval)
                            local success, err = pcall(fetchUniverseId, u246)

                            if not u252
                                and u246 == u106(false)
                                and success
                                and type(err) == "number"
                                and not u252
                                and not (err <= 0) then
                                if 0 < (u139(false)) then
                                    return
                                end

                                u136(err)

                                local v1 = u254

                                if v1 then
                                    v1:Disconnect()
                                end

                                u254 = nil
                            end
                        end)
                    end

                    return
                end

                local PlaceId = dataModel.PlaceId

                if not u252 and not (PlaceId <= 0) then
                    if u106(false) == PlaceId then
                        return
                    end

                    u107(PlaceId)

                    v2 = u253

                    if v2 then
                        v2:Disconnect()
                    end

                    u253 = nil

                    if PlaceId <= 0 then
                        return
                    end

                    v1 = u258

                    if v1 and coroutine.status(v1) ~= "dead" then
                        task.cancel(v1)
                    end

                    u258 = task.defer(function()
                        -- Line: 350
                        -- upvalues: fetchProductInfo (upval), PlaceId (val), u252 (upval), u106 (upval), u44 (upval)
                        local success, err = pcall(fetchProductInfo, PlaceId)

                        if not success then
                            print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(err))))
                            return
                        end

                        if not u252 and PlaceId == u106(false) then
                            local Creator = err.Creator
                            local updateMarketplaceAssetInfo = u44.updateMarketplaceAssetInfo
                            local v1 = tostring(PlaceId)
                            local v2 = {name = err.Name or ""}
                            v2.creatorName = Creator and Creator.Name or ""
                            v2.creatorHasVerifiedBadge = if not Creator then
                                false
                            else
                                Creator.HasVerifiedBadge == true

                            updateMarketplaceAssetInfo(v1, v2)
                        end
                    end)

                    if not getJoiningUniverseId then
                        if (u139(false)) > 0 then
                            return
                        end

                        v1 = u259

                        if v1 and coroutine.status(v1) ~= "dead" then
                            task.cancel(v1)
                        end

                        u259 = task.defer(function()
                            -- Line: 340
                            -- upvalues: fetchUniverseId (upval), PlaceId (val), u252 (upval), u106 (upval)
                            -- upvalues: u139 (upval), u136 (upval), u254 (upval)
                            local success, err = pcall(fetchUniverseId, PlaceId)

                            if not u252
                                and PlaceId == u106(false)
                                and success
                                and type(err) == "number"
                                and not u252
                                and not (err <= 0) then
                                if 0 < (u139(false)) then
                                    return
                                end

                                u136(err)

                                local v1 = u254

                                if v1 then
                                    v1:Disconnect()
                                end

                                u254 = nil
                            end
                        end)
                    end
                end
            end
        end,
        destroy = function()
            -- Line: 449
            -- upvalues: u252 (ref), u253 (ref), u254 (ref), u255 (ref), u256 (ref), u257 (ref), u258 (ref), u259 (ref)
            -- upvalues: u52 (val), u46 (val), u261 (ref), guiService (val), UserInputService (upval)
            if u252 then
                return
            end

            u252 = true
            local v1 = u253

            if v1 then
                v1:Disconnect()
            end

            u253 = nil
            v1 = u254

            if v1 then
                v1:Disconnect()
            end

            u254 = nil
            v1 = u255

            if v1 then
                v1:Disconnect()
            end

            u255 = nil
            v1 = u256

            if v1 then
                v1:Disconnect()
            end

            u256 = nil
            v1 = u257

            if v1 then
                v1:Disconnect()
            end

            u257 = nil
            local v2 = u258

            if v2 and coroutine.status(v2) ~= "dead" then
                task.cancel(v2)
            end

            v2 = u259

            if v2 and coroutine.status(v2) ~= "dead" then
                task.cancel(v2)
            end

            u52.clear()
            u46.clear()
            u52.dispose()

            if u261 and guiService.CloseStatsBasedOnInputString then
                local u53 = nil
                u53 = (UserInputService.InputBegan:Connect(function()
                    -- Line: 466
                    -- upvalues: u53 (ref), guiService (upval)
                    if u53 then
                        u53:Disconnect()

                        u53 = nil
                    end

                    guiService:CloseStatsBasedOnInputString("ConnectionHealth")
                end))
            end
        end,
    }
end