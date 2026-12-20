-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.NetworkLayers.requestInternalWrapper
-- Decompile time: 13.05 ms

local HttpService = game:GetService("HttpService")
local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local Promise = require(Parent.Promise)
local NetworkProfiler = require(Http.NetworkProfiler)
local FFlagDisableLegacyReportToDiag = require(Parent.SharedFlags.FFlagDisableLegacyReportToDiag)

require(Http.RequestTypes)

local StatusCodes = require(Http.StatusCodes)
local HttpCanceller = require(Http.NetworkLayers.HttpCanceller)
local GreenlistedEndpointsForLogging = require(Http.Logger.GreenlistedEndpointsForLogging)
local MrRouterHeaders = require(Parent.MrRouterHeaders)
local u43 = game:DefineFastFlag("EnableRetryOnPrefetch401", false)
local None = Enum.HttpCachePolicy.None
local u45 = {
    [StatusCodes.REQUEST_TIMEOUT] = true,
    [StatusCodes.SERVICE_UNAVAILABLE] = true,
    [StatusCodes.GATEWAY_TIMEOUT] = true,
}
local u52 = {}
u52.__index = u52

local function parseResponseBody(a1) -- Line: 38; upvalues: StatusCodes (val), HttpService (val)
    if a1.StatusCode == StatusCodes.NO_CONTENT then
        return true, nil
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, a1.Body)

    return success, err
end

function u52.new(a1, a2, a3, a4)
    -- Line: 47
    -- upvalues: HttpCanceller (val), None (val), MrRouterHeaders (val), u52 (val)
    -- types: a2: string, a3: string
    local v1 = {
        retryCount = 0,
        canceled = false,
        maxRetryCount = a4 and a4.maxRetryCount or 4,
        httpService = a1,
        session = HttpCanceller.currentSession(),
    }
    local v2 = {Url = a2}
    v2.Method = a3 and a3 or "GET"
    v2.Body = a4 and a4.postBody or nil
    v2.Timeout = a4 and a4.timeout or 15000
    v2.CachePolicy = a4 and a4.cachePolicy or None
    v2.Priority = a4 and a4.priority or 0
    v2.Headers = a4 and a4.headers or nil
    v2.RequestType = a4 and a4.requestType or nil
    v1.internalOptions = v2

    if a3 == "POST" or a3 == "PATCH" then
        if v1.internalOptions.Headers == nil
            or v1.internalOptions.Headers["Content-Type"] == nil then
            local internalOptions = v1.internalOptions
            local Headers = v1.internalOptions.Headers or {}
            internalOptions.Headers = Headers
            v1.internalOptions.Headers["Content-Type"] = "application/json"
        end
    end

    v1.internalOptions.Headers = MrRouterHeaders.injectMrRouterHeaders(v1.internalOptions.Headers)
    setmetatable(v1, u52)

    return v1
end

function u52:start(a2, a3) -- Line: 83
    self.resolve = a2
    self.reject = a3

    self:makeRequest()
end

function u52:processResponse(a2)
    -- Line: 89
    -- upvalues: StatusCodes (val), HttpService (val), FFlagDisableLegacyReportToDiag (val), NetworkProfiler (val)
    -- upvalues: GreenlistedEndpointsForLogging (val)
    local v1, v2

    if a2.StatusCode ~= StatusCodes.NO_CONTENT then
        local success, err = pcall(HttpService.JSONDecode, HttpService, a2.Body)
        v1 = success
        v2 = err
    else
        v1 = true
        v2 = nil
    end

    if not v1 then
        self.reject({isJSONValid = false, HttpError = Enum.HttpError.OK})
        return
    end

    if not FFlagDisableLegacyReportToDiag then
        NetworkProfiler:track({
            queued = a2.Stats.DurationInQueue,
            nameLookup = a2.Stats.DurationNameLookup,
            connect = a2.Stats.DurationConnect,
            sslHandshake = a2.Stats.DurationSSLHandshake,
            makeRequest = a2.Stats.DurationMakeRequest,
            receiveResponse = a2.Stats.DurationReceiveResponse,
        })
    end

    self.resolve({
        responseCode = a2.StatusCode,
        requestUrl = self.internalOptions.Url,
        responseTimeMs = a2.Stats.RoundTripTime * 1000,
        isJSONValid = true,
        v2,
        responseBody = v2,
        responseStats = a2.Stats,
        responseSize = if not a2.Body then 0 else if typeof(a2.Body) ~= "string" then 0 else #a2.Body,
    })

    GreenlistedEndpointsForLogging.sendStatusCodeCounter(self.internalOptions.Url, a2.StatusCode)
end

function u52:retry(a2, a3) -- Line: 123
    local v1 = true

    if a2.Stats and a2.Stats.WasRequestRetried then
        v1 = false
    end

    if v1 then
        self.retryCount = self.retryCount + 1

        if self.maxRetryCount < self.retryCount then
            v1 = false
        end
    end

    if not v1 then
        self.reject(a2)
        return
    end

    if self.internalOptions.Headers == nil then
        self.internalOptions.Headers = {}
    end

    self.internalOptions.Headers["X-Retry-Attempt"] = tostring(self.retryCount)
    local v2 = a3 or math.pow(2, self.retryCount)

    delay(
        v2,
        function() -- Line: 149; upvalues: self (val)
            self:makeRequest()
        end
    )
end

function u52:makeRequest()
    -- Line: 154
    -- upvalues: HttpCanceller (val), u45 (val), u43 (val), StatusCodes (val), GreenlistedEndpointsForLogging (val)
    if self.canceled then
        return
    end

    self.httpRequest = self.httpService:RequestInternal(self.internalOptions)
    self.httpRequest:Start(function(a1, a2)
        -- Line: 161
        -- upvalues: self (val), HttpCanceller (upval), u45 (upval), u43 (upval), StatusCodes (upval)
        -- upvalues: GreenlistedEndpointsForLogging (upval)
        if self.session ~= HttpCanceller.currentSession() then
            warn("Http request aborted", self.internalOptions.Url)
            return
        end

        if not a1 then
            if not self.canceled then
                self:retry({HttpError = a2.HttpError})
            end

            return
        end

        if 200 <= a2.StatusCode and a2.StatusCode < 400 then
            self:processResponse(a2)
            return
        end

        if u45[a2.StatusCode] then
            self:retry(a2)
            return
        end

        if u43 and a2.IsPrefetch and a2.StatusCode == StatusCodes.UNAUTHORIZED then
            self:retry(a2)
            return
        end

        if a2.StatusCode == StatusCodes.TOO_MANY_REQUESTS and a2.Headers["Retry-After"] then
            local v1 = tonumber(a2.Headers["Retry-After"])

            if v1 ~= nil and v1 <= 16 then
                self:retry(a2, v1)
                return
            end

            GreenlistedEndpointsForLogging.sendStatusCodeCounter(self.internalOptions.Url, a2.StatusCode)
            self.reject(a2)

            return
        end

        GreenlistedEndpointsForLogging.sendStatusCodeCounter(self.internalOptions.Url, a2.StatusCode)
        self.reject(a2)
    end)
end

function u52:cancel() -- Line: 201
    self.canceled = true
    self.reject({HttpError = Enum.HttpError.Aborted})

    if self.httpRequest then
        self.httpRequest:Cancel()
    end
end

return function(a1) -- Line: 209; upvalues: HttpService (val), u52 (val), Promise (val)
    if not a1 then
        a1 = HttpService
    end

    return function(a1_2, a2, a3)
        -- Line: 214
        -- upvalues: u52 (upval), a1 (ref), Promise (upval)
        -- types: a1_2: string, a2: string
        local u9 = u52.new(a1, a1_2, a2, a3)
        return (Promise.new(function(a1, a2) -- Line: 217; upvalues: u9 (val)
            u9:start(a1, a2)
        end)),
            function() -- Line: 221; upvalues: u9 (val)
                u9:cancel()
            end
    end
end