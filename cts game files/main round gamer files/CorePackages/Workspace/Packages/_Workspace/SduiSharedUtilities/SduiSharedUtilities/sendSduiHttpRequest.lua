-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.sendSduiHttpRequest
-- Decompile time: 6.89 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local buildSduiRequestHeaders = require(SduiSharedUtilities.buildSduiRequestHeaders)
local FFlagSduiMrRouterHeaders = require(SduiSharedUtilities.Flags.FFlagSduiMrRouterHeaders)

local function deadlineRejection(a1) -- Line: 33; types: a1: number
    return {stats = {}, statusMessage = ("SDUI request exceeded its %*s deadline"):format(a1)}
end

return function(a1)
    -- Line: 40
    -- upvalues: HttpClient (val), FFlagSduiMrRouterHeaders (val), buildSduiRequestHeaders (val), Promise (val)
    -- types: a1: table
    local network = a1.network
        or HttpClient.createRequestInternalNetwork({transportFailuresAsResponses = true})

    if a1.retry then
        network = HttpClient.withRetry(network, a1.retry)
    end

    local deadlineSec = a1.deadlineSec
    local u17 = false
    local delivery = a1.delivery
    local onMessage = if delivery.mode ~= "streaming" then nil else delivery.onMessage

    if onMessage ~= nil and deadlineSec ~= nil then
        local u24 = onMessage

        function onMessage(a1) -- Line: 53; upvalues: u17 (ref), u24 (val); types: a1: string
            u17 = true
            u24(a1)
        end
    end

    local createRequest = HttpClient.createRequest
    local u67 = (HttpClient.asPromise(
        (createRequest({
            networkImpl = network,
            method = a1.method,
            url = a1.url,
            body = a1.body,
            headers = if not FFlagSduiMrRouterHeaders then
                {Accept = a1.accept}
            else
                buildSduiRequestHeaders(a1.accept, nil),
            encode = HttpClient.encodeRaw(a1.contentType or "application/json"),
            decode = function(a1) -- Line: 72
                if not (400 <= a1.statusCode) then
                    if a1.httpError ~= nil and a1.httpError ~= Enum.HttpError.OK then
                        return nil,
                            (("Http request not successful StatusCode %* HttpError %*"):format(a1.statusCode, a1.httpError)),
                            a1.statusCode
                    end

                    if a1.wasTransportFailure ~= true then
                        return a1, nil, nil
                    end
                end

                return nil,
                    (("Http request not successful StatusCode %* HttpError %*"):format(a1.statusCode, a1.httpError)),
                    a1.statusCode
            end,
            analyticsKey = a1.analyticsKey,
            onMessage = onMessage,
            priority = a1.priority,
        }))
    )):catch(function(a1) -- Line: 91; upvalues: Promise (upval)
        return Promise.reject(
            a1.response or {stats = {}, statusMessage = a1.errorMessage}
        )
    end)

    if deadlineSec == nil then
        return u67
    end

    if delivery.mode == "streaming" then
        return (Promise.race({
            (Promise.delay(deadlineSec)):andThen(function()
                -- Line: 108
                -- upvalues: u17 (ref), u67 (val), Promise (upval), deadlineSec (val)
                if u17 then
                    return u67
                end

                return (Promise.reject({
                    stats = {},
                    statusMessage = ("SDUI request exceeded its %*s deadline"):format(deadlineSec),
                }))
            end),
            u67,
        }))
    end

    return (u67:timeout(
        deadlineSec,
        {stats = {}, statusMessage = ("SDUI request exceeded its %*s deadline"):format(deadlineSec)}
    ))
end