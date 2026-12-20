-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionMembershipConfig
-- Decompile time: 8.55 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Players = game:GetService("Players")
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local HttpRequest = require(script.Parent.HttpRequest)

require(RobloxSubscriptionPurchaseApp.types)

local flattenMapValue = nil

local function parseEvaluationValue(a1) -- Line: 22; upvalues: flattenMapValue (ref)
    if type(a1) ~= "table" then
        return nil
    end

    if a1.boolValue ~= nil then
        return a1.boolValue
    end

    if a1.stringValue ~= nil then
        return a1.stringValue
    end

    if a1.doubleValue ~= nil then
        return a1.doubleValue
    end

    if a1.int64Value ~= nil then
        return tonumber(a1.int64Value) or a1.int64Value
    end

    if a1.mapValue ~= nil then
        return flattenMapValue(a1.mapValue)
    end

    return a1
end

function flattenMapValue(a1) -- Line: 43; upvalues: parseEvaluationValue (val)
    local v1, v2

    if type(a1) ~= "table" then
        return nil
    end

    local entries = a1.entries

    if entries == nil then
        return {}
    end

    if type(entries) ~= "table" then
        return nil
    end

    local v3 = {}

    for i, j in entries do
        if type(j) ~= "table" then
            return nil
        end

        v1 = parseEvaluationValue(j.key)

        if type(v1) ~= "string" then
            return nil
        end

        v2 = parseEvaluationValue(j.value)

        if v2 == nil then
            return nil
        end

        v3[v1] = v2
    end

    return v3
end

local function findMembershipResult(a1) -- Line: 75
    local request

    if type(a1) ~= "table" then
        return nil
    end

    local evaluationResponses = a1.evaluationResponses

    if type(evaluationResponses) ~= "table" then
        return nil
    end

    for i, j in evaluationResponses do
        if type(j) == "table" then
            request = j.request

            if type(request) == "table"
                and request.fullFeatureName == "subscriptions/PlusSubscription.RobloxSubscriptionMembership" then
                return j.result
            end
        end
    end

    return nil
end

return function()
    -- Line: 101
    -- upvalues: Players (val), Promise (val), HttpRequest (val), Url (val), findMembershipResult (val)
    -- upvalues: flattenMapValue (ref)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return Promise.resolve(nil)
    end

    return (((HttpRequest.new()):post(
        Url.APIS_URL .. "access-management/v2/feature-evaluation",
        {
            {
                featureName = "RobloxSubscriptionMembership",
                namespace = "subscriptions/PlusSubscription",
                userId = LocalPlayer.UserId,
            },
        }
    )):andThen(function(a1) -- Line: 116; upvalues: findMembershipResult (upval), flattenMapValue (upval)
        local v1 = findMembershipResult(a1)

        if type(v1) ~= "table" or v1.errorValue ~= nil then
            return nil
        end

        return flattenMapValue(v1.mapValue)
    end)):catch(function() -- Line: 127; upvalues: Promise (upval)
        return Promise.resolve(nil)
    end)
end