-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStoreAgeSignalsManager.AppStoreAgeSignalsManager.Utils.AppStoreAgeSignalsProvider
-- Decompile time: 3.13 ms

local Parent = script:FindFirstAncestor("AppStoreAgeSignalsManager").Parent
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Fetch = require(Parent.Fetch)
local Promise = require(Parent.Promise)
local fetch = Fetch.fetch
local Response = Fetch.Response
local u36 = UrlBuilder.new({
    path = "app-signals-service/v1/app-signals/get-eligibility",
    base = UrlBase.APIS,
    query = {signalSource = "{signalSource}"},
})
local u40 = UrlBuilder.new({path = "app-signals-service/v1/app-signals/store-result", base = UrlBase.APIS})

return {
    checkEligibility = function() -- Line: 27; upvalues: fetch (val), UserInputService (val), Promise (val), u36 (val), Response (val)
        local u0 = fetch
        local Name = (UserInputService:GetPlatform()).Name

        return Promise.new(function(a1, a2) -- Line: 30; upvalues: u36 (upval), Name (val), u0 (val), Response (upval)
            local v1 = (u0(
                u36({signalSource = Name}),
                {method = "GET"}
            )):catch(function() -- Line: 33; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a2(string.format("Eligibility check failed with HTTP status: %d", v1.status))
                return
            end

            local v2 = v1:json():catch(function() -- Line: 45
                return nil
            end):expect()

            if not v2 then
                a2("Failed to decode eligibility response as JSON")
                return
            end

            a1({eligible = v2.eligible, signalSource = Name})
        end)
    end,
    publishResult = function(a1, a2, a3)
        -- Line: 62
        -- upvalues: fetch (val), Promise (val), u40 (val), HttpService (val), Response (val)
        -- types: a1: string, a2: string, a3: string
        local u3 = fetch
        return Promise.new(function(a1_2, a2_2)
            -- Line: 64
            -- upvalues: u40 (upval), u3 (val), HttpService (upval), a1 (val), a2 (val), a3 (val), Response (upval)
            local v1 = (u3(
                u40(),
                {
                    method = "POST",
                    body = HttpService:JSONEncode({signalSource = a1, encodedSignals = a2, resultType = a3}),
                    headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                }
            )):catch(function() -- Line: 78; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a2_2(string.format("Publish result failed with HTTP status: %d", v1.status))
                return
            end

            a1_2()
        end)
    end,
}