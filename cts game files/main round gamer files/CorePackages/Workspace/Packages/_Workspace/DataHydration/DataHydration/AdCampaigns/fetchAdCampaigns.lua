-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaigns.fetchAdCampaigns
-- Decompile time: 5.18 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.AdCampaignsTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise
local v1 = {}

local function fetchBillingAccounts(a1)
    -- Line: 38
    -- upvalues: fetch (val), UrlBase (val), asPromise (val)
    -- types: a1: table
    local v1 = {method = "GET", analyticsKey = "ads-billing-accounts.list", network = a1.network}
    local baseUrl = a1.baseUrl or UrlBase.APIS
    v1.url = baseUrl .. "/ads-management/v1/billing-accounts"

    function v1.decode(a1) -- Line: 44
        local billingAccounts

        if type(if type(a1) ~= "table" then nil else a1.billingAccounts) ~= "table" then
            error("Billing accounts response is missing billingAccounts")
        end

        return billingAccounts
    end

    return asPromise((fetch(v1)))
end

local function mapCampaign(a1) -- Line: 56
    local schedule = a1.schedule or {}
    return {
        id = a1.id,
        name = a1.name,
        status = a1.status,
        deliveryStatus = a1.deliveryStatus,
        targetUniverseId = a1.targetUniverseId,
        schedule = {
            startTime = schedule.startTime,
            durationInDays = if type(schedule.durationInDays) ~= "number" then 0 else schedule.durationInDays,
        },
    }
end

local function fetchAllCampaigns(a1)
    -- Line: 71
    -- upvalues: UrlBase (val), Promise (val), HttpService (val), fetch (val), asPromise (val), mapCampaign (val)
    -- types: a1: table
    local baseUrl = a1.baseUrl

    if not baseUrl then
        baseUrl = UrlBase.APIS
    end

    return Promise.new(function(a1_2, a2)
        -- Line: 74
        -- upvalues: baseUrl (val), HttpService (upval), fetch (upval), a1 (val), asPromise (upval), mapCampaign (upval)
        local fetchPage
        local u2 = {}

        function fetchPage(a1_3, a2_2)
            -- Line: 77
            -- upvalues: baseUrl (upval), HttpService (upval), fetch (upval), a1 (upval), asPromise (upval), u2 (val)
            -- upvalues: mapCampaign (upval), a1_2 (val), a2 (val), fetchPage (val)
            -- types: a1_3: string?, a2_2: number
            local v1 = ("%s%s?maxPageSize=%d"):format(baseUrl, "/ads-management/v1/campaigns", 100)

            if a1_3 ~= nil and a1_3 ~= "" then
                v1 = v1 .. "&pageToken=" .. HttpService:UrlEncode(a1_3)
            end

            local v2 = fetch({
                method = "GET",
                analyticsKey = "ads-campaigns.list",
                network = a1.network,
                url = v1,
                decode = function(a1) -- Line: 88
                    return a1
                end,
            })
            ;((asPromise(v2)):andThen(function(a1)
                -- Line: 94
                -- upvalues: u2 (upval), mapCampaign (upval), a1_2 (upval), a2_2 (val), a2 (upval), fetchPage (upval)
                local campaigns = if a1 == nil then nil else a1.campaigns

                if campaigns ~= nil then
                    for i, j in campaigns do
                        table.insert(u2, (mapCampaign(j)))
                    end
                end

                local nextPageToken = if a1 == nil then nil else a1.nextPageToken

                if nextPageToken ~= nil and nextPageToken ~= "" then
                    if a2_2 >= 10 then
                        a2({errorMessage = "Ad campaigns pagination exceeded the page limit"})
                        return
                    end

                    fetchPage(nextPageToken, a2_2 + 1)

                    return
                end

                a1_2(u2)
            end)):catch(function(a1) -- Line: 114; upvalues: a2 (upval)
                a2(a1)
            end)
        end

        fetchPage(nil, 1)
    end)
end

function v1.fetchAdCampaigns(a1)
    -- Line: 127
    -- upvalues: Promise (val), fetchBillingAccounts (val), fetchAllCampaigns (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    return Promise.race({
        (fetchBillingAccounts(u2)):andThen(function(a1) -- Line: 132; upvalues: fetchAllCampaigns (upval), u2 (val)
            if #a1 == 0 then
                return {}
            end

            return fetchAllCampaigns(u2)
        end),
        (((u2.delay or Promise.delay)(u2.timeoutSec or 25)):andThen(function() -- Line: 141; upvalues: Promise (upval)
            return Promise.reject({errorMessage = "Ad campaigns fetch timed out"})
        end)),
    })
end

return v1