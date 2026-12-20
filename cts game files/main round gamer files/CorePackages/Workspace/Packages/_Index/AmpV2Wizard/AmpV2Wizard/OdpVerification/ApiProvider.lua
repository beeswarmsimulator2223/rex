-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpVerification.ApiProvider
-- Decompile time: 2.69 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local Fetch = require(Parent.Fetch)
local Promise = require(Parent.Promise)

require(AmpV2Wizard.OdpVerification.Types)

local fetch = Fetch.fetch
local Response = Fetch.Response
local u34 = UrlBuilder_3.new({
    path = "age-verification-service/v1/age-verification/start-odp-verification",
    base = UrlBase.APIS,
})

return {
    startOdpVerification = function(a1)
        -- Line: 49
        -- upvalues: Promise (val), fetch (val), u34 (val), HttpService (val), Response (val)
        -- types: a1: table
        return Promise.new(function(a1_2, a2)
            -- Line: 50
            -- upvalues: fetch (upval), u34 (upval), HttpService (upval), a1 (val), Response (upval)
            local v1 = (fetch(
                u34(),
                {
                    method = "POST",
                    body = HttpService:JSONEncode({sessionId = a1.sessionId, verificationType = a1.verificationType}),
                    headers = {["Content-Type"] = "application/json"},
                }
            )):catch(function() -- Line: 61; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a2((("start-odp-verification failed with status: %*"):format(v1.status)))
                return
            end

            local v2 = v1:json():catch(function() -- Line: 73
                return nil
            end):expect()

            if not v2 then
                a2("Failed to decode start-odp-verification response")
                return
            end

            a1_2({
                sessionIdentifier = v2.sessionIdentifier,
                verificationLink = v2.verificationLink,
            })
        end)
    end,
}