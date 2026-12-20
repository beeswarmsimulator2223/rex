-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Api.getAllUserOffers
-- Decompile time: 8.76 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local Errors = require(script.Parent.Errors)
local OffersDebugLogger = require(InExperienceOffers.Internal.OffersDebugLogger)
local logCounter = require(InExperienceOffers.Internal.logCounter)
local GetAllUserOffersFailedCounter = require(InExperienceOffers.Events.GetAllUserOffersFailedCounter)

require(InExperienceOffers.Types)

local u45 = Url.APIS_URL .. "checkout/v1/offers"

local function buildUserOffersUrl(a1) -- Line: 38; upvalues: Url (val), u45 (val); types: a1: table
    return (("%*?%*"):format(
        u45,
        (Url:makeQueryString({featureKeys = table.concat(a1, ",")}))
    ))
end

return function(a1)
    -- Line: 45
    -- upvalues: Promise (val), logCounter (val), GetAllUserOffersFailedCounter (val), Url (val), u45 (val)
    -- upvalues: OffersDebugLogger (val), HttpRbxApiService (val), Errors (val), HttpService (val)
    -- types: a1: table
    return Promise.new(function(a1_2, a2)
        -- Line: 48
        -- upvalues: logCounter (upval), GetAllUserOffersFailedCounter (upval), a1 (val), Url (upval), u45 (upval)
        -- upvalues: OffersDebugLogger (upval), HttpRbxApiService (upval), Errors (upval), HttpService (upval)
        local function rejectFetch(a1)
            -- Line: 51
            -- upvalues: logCounter (upval), GetAllUserOffersFailedCounter (upval), a2 (val)
            local v1 = {errorKind = a1.kind}
            logCounter(GetAllUserOffersFailedCounter, 1, v1)
            a2(a1)
        end

        task.spawn(function()
            -- Line: 61
            -- upvalues: a1 (upval), Url (upval), u45 (upval), OffersDebugLogger (upval), HttpRbxApiService (upval)
            -- upvalues: Errors (upval), logCounter (upval), GetAllUserOffersFailedCounter (upval), a2 (val)
            -- upvalues: HttpService (upval), a1_2 (val)
            local v1, v2
            local v3 = Url
            local v4 = {featureKeys = table.concat(a1, ",")}
            v3 = v3:makeQueryString(v4)
            local u16 = ("%*?%*"):format(u45, v3)

            OffersDebugLogger.logLazy(function() -- Line: 64; upvalues: u16 (val)
                return "getAllUserOffers: GET " .. u16
            end)

            local v5 = OffersDebugLogger.startTimer()
            local success, err = pcall(function() -- Line: 71; upvalues: HttpRbxApiService (upval), u16 (val)
                return HttpRbxApiService:GetAsyncFullUrl(u16)
            end)

            if not success then
                OffersDebugLogger.logElapsed("getAllUserOffers: HTTP error", v5)

                OffersDebugLogger.logLazy(function() -- Line: 76; upvalues: err (val)
                    return "getAllUserOffers: HTTP error detail=" .. tostring(err)
                end)

                v4 = Errors.networkError("getAllUserOffers: HTTP request failed", err)
                local v6 = {errorKind = v4.kind}

                logCounter(GetAllUserOffersFailedCounter, 1, v6)
                a2(v4)

                return
            end

            OffersDebugLogger.logElapsed("getAllUserOffers: HTTP response received", v5)

            local success_2, err_2 = pcall(function() -- Line: 85; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if not success_2 then
                OffersDebugLogger.logLazy(function() -- Line: 89; upvalues: err_2 (val)
                    return "getAllUserOffers: JSON parse error=" .. tostring(err_2)
                end)

                v1 = Errors.parseError("getAllUserOffers: response body is not valid JSON", err_2)
                v2 = {errorKind = v1.kind}

                logCounter(GetAllUserOffersFailedCounter, 1, v2)
                a2(v1)

                return
            end

            if typeof(err_2) == "table" and typeof(err_2.offers) == "table" then
                a1_2(err_2)
                return
            end

            OffersDebugLogger.log("getAllUserOffers: schema error, missing offers")

            v1 = Errors.schemaError("getAllUserOffers: malformed response, expected { offers = ... }", err_2)
            v2 = {errorKind = v1.kind}

            logCounter(GetAllUserOffersFailedCounter, 1, v2)
            a2(v1)
        end)
    end)
end