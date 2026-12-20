-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.DiscoveryClientAppStorage
-- Decompile time: 4.10 ms

local u57
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local DiscoveryUtils = script:FindFirstAncestor("DiscoveryUtils")
local DiscoveryEventErrorLogger = require(DiscoveryUtils.Telemetry.DiscoveryEventErrorLogger)
local Parent = DiscoveryUtils.Parent
local LocalStorageKey = (require(Parent.LocalStorage)).Enums.LocalStorageKey
local u35 = game:DefineFastInt("LuaAppDiscoveryClientAppStorageCacheTtlDays", 30)
local u41 = game:DefineFastFlag("LuaAppDiscoveryClientAppStorageEmptyCacheTelemetry", false)
local v1 = game:DefineFastInt("DiscoveryClientAppStorageGetItemErrorThrottleHundredthsPercent", 10000)
local v2 = {HomeOmniFeedCache = LocalStorageKey.DiscoveryClientFallbackCache}

if not u41 then
    u57 = nil
else
    u57 = {
        eventName = "discoveryClientAppStorageEmptyCache",
        description = "Cached data not found after omni recommendations fetch fails",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
    }
    u57.lastUpdated = {25, 11, 19}

    if not u57 then
        u57 = nil
    end
end

function getJsonStorageData(a1, a2)
    -- Line: 54
    -- upvalues: AppStorageService (val), u41 (val), TelemetryService (val), u57 (val), HttpService (val)
    -- upvalues: DiscoveryEventErrorLogger (val), u35 (val)
    -- types: a2: number
    if not game:GetEngineFeature("UniversalAppDiscoveryClientFallbackCacheStorageKey") then
        return nil
    end

    local Item = AppStorageService:GetItem(a1)

    if Item ~= nil and Item ~= "" then
        local success, err = pcall(function() -- Line: 74; upvalues: HttpService (upval), Item (val)
            return HttpService:JSONDecode(Item)
        end)

        if not success then
            DiscoveryEventErrorLogger.reportError("DiscoveryClientAppStorageDataError", err)
            error((("Failed to decode cache data for key: %*"):format(a1)))
        end

        if not err.version then
            DiscoveryEventErrorLogger.reportError("DiscoveryClientAppStorageDataError", (("Cached data version not found for key: %*"):format(a1)))
            error((("Cached data version not found for key: %*"):format(a1)))
        end

        if not err.lastUpdatedTime then
            DiscoveryEventErrorLogger.reportError("DiscoveryClientAppStorageDataError", (("Cached data time not found for key: %*"):format(a1)))
            error((("Cached data time not found for key: %*"):format(a1)))
        end

        if err.version ~= a2 then
            return nil
        end

        if err.lastUpdatedTime and err.lastUpdatedTime < os.time() - 86400 * u35 then
            return nil
        end

        return err.data
    end

    if u41 then
        TelemetryService:LogEvent(
            u57,
            {
                standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
                customFields = {cacheKey = a1},
            }
        )
    end

    return nil
end

function setJsonStorageData(a1, a2, a3)
    -- Line: 120
    -- upvalues: HttpService (val), AppStorageService (val)
    -- types: a3: number
    if not game:GetEngineFeature("UniversalAppDiscoveryClientFallbackCacheStorageKey") then
        return
    end

    AppStorageService:SetItem(
        a1,
        (HttpService:JSONEncode({data = a2, lastUpdatedTime = os.time(), version = a3}))
    )
end

return {CacheKey = v2, getJsonStorageData = getJsonStorageData, setJsonStorageData = setJsonStorageData}