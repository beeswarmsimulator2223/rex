-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperimentCacheManager.ExperimentCacheManager.ExperimentCacheManager
-- Decompile time: 7.65 ms

local AppStorageService = game:GetService("AppStorageService")
local IXPService = game:GetService("IXPService")
local HttpService = game:GetService("HttpService")
local EventIngestService = game:GetService("EventIngestService")
local Parent = script:FindFirstAncestor("ExperimentCacheManager").Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local memoize = require(Parent.AppCommonLib).memoize
local AppStorageJsonCacheUtils = (require(Parent.AppCommonLib)).Utils.AppStorageJsonCacheUtils
local mutedError = require(Parent.Loggers).mutedError
local LocalStorageKey = require(Parent.LocalStorage).Enums.LocalStorageKey
local GetExperimentCacheLayers = require(script.Parent.GetExperimentCacheLayers)
local u59 = game:DefineFastFlag("EnableAppStorageJsonDecodeCache", false)
local u60 = {}
u60.__index = u60

function u60.new(a1, a2, a3)
    -- Line: 73
    -- upvalues: IXPService (val), EventIngest (val), EventIngestService (val), GetExperimentCacheLayers (val)
    -- upvalues: u60 (val)
    -- types: a3: table?
    local v1 = {
        _ixpService = a1 or IXPService,
        _eventIngest = a2 or EventIngest.new(EventIngestService),
        _cache = {},
        _layersToCache = a3 or GetExperimentCacheLayers(),
        _exposureLoggingTable = {},
    }
    setmetatable(v1, u60)

    return v1
end

function u60._getCachedVariables(a1)
    -- Line: 88
    -- upvalues: u59 (val), AppStorageJsonCacheUtils (val), LocalStorageKey (val), AppStorageService (val)
    -- upvalues: HttpService (val)
    if u59 then
        local v1 = AppStorageJsonCacheUtils.default:getCachedJsonForKey(LocalStorageKey.ExperimentCache, true)

        if v1 == nil then
            return {}
        end

        return v1
    end

    local success, err = pcall(function() -- Line: 98; upvalues: AppStorageService (upval), LocalStorageKey (upval)
        return AppStorageService:GetItem(LocalStorageKey.ExperimentCache)
    end)

    if success then
        local success_2, err_2 = pcall(function() -- Line: 103; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if success_2 then
            return err_2
        end
    end

    return {}
end

function u60._flushToCache(a1, a2)
    -- Line: 115
    -- upvalues: HttpService (val), AppStorageService (val), LocalStorageKey (val)
    -- types: a1: table, a2: table
    assert(type(a2) == "table", "expected table type for cache to persist")

    local success, err = pcall(function() -- Line: 119; upvalues: HttpService (upval), a2 (val)
        return HttpService:JSONEncode(a2)
    end)

    if success then
        local success_2, err_2 = pcall(function()
            -- Line: 124
            -- upvalues: AppStorageService (upval), LocalStorageKey (upval), err (val)
            AppStorageService:SetItem(LocalStorageKey.ExperimentCache, err)
            AppStorageService:Flush()
        end)

        if not success_2 then
            warn(err_2)
        end
    end
end

function u60:_onIXPInitialized() -- Line: 135
    local UserLayerLoadingStatus = self._ixpService:GetUserLayerLoadingStatus()

    if UserLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending and self._loadingStatusChanged then
        self._loadingStatusChanged:disconnect()

        self._loadingStatusChanged = nil
    end

    if UserLayerLoadingStatus == Enum.IXPLoadingStatus.Initialized then
        local v1 = {}

        for i, v in ipairs(self._layersToCache) do
            local u34 = nil
            pcall(function() -- Line: 151; upvalues: u34 (ref), self (val), v (val)
                u34 = self._ixpService:GetUserLayerVariables(v)
            end)

            v1[v] = u34
        end

        self:_flushToCache(v1)
    end
end

function u60:_logCustomExposure(a2) -- Line: 163; types: self: table, a2: string
    assert(type(a2) == "string", "expected layerName to be a string")

    self._eventIngest:setRBXEventStream(
        "experimentCacheManager",
        "exposureLog",
        {layerName = a2}
    )
end

function u60._containsLayer(a1, a2) -- Line: 170; upvalues: memoize (val); types: a1: table, a2: string
    return memoize(function(a1_2) -- Line: 171; upvalues: a1 (val)
        for i, v in ipairs(a1._layersToCache) do
            if v == a1_2 then
                return true
            end
        end

        return false
    end)(a2)
end

function u60.initialize(a1) -- Line: 183
    a1._cache = a1:_getCachedVariables()

    if (a1._ixpService:GetUserLayerLoadingStatus()) == Enum.IXPLoadingStatus.Initialized then
        a1:_onIXPInitialized()
        return
    end

    a1._loadingStatusChanged = a1._ixpService.OnUserLayerLoadingStatusChanged:Connect(function(a1_2)
        -- Line: 191
        -- upvalues: a1 (val)
        if a1_2 == Enum.IXPLoadingStatus.Initialized then
            a1:_onIXPInitialized()
        end
    end)
end

function u60.getLayerVariables(a1, a2, a3)
    -- Line: 199
    -- upvalues: mutedError (val)
    -- types: a1: table, a2: string, a3: boolean?
    assert(type(a2) == "string", "expected layerName to be a string")

    if not a1:_containsLayer(a2) and not a1._hasLoggedMissingLayerError then
        a1._hasLoggedMissingLayerError = true
        mutedError("Layer " .. a2 .. " has not been configured to be cached, please add layer to `GetExperimentCacheLayers`")
    end

    return a1._cache[a2] or nil
end

function u60.clearCache(a1) -- Line: 215; upvalues: AppStorageService (val), LocalStorageKey (val)
    a1._cache = {}
    a1._exposureLoggingTable = {}

    pcall(function() -- Line: 219; upvalues: AppStorageService (upval), LocalStorageKey (upval)
        AppStorageService:SetItem(LocalStorageKey.ExperimentCache, "")
        AppStorageService:Flush()
    end)
end

function u60.sendCustomExposureLog(a1, a2) -- Line: 225
    if a1._exposureLoggingTable[a2] == nil then
        a1:_logCustomExposure(a2)

        a1._exposureLoggingTable[a2] = true
    end
end

function u60.logLayerExposure(a1, a2) -- Line: 233
    a1._ixpService:LogUserLayerExposure(a2)
end

u60.default = u60.new()

return u60