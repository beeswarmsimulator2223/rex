-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.createLoadingScreenStore
-- Decompile time: 5.66 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ExperienceService = game:GetService("ExperienceService")
local GuiService = game:GetService("GuiService")
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver
local fetchPlayerLocalizationChoice = require(script.Parent.fetchPlayerLocalizationChoice)
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)
local QueueExperimentation = require(Parent.SocialExperiments).QueueExperimentation
local EngineFeature = game:GetEngineFeature("PlaceJoinStateEnabled")

if EngineFeature then
    EngineFeature = QueueExperimentation.getIsJoinNewServerButtonEnabled()

    if not EngineFeature then
        EngineFeature = QueueExperimentation.getIsAutoJoinNewServerEnabled()
    end
end

return function()
    -- Line: 27
    -- upvalues: createDataCache (val), createDataResolver (val), LoadingScreenTelemetry (val)
    -- upvalues: fetchPlayerLocalizationChoice (val), EngineFeature (val), Signals (val), ExperienceService (val)
    -- upvalues: GuiService (val)
    local u1 = createDataCache()
    local u6 = createDataResolver({
        supportsMultiGet = false,
        cache = u1,
        logError = function(a1) -- Line: 32; upvalues: LoadingScreenTelemetry (upval)
            if type(a1) == "table" then
                LoadingScreenTelemetry.countPlayerLocalizationChoiceFailed({responseCode = a1.responseCode, errorType = a1.errorType})
                return
            end

            LoadingScreenTelemetry.countPlayerLocalizationChoiceFailed({errorType = "PlayerLocalizationChoiceFetchError"})
        end,
        fetchFn = function(a1, a2) -- Line: 49; upvalues: fetchPlayerLocalizationChoice (upval); types: a1: string
            return ((fetchPlayerLocalizationChoice(a1)):andThen(function(a1_2) -- Line: 51; upvalues: a1 (val)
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
            end)):catch(function(a1) -- Line: 74
                error(a1)
            end)
        end,
    })
    local u49 = nil
    local u31 = nil
    local v1 = nil
    local v2 = nil

    if EngineFeature then
        local v3, v4 = Signals.createSignal(ExperienceService:GetPlaceJoinState() or "")
        v1 = v3
        local u24 = v4
        u31 = ExperienceService.PlaceJoinStateChanged:Connect(function(a1) -- Line: 83; upvalues: u24 (ref)
            u24(a1)
        end)
        v3, v4 = Signals.createSignal(GuiService:GetUiMessage() or "")
        v2 = v3
        local u42 = v4
        u49 = GuiService.UiMessageChanged:Connect(function(a1, a2) -- Line: 89; upvalues: u42 (ref)
            if a1 == Enum.UiMessageType.UiMessageInfo then
                u42(a2)
            end
        end)
    end

    return {
        getJoinState = v1,
        getServerStatusText = v2,
        getAndFetchPlayerLocalizationChoice = u6.getAndFetchItem,
        getCachedPlayerLocalizationChoice = u6.getCachedItem,
        clear = function() -- Line: 96; upvalues: u1 (val), u6 (val)
            u1.clear()
            u6.clear()
        end,
        dispose = function() -- Line: 101; upvalues: u6 (val), EngineFeature (upval), u31 (ref), u49 (ref)
            u6.dispose()

            if EngineFeature then
                u31:Disconnect()
                u49:Disconnect()
            end
        end,
    }
end