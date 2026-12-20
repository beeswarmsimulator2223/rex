-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.fetch
-- Decompile time: 4.66 ms

require(script.Parent.types)

local createRequest = require(script.Parent.createRequest)
local createRequestInternalNetwork = require(script.Parent.createRequestInternalNetwork)
local withRetry = require(script.Parent.withRetry)
local decoders = require(script.Parent.decoders)
local encoders = require(script.Parent.encoders)
local isSuccess = require(script.Parent.httpStatus).isSuccess
local statusCodeActions = require(script.Parent.statusCodeActions)
local u41 = nil

local function defaultNetwork() -- Line: 16; upvalues: u41 (ref), withRetry (val), createRequestInternalNetwork (val)
    if u41 == nil then
        u41 = withRetry(createRequestInternalNetwork())
    end

    return u41
end

local function pickNetwork(a1) -- Line: 23; upvalues: withRetry (val), createRequestInternalNetwork (val), u41 (ref)
    local network = a1.network

    if typeof(a1.retry) == "table" then
        return withRetry(network or createRequestInternalNetwork(), a1.retry)
    end

    if network ~= nil then
        return network
    end

    if a1.retry == false then
        return createRequestInternalNetwork()
    end

    if u41 == nil then
        u41 = withRetry(createRequestInternalNetwork())
    end

    return u41
end

local function asBuffer(a1) -- Line: 38
    if typeof(a1) == "buffer" then
        return a1
    end

    return buffer.fromstring(a1 or "")
end

local function buildProtobufDecoder(a1) -- Line: 45; upvalues: isSuccess (val), asBuffer (val); types: a1: function
    return function(a1_2) -- Line: 46; upvalues: isSuccess (upval), a1 (val), asBuffer (upval)
        if not isSuccess(a1_2.statusCode) then
            return nil, (("http %*"):format(a1_2.statusCode)), a1_2.statusCode
        end

        return (a1(asBuffer(a1_2.responseBody))), nil, nil
    end
end

local function resolveStatusCodeActions(a1) -- Line: 55; upvalues: statusCodeActions (val)
    local v1 = statusCodeActions.snapshot()

    if v1 == nil then
        return a1
    end

    if a1 ~= nil then
        for i, j in a1 do
            v1[i] = j
        end
    end

    return v1
end

return function(a1)
    -- Line: 68
    -- upvalues: encoders (val), isSuccess (val), asBuffer (val), decoders (val), createRequest (val), withRetry (val)
    -- upvalues: createRequestInternalNetwork (val), u41 (ref), statusCodeActions (val)
    local v1, v2
    local v3 = a1.requestEncoding or "json"
    local v4 = a1.responseEncoding or "json"
    local v5 = nil

    if v3 == "protobuf" then
        v5 = encoders.encodeRaw("application/x-protobuf")
    end

    if v4 ~= "protobuf" then
        v1 = if not a1.legacy then
            decoders.decodeJson(a1.decode)
        else
            decoders.decodeLegacyJson(a1.decode)
    else
        local decode = a1.decode

        function v1(a1) -- Line: 46; upvalues: isSuccess (upval), decode (val), asBuffer (upval)
            if not isSuccess(a1.statusCode) then
                return nil, (("http %*"):format(a1.statusCode)), a1.statusCode
            end

            return (decode(asBuffer(a1.responseBody))), nil, nil
        end
    end

    local v6 = {}
    local network = a1.network

    if typeof(a1.retry) == "table" then
        v2 = withRetry(network or createRequestInternalNetwork(), a1.retry)
    elseif network ~= nil then
        v2 = network
    elseif a1.retry ~= false then
        if u41 == nil then
            u41 = withRetry(createRequestInternalNetwork())
        end

        v2 = u41
    else
        v2 = createRequestInternalNetwork()
    end

    v6.networkImpl = v2
    v6.method = a1.method
    v6.url = a1.url
    v6.body = a1.body
    v6.headers = a1.headers
    v6.encode = v5
    v6.decode = v1
    v6.analyticsKey = a1.analyticsKey
    v6.analytics = a1.analytics
    local statusCodeActions_2 = a1.statusCodeActions
    local v7 = statusCodeActions.snapshot()

    if v7 ~= nil then
        if statusCodeActions_2 ~= nil then
            for i, j in statusCodeActions_2 do
                v7[i] = j
            end
        end

        v2 = v7
    else
        v2 = statusCodeActions_2
    end

    v6.statusCodeActions = v2
    v6.onMessage = a1.onMessage
    v6.priority = a1.priority

    return createRequest(v6)
end