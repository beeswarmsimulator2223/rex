-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Requests.createAvatarMomentLook
-- Decompile time: 2.17 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local FFlagMomentsAvatarLookPublishErrors = (require(Parent.SharedFlags)).FFlagMomentsAvatarLookPublishErrors
local u24 = Http.Url.APIS_URL .. "look-api/v1/avatar-moments/create"

local function bodyToString(a1) -- Line: 73
    if typeof(a1) == "string" then
        return a1
    end

    if typeof(a1) == "buffer" then
        return buffer.tostring(a1)
    end

    return ""
end

return function(a1, a2)
    -- Line: 82
    -- upvalues: HttpClient (val), u24 (val), HttpService (val), FFlagMomentsAvatarLookPublishErrors (val)
    -- types: a1: table, a2: table?
    local createRequest = HttpClient.createRequest
    local v1 = {method = "POST", analyticsKey = "moments-creation.create-avatar-moment-look"}
    local network = if not a2 then
        HttpClient.createRequestInternalNetwork()
    else
        if not a2.network then HttpClient.createRequestInternalNetwork() else a2.network
    v1.networkImpl = network
    v1.url = u24
    v1.headers = {["Content-Type"] = "application/json"}
    v1.body = a1

    function v1.decode(a1) -- Line: 94; upvalues: HttpService (upval), FFlagMomentsAvatarLookPublishErrors (upval)
        local responseBody = a1.responseBody
        local outfitId_2 = nil
        local errorCode_2 = nil
        local v1 = HttpService
        local success, err = pcall(HttpService.JSONDecode, v1, if typeof(responseBody) ~= "string" then if typeof(responseBody) ~= "buffer" then "" else buffer.tostring(responseBody) else responseBody)

        if success and type(err) == "table" then
            if type(err.outfitId) == "number" then
                outfitId_2 = err.outfitId
            end

            if FFlagMomentsAvatarLookPublishErrors and type(err.errorCode) == "number" then
                errorCode_2 = err.errorCode
            end
        end

        return {statusCode = a1.statusCode, outfitId = outfitId_2, errorCode = errorCode_2}
    end

    return HttpClient.asPromise((createRequest(v1)))
end