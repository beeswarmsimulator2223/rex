-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.HttpRequest
-- Decompile time: 5.79 ms

local Parent = (script:FindFirstAncestor("HttpRequest")).Parent
local Cryo = require(Parent.Cryo)
local HttpService = game:GetService("HttpService")
local StatusCode = require(script.Parent.StatusCode)
local HttpSession = require(script.Parent.HttpSession)
local HttpResponse = require(script.Parent.HttpResponse)
local u29 = {
    [StatusCode.REQUEST_TIMEOUT] = true,
    [StatusCode.SERVICE_UNAVAILABLE] = true,
    [StatusCode.GATEWAY_TIMEOUT] = true,
}
local u36 = {}
u36.__index = u36

function u36.new(a1, a2, a3, a4) -- Line: 34; upvalues: Cryo (val), HttpSession (val), u36 (val)
    local v1 = a1 or {}
    local v2 = {
        retryCount = 0,
        canceled = false,
        requestFunction = v1.requestFunction,
        postRequestFunction = v1.postRequestFunction,
        url = a2,
        requestMethod = a3,
        options = Cryo.Dictionary.join(
            v1.defaultOptions or {},
            a4 or {}
        ),
    }
    local waitImpl = v1.waitImpl or delay
    v2.waitImpl = waitImpl
    v2.maxRetryCount = v1.maxRetryCount or 4
    v2.maxWaitTime = v1.maxWaitTime or 16
    v2.session = HttpSession.currentSession()

    setmetatable(v2, u36)

    return v2
end

function u36.start(a1, a2, a3) -- Line: 59
    a1.resolve = a2
    a1.reject = a3

    a1:makeRequest()
end

function u36:processResponse(a2) -- Line: 65; upvalues: HttpService (val), HttpResponse (val)
    local success, err = pcall(HttpService.JSONDecode, HttpService, a2.Body)

    if not success then
        self.reject(HttpResponse.error(Enum.HttpError.OK))
        return
    end

    if self.postRequestFunction then
        pcall(
            self.postRequestFunction,
            a2,
            {
                url = self.url,
                requestMethod = self.requestMethod,
                options = self.options,
                retryCount = self.retryCount,
            }
        )
    end

    self.resolve(HttpResponse.success(a2.StatusCode, err))
end

function u36:retry(a2, a3) -- Line: 84
    self.retryCount = self.retryCount + 1

    if self.maxRetryCount < self.retryCount then
        self.reject(a2)
        return
    end

    self:wait(a3 or math.pow(2, self.retryCount))
end

function u36:wait(a2) -- Line: 94
    self.waitImpl(
        a2,
        function() -- Line: 95; upvalues: self (val)
            self:makeRequest()
        end
    )
end

function u36:makeRequest() -- Line: 100; upvalues: HttpSession (val), u29 (val), StatusCode (val), HttpResponse (val)
    if self.canceled then
        return
    end

    self.httpRequest = self.requestFunction(self.url, self.requestMethod, self.options)
    self.httpRequest:Start(function(a1, a2)
        -- Line: 105
        -- upvalues: self (val), HttpSession (upval), u29 (upval), StatusCode (upval), HttpResponse (upval)
        if self.session ~= HttpSession.currentSession() then
            warn("Http request aborted", self.url)
            return
        end

        if not a1 then
            if not self.canceled then
                self:retry((HttpResponse.error(a2.HttpError)))
            end

            return
        end

        if 200 <= a2.StatusCode and a2.StatusCode < 400 then
            self:processResponse(a2)
            return
        end

        if u29[a2.StatusCode] then
            self:retry(a2)
            return
        end

        if a2.StatusCode == StatusCode.TOO_MANY_REQUESTS and a2.Headers["Retry-After"] then
            local v1 = tonumber(a2.Headers["Retry-After"])

            if v1 ~= nil and v1 <= self.maxWaitTime then
                self:retry(a2, v1)
                return
            end

            self.reject(a2)

            return
        end

        self.reject(a2)
    end)
end

function u36.cancel(a1) -- Line: 132; upvalues: HttpResponse (val)
    a1.canceled = true
    a1.reject(HttpResponse.error(Enum.HttpError.Aborted))

    if a1.httpRequest then
        a1.httpRequest:Cancel()
    end
end

return u36