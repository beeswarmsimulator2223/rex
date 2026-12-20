-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LegallySensitiveContent.LegallySensitiveContent.Services.usersConsentsService
-- Decompile time: 1.50 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local Promise = dependencies.Promise
local UrlBuilder = dependencies.UrlBuilder
local UrlBase = dependencies.UrlBase
local Fetch = dependencies.Fetch
local fetch = Fetch.fetch
local Response = Fetch.Response
local ConsentName = require(Parent.Enums.ConsentName)
local u24 = UrlBuilder.new({path = "user-consents-api/v1/user-consents/one-time", base = UrlBase.APIS})

return {
    grantOneTimeUserConsent = function(a1, a2, a3)
        -- Line: 18
        -- upvalues: ConsentName (val), Promise (val), u24 (val), fetch (val), HttpService (val), Response (val)
        -- types: a2: number?, a3: string
        local u4 = ConsentName[a1]

        if not u4 then
            return Promise.reject((("Invalid consent name type: %*"):format(a1)))
        end

        local u14 = u24()

        return Promise.new(function(a1, a2_2)
            -- Line: 25
            -- upvalues: fetch (upval), u14 (val), HttpService (upval), u4 (val), a2 (val), a3 (val), Response (upval)
            local success, err = pcall(function()
                -- Line: 26
                -- upvalues: fetch (upval), u14 (upval), HttpService (upval), u4 (upval), a2 (upval), a3 (upval)
                -- upvalues: Response (upval)
                return (fetch(
                    u14,
                    {
                        method = "POST",
                        body = HttpService:JSONEncode({consentType = u4, ttlSeconds = a2}),
                        headers = {
                            ["Content-Type"] = "application/json",
                            Accept = "application/json",
                            ["rbx-audit-data"] = a3,
                        },
                    }
                )):catch(function(a1) -- Line: 39; upvalues: Response (upval)
                    return Response.error()
                end):expect()
            end)

            if not success then
                a2_2("Failed to make request: " .. tostring(err))
                return
            end

            if not err.ok then
                a2_2((string.format("Got grant one time user consent HTTP Response: %d - %s", err.status, err.statusText)))
                return
            end

            a1()
        end)
    end,
}