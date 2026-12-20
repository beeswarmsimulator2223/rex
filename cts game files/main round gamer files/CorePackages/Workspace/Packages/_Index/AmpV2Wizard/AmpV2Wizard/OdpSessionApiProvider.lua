-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpSessionApiProvider
-- Decompile time: 2.75 ms

local Parent = script:FindFirstAncestor("AmpV2Wizard").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local Promise = require(Parent.Promise)
local u25 = UrlBuilder_3.new({path = "child-requests-api/v1/odp-requests/start-odp-session", base = UrlBase.APIS})
local u26 = nil

local function getChallengeAwareRequest() -- Line: 52; upvalues: u26 (ref), Parent (val)
    if u26 == nil then
        local HttpRequest = require(Parent.HttpRequest)
        u26 = (require(Parent.GenericChallenges)).Middleware.ChallengeRequestWrapper(
            HttpRequest.config({
                requestFunction = function(a1, a2, a3) -- Line: 57; upvalues: HttpRequest (val)
                    return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
                end,
            })
        )
    end

    return u26
end

local function serializeRequest(a1) -- Line: 66; types: a1: table
    return {
        requestType = a1.requestType,
        requestDetails = a1.requestDetails,
        isOdpInitiatedRequest = a1.isOdpInitiatedRequest == true,
        odpProfileId = a1.odpProfileId,
    }
end

local function postForSession(a1, a2)
    -- Line: 75
    -- upvalues: getChallengeAwareRequest (val), HttpService (val), Promise (val)
    -- types: a1: string, a2: table
    return (getChallengeAwareRequest()(
        a1,
        "POST",
        {
            postBody = HttpService:JSONEncode({
                requestType = a2.requestType,
                requestDetails = a2.requestDetails,
                isOdpInitiatedRequest = a2.isOdpInitiatedRequest == true,
                odpProfileId = a2.odpProfileId,
            }),
            headers = {["Content-Type"] = "application/json"},
        }
    )):andThen(function(a1) -- Line: 81; upvalues: Promise (upval)
        local responseBody = a1.responseBody

        if responseBody and responseBody.odpSessionId ~= nil then
            return {odpSessionId = responseBody.odpSessionId}
        end

        return Promise.reject("Failed to decode ODP session response")
    end)
end

return {
    startOdpSession = function(a1) -- Line: 90; upvalues: postForSession (val), u25 (val); types: a1: table
        return postForSession(u25(), a1)
    end,
}