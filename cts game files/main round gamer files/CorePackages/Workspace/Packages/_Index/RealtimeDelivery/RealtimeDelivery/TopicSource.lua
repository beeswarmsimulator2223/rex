-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.TopicSource
-- Decompile time: 6.24 ms

local u0 = {}
u0.__index = u0

local function pcallOrWarn(a1, a2, ...) -- Line: 21; types: a1: string, a2: function
    local success, err = pcall(a2, ...)

    if not success then
        warn((("TopicSource: %* failed: %*"):format(a1, err)))
    end
end

local function connectIfPresent(a1, a2, a3, a4) -- Line: 29; types: a1: table, a3: string, a4: function
    local success, err = pcall(function() -- Line: 30; upvalues: a2 (val), a3 (val)
        return a2[a3]
    end)

    if success and err then
        table.insert(a1, (err:Connect(a4)))
    end
end

local function isTokenExpiry(a1) -- Line: 38
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.token) == "string" then
            v1 = false

            if type(a1.shouldExchange) == "boolean" then
                v1 = type(a1.isSubscribable) == "boolean"
            end
        end
    end

    return v1
end

local function isSubscriptionError(a1) -- Line: 45
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.token) == "string" then
            v1 = false

            if type(a1.errorCode) == "string" then
                v1 = type(a1.shouldRetry) == "boolean"
            end
        end
    end

    return v1
end

function u0.new(a1) -- Line: 52; upvalues: u0 (val)
    return (setmetatable(
        {_notificationService = a1},
        u0
    ))
end

function u0.subscribe(a1, a2, a3) -- Line: 60; upvalues: pcallOrWarn (val); types: a2: string, a3: string?
    local _notificationService = a1._notificationService
    pcallOrWarn(
        "SubscribeToTopic",
        function() -- Line: 63; upvalues: _notificationService (val), a2 (val), a3 (val)
            _notificationService:SubscribeToTopic(a2, a3 or "")
        end
    )
end

function u0.unsubscribe(a1, a2) -- Line: 68; upvalues: pcallOrWarn (val); types: a2: string
    local _notificationService = a1._notificationService
    pcallOrWarn(
        "UnsubscribeFromTopic",
        function() -- Line: 70; upvalues: _notificationService (val), a2 (val)
            _notificationService:UnsubscribeFromTopic(a2)
        end
    )
end

function u0.startListening(a1, a2) -- Line: 91; upvalues: pcallOrWarn (val); types: a2: table
    if a1._connections then
        return
    end

    local onNotification = a2.onNotification
    local onConnected = a2.onConnected
    local onTokenExpiry = a2.onTokenExpiry
    local onSubscriptionError = a2.onSubscriptionError
    local _notificationService = a1._notificationService
    local v1 = {
        _notificationService.TopicNotificationReceived:Connect(function(a1)
            -- Line: 99
            -- upvalues: pcallOrWarn (upval), onNotification (val)
            if type(a1) == "table" and type(a1.topicId) == "string" then
                local detail_2 = if type(a1.detail) ~= "string" then "" else a1.detail
                pcallOrWarn("onNotification", onNotification, a1.topicId, detail_2)
            end
        end),
        (_notificationService.RobloxConnectionChanged:Connect(function(a1, a2)
            -- Line: 105
            -- upvalues: pcallOrWarn (upval), onConnected (val)
            if a1 == "signalR" and a2 == Enum.ConnectionState.Connected then
                pcallOrWarn("onConnected", onConnected)
            end
        end)),
    }
    a1._connections = v1

    if onTokenExpiry then
        local u20 = "TopicTokenExpiry"
        local success, err = pcall(function() -- Line: 30; upvalues: _notificationService (val), u20 (val)
            return _notificationService[u20]
        end)

        if success and err then
            table.insert(
                v1,
                (err:Connect(function(a1) -- Line: 113; upvalues: pcallOrWarn (upval), onTokenExpiry (val)
                    local v1 = false

                    if type(a1) == "table" then
                        v1 = false

                        if type(a1.token) == "string" then
                            v1 = false

                            if type(a1.shouldExchange) == "boolean" then
                                v1 = type(a1.isSubscribable) == "boolean"
                            end
                        end
                    end

                    if v1 then
                        pcallOrWarn("onTokenExpiry", onTokenExpiry, a1.token, a1.shouldExchange, a1.isSubscribable, a1.subscriptionActive == true)
                    end
                end))
            )
        end
    end

    if onSubscriptionError then
        local u34 = "TopicSubscriptionError"
        local success_2, err_2 = pcall(function() -- Line: 30; upvalues: _notificationService (val), u34 (val)
            return _notificationService[u34]
        end)

        if success_2 and err_2 then
            table.insert(
                v1,
                (err_2:Connect(function(a1) -- Line: 127; upvalues: pcallOrWarn (upval), onSubscriptionError (val)
                    local v1 = false

                    if type(a1) == "table" then
                        v1 = false

                        if type(a1.token) == "string" then
                            v1 = false

                            if type(a1.errorCode) == "string" then
                                v1 = type(a1.shouldRetry) == "boolean"
                            end
                        end
                    end

                    if v1 then
                        pcallOrWarn("onSubscriptionError", onSubscriptionError, a1.token, a1.errorCode, a1.shouldRetry)
                    end
                end))
            )
        end
    end
end

function u0.stopListening(a1) -- Line: 135
    local _connections = a1._connections

    if _connections == nil then
        return
    end

    a1._connections = nil

    for i, j in _connections do
        j:Disconnect()
    end
end

return u0