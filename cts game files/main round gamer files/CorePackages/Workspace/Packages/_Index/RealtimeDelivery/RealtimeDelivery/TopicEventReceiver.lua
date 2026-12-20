-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.TopicEventReceiver
-- Decompile time: 10.64 ms

local v1
local HttpService = game:GetService("HttpService")
local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
local HttpClient = require(RealtimeDelivery.Parent.HttpClient)
local UrlBase = require(RealtimeDelivery.Parent.UrlBuilder).UrlBase

require(script.Parent.RealtimeTypes)

local TopicSource = require(script.Parent.TopicSource)
local u31 = table.freeze({maxRetries = 3, firstDelaySeconds = 1})

local function getRetryDelaySeconds(a1) -- Line: 49; upvalues: u31 (val); types: a1: number
    return u31.firstDelaySeconds * 2 ^ (a1 - 1) * (0.5 + math.random() / 2)
end

local function cancelPendingRetry(a1) -- Line: 55; types: a1: table
    if a1.retryThread then
        task.cancel(a1.retryThread)

        a1.retryThread = nil
    end
end

local u34 = {}
u34.__index = u34
local u35 = {}

function u35.disconnect() -- Line: 75
end

local function getTopicId(a1) -- Line: 78
    if type(a1) ~= "string" then
        return nil
    end

    local v1 = string.match(a1, "^([^%.]+)%.")

    if v1 ~= nil and string.find(v1, "!", 1, true) ~= nil then
        return v1
    end

    return nil
end

local function decodeDetail(a1) -- Line: 91; upvalues: HttpService (val); types: a1: string
    if a1 == "" then
        return {}
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success then
        return err
    end

    return nil
end

local function requestExchange(a1, a2) -- Line: 100; upvalues: HttpClient (val), UrlBase (val); types: a1: string
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "POST",
            analyticsKey = "RealtimeDelivery.TopicTokenExchange",
            url = UrlBase.APIS .. "/topic-token-exchange-service/v1/exchange",
            body = {token = a1},
            network = a2,
            decode = function(a1) -- Line: 107
                return a1
            end,
        })
    )
end

local function callObserver(a1, a2, a3) -- Line: 113; types: a1: string, a2: table, a3: table
    local success, err = pcall(a2.callback, a3)

    if not success then
        warn((("TopicEventReceiver: a callback for %* failed: %*"):format(a1, err)))
    end
end

local function callErrorHandler(a1, a2, a3) -- Line: 120; types: a1: string, a2: table
    local onError = a2.onError

    if onError == nil then
        return
    end

    local success, err = pcall(onError, a3)

    if not success then
        warn((("TopicEventReceiver: an error handler for %* failed: %*"):format(a1, err)))
    end
end

function u34.new(a1, a2) -- Line: 131; upvalues: TopicSource (val), u34 (val); types: a2: table?
    return (setmetatable(
        {
            _source = TopicSource.new(a1),
            _topics = {},
            _network = if not a2 then nil else a2.network,
        },
        u34
    ))
end

function u34.observeTopic(a1, a2, a3, a4) -- Line: 141; upvalues: u35 (val); types: a2: string, a3: function
    local u28
    assert(type(a3) == "function", "Expected a topic callback")

    if type(a2) == "string" then
        local v1 = string.match(a2, "^([^%.]+)%.")
        u28 = if v1 == nil then nil else if string.find(v1, "!", 1, true) ~= nil then v1 else nil
    else
        u28 = nil
    end

    if u28 == nil then
        warn("TopicEventReceiver: ignoring a malformed topic token")
        return u35
    end

    if next(a1._topics) == nil then
        a1:_startListening()
    end

    local u53, v2 = a1:_trackToken(u28, a2)
    local u55 = {callback = a3}
    u55.onError = if not a4 then nil else a4.onError

    table.insert(u53.observers, u55)

    if u53.retryThread then
        task.cancel(u53.retryThread)

        u53.retryThread = nil
    end

    a1._source:subscribe(u53.token, v2)

    return {
        disconnect = function() -- Line: 165; upvalues: a1 (val), u28 (val), u53 (val), u55 (val)
            a1:_removeObserver(u28, u53, u55)
        end,
    }
end

function u34:_startListening() -- Line: 171
    self._source:startListening({
        onNotification = function(a1, a2) -- Line: 173; upvalues: self (val)
            self:_dispatch(a1, a2)
        end,
        onConnected = function() -- Line: 176; upvalues: self (val)
            self:_resubscribeAll()
        end,
        onTokenExpiry = function(a1, a2, a3, a4) -- Line: 179; upvalues: self (val)
            self:_onTokenExpiry(a1, a2, a3, a4)
        end,
        onSubscriptionError = function(a1, a2, a3) -- Line: 182; upvalues: self (val)
            self:_onSubscriptionError(a1, a2, a3)
        end,
    })
end

function u34:_trackToken(a2, a3) -- Line: 189; types: a2: string, a3: string
    local v1 = self._topics[a2]

    if v1 == nil then
        v1 = {token = a3, observers = {}}
        self._topics[a2] = v1

        return v1, nil
    end

    if v1.token == a3 then
        return v1, nil
    end

    local token = v1.token
    v1.token = a3
    v1.previousToken = token

    return v1, token
end

function u34:_removeObserver(a2, a3, a4) -- Line: 205; types: a2: string, a3: table, a4: table
    local v1 = table.find(a3.observers, a4)

    if v1 == nil then
        return
    end

    table.remove(a3.observers, v1)

    if not (#a3.observers > 0) and self._topics[a2] == a3 then
        self._topics[a2] = nil
        self._source:unsubscribe(a3.token)

        if next(self._topics) == nil then
            self._source:stopListening()
        end
    end
end

function u34:_dispatch(a2, a3) -- Line: 222; upvalues: HttpService (val); types: a2: string, a3: string
    local err_2, success_2, v1
    local v2 = self._topics[a2]

    if v2 == nil then
        return
    end

    if a3 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, a3)
        v1 = if not success then nil else err
    else
        v1 = {}
    end

    if v1 == nil then
        warn((("TopicEventReceiver: dropped a notification for %* whose detail is not valid JSON"):format(a2)))
        return
    end

    for i, j in table.clone(v2.observers) do
        if table.find(v2.observers, j) then
            success_2, err_2 = pcall(j.callback, v1)

            if not success_2 then
                warn((("TopicEventReceiver: a callback for %* failed: %*"):format(a2, err_2)))
            end
        end
    end
end

function u34:_resubscribeAll() -- Line: 241
    local v1 = nil
    local v2 = nil

    for i, j in self._topics, v1, v2 do
        j.previousToken = nil

        if j.retryThread then
            task.cancel(j.retryThread)

            j.retryThread = nil
        end

        v3._source:subscribe(j.token)
    end
end

function u34:_findCurrentTopic(a2) -- Line: 251; types: a2: string
    local v1, v2

    if type(a2) == "string" then
        v2 = string.match(a2, "^([^%.]+)%.")
        v1 = if v2 == nil then nil else if string.find(v2, "!", 1, true) ~= nil then v2 else nil
    else
        v1 = nil
    end

    v2 = if not v1 then nil else self._topics[v1]

    if v2 ~= nil and v2.token == a2 then
        return v1, v2
    end

    return nil, nil
end

function u34:_onTokenExpiry(a2, a3, a4, a5) -- Line: 260; types: a2: string, a3: boolean, a4: boolean, a5: boolean
    local v1, v2 = self:_findCurrentTopic(a2)

    if v1 ~= nil and v2 ~= nil then
        v2.previousToken = nil

        if a4 then
            if v2.retryThread then
                task.cancel(v2.retryThread)

                v2.retryThread = nil
            end

            self._source:subscribe(a2)

            return
        end

        if not a5 then
            self:_endTopic(
                v1,
                v2,
                {type = "expired", shouldExchange = a3}
            )
            return
        end

        if v2.retryThread then
            task.cancel(v2.retryThread)

            v2.retryThread = nil
        end

        if a3 then
            self:_exchange(v1, v2)
        end
    end
end

function u34:_exchange(a2, a3) -- Line: 292; upvalues: requestExchange (val); types: a2: string, a3: table
    local token = a3.token
    ;((requestExchange(token, self._network)):andThen(function(a1)
        -- Line: 295
        -- upvalues: self (val), a2 (val), a3 (val), token (val)
        -- types: a1: table
        local token_2 = a1.token

        if self._topics[a2] == a3 and a3.token == token then
            if type(token_2) == "string" and token_2 ~= token then
                a3.token = token_2
                a3.previousToken = token

                if a3.retryThread then
                    task.cancel(a3.retryThread)

                    a3.retryThread = nil
                end

                self._source:subscribe(token_2, token)
            end
        end
    end)):catch(function(a1) -- Line: 308; upvalues: a2 (val)
        local errorMessage = if type(a1) ~= "table" then a1 else a1.errorMessage
        warn((("TopicEventReceiver: token exchange for %* failed: %*"):format(a2, errorMessage)))
    end)
end

function u34:_onSubscriptionError(a2, a3, a4) -- Line: 314; types: a2: string, a3: string, a4: boolean
    local v1, v2 = self:_findCurrentTopic(a2)

    if v1 ~= nil and v2 ~= nil then
        if v2.previousToken then
            v2.token = v2.previousToken
            v2.previousToken = nil

            return
        end

        if a4 and self:_retrySubscribe(v1, v2) then
            return
        end

        self:_endTopic(
            v1,
            v2,
            {type = "error", errorCode = a3, shouldRetry = a4}
        )
    end
end

function u34._retrySubscribe(a1, a2, a3) -- Line: 339; upvalues: u31 (val); types: a2: string, a3: table
    if a3.retryThread then
        return true
    end

    local v1 = (a3.retryAttempts or 0) + 1

    if u31.maxRetries < v1 then
        return false
    end

    a3.retryAttempts = v1
    a3.retryThread = task.delay(
        u31.firstDelaySeconds * 2 ^ (v1 - 1) * (0.5 + math.random() / 2),
        function() -- Line: 349; upvalues: a3 (val), a1 (val), a2 (val)
            a3.retryThread = nil

            if a1._topics[a2] == a3 then
                a1._source:subscribe(a3.token)
            end
        end
    )

    return true
end

function u34:_endTopic(a2, a3, a4) -- Line: 360; types: a2: string, a3: table
    local err, onError, success
    self._topics[a2] = nil

    if next(self._topics) == nil then
        self._source:stopListening()
    end

    for i, j in table.clone(a3.observers) do
        if table.find(a3.observers, j) then
            onError = j.onError

            if onError ~= nil then
                success, err = pcall(onError, a4)

                if not success then
                    warn((("TopicEventReceiver: an error handler for %* failed: %*"):format(a2, err)))
                end
            end
        end
    end
end

return u34