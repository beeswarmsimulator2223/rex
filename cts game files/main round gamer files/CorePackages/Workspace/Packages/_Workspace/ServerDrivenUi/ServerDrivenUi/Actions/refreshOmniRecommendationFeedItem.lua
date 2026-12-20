-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.refreshOmniRecommendationFeedItem
-- Decompile time: 17.72 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local OmniFeedTypes = require(Parent.DiscoveryTypes).OmniFeedTypes

require(Parent.LuauPolyfill)

local MakeOmniRecommendationsRequest = require(Parent.GraphQlShared).MakeOmniRecommendationsRequest
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local seedHomeOmniSduiV2Payload = require(ServerDrivenUi.Migration.seedHomeOmniSduiV2Payload)
local FStringLuaEnabledSduiTreatmentTypes = (require(Parent.SharedFlags)).FStringLuaEnabledSduiTreatmentTypes
local u44 = {}

local function getRefreshRequestKey(a1, a2, a3) -- Line: 39; types: a1: string, a2: string, a3: string
    return (("%*:%*:%*"):format(a1, a2, a3))
end

local function isCurrentRequest(a1, a2) -- Line: 43; upvalues: u44 (val); types: a1: string, a2: string
    return u44[a1] == a2
end

local function getSupportedSduiTreatmentTypes()
    -- Line: 47
    -- upvalues: RunService (val), FStringLuaEnabledSduiTreatmentTypes (val)
    local v1, v2, v3
    local v4 = tonumber((string.match(RunService:GetRobloxVersion(), ".(%d+).")))
    local v5 = {}

    for i, v in ipairs((string.split(FStringLuaEnabledSduiTreatmentTypes, ","))) do
        if v ~= "" then
            v3, v1 = string.match(v, "(.*):(.*)")
            v2 = tonumber(v1)

            if v3 and v2 and v2 <= v4 then
                table.insert(v5, v3)
            end
        end
    end

    return v5
end

local function findSortByTopicId(a1, a2) -- Line: 65; types: a1: table, a2: string
    for i, j in a1 do
        if typeof(j) == "table" and j.topicId and tostring(j.topicId) == a2 then
            return j
        end
    end

    return nil
end

local function hasPageEntryForFeedItemKey(a1, a2) -- Line: 74; types: a1: table, a2: string
    local pageEntries = a1.pageEntries

    if typeof(pageEntries) ~= "table" then
        return false
    end

    for i, j in pageEntries do
        if j
            and typeof(j) == "table"
            and j.pageEntry
            and j.pageEntry.identifier == a2 then
            return true
        end
    end

    return false
end

local function reportValidationError(a1, a2, a3) -- Line: 94; types: a1: function, a2: string, a3: table
    a1(
        a3.errorType,
        {
            name = "discovery-api/omni-recommendation/sduiv2",
            message = ("%*, topicIds: %*"):format(a3.message, a2),
        }
    )
end

local function reportNetworkError(a1, a2, a3)
    -- Line: 101
    -- upvalues: SduiErrors (val), SduiParseHelpers (val)
    -- types: a1: function, a2: string
    a1(
        SduiErrors.SduiErrorType.FailedToFetchPage,
        {
            name = "discovery-api/omni-recommendation/sduiv2",
            message = ("Omni recommendation feed item refresh failed: %*, topicIds: %*"):format(SduiParseHelpers.stringifyValue(a3), a2),
        }
    )
end

local function validateResponseBody(a1, a2, a3)
    -- Line: 108
    -- upvalues: SduiErrors (val), findSortByTopicId (val), OmniFeedTypes (val), hasPageEntryForFeedItemKey (val)
    -- types: a2: string, a3: string
    if a1 ~= nil and typeof(a1) == "table" then
        if a1.sorts ~= nil and typeof(a1.sorts) == "table" and #a1.sorts ~= 0 then
            local v1 = findSortByTopicId(a1.sorts, a2)

            if v1 == nil then
                return false,
                    {
                        message = "Requested sort not found in omni recommendation feed item refresh response",
                        errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
                    }
            end

            if v1.treatmentType ~= OmniFeedTypes.ServerDrivenUiV2 then
                return false,
                    {
                        errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
                        message = ("Requested sort is not SDUI V2 in omni recommendation feed item refresh response: %*"):format(v1.treatmentType),
                    }
            end

            local feedItemKey = if typeof(v1) ~= "table" then nil else v1.feedItemKey

            if typeof(feedItemKey) == "string" and feedItemKey ~= "" then
                if feedItemKey ~= a3 then
                    return false,
                        {
                            errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
                            message = ("Wrong feedItemKey in omni recommendation feed item refresh response: %*"):format(feedItemKey),
                        }
                end

                if a1.sduiv2 ~= nil and typeof(a1.sduiv2) == "table" then
                    if not hasPageEntryForFeedItemKey(a1.sduiv2, a3) then
                        return false,
                            {
                                message = "Requested feed item not found in sduiv2 page entries",
                                errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
                            }
                    end

                    return true, nil
                end

                return false,
                    {
                        message = "No sduiv2 field in omni recommendation feed item refresh response",
                        errorType = SduiErrors.SduiErrorType.NilSduiTreeInResponse,
                    }
            end

            return false,
                {
                    message = "Missing feedItemKey in omni recommendation feed item refresh response",
                    errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
                }
        end

        return false,
            {
                message = "No sort data in omni recommendation feed item refresh response",
                errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
            }
    end

    return false,
        {
            message = "No response data from omni recommendation feed item refresh",
            errorType = SduiErrors.SduiErrorType.InvalidFeedInResponse,
        }
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 180
    -- upvalues: SduiLoadTimer (val), OmniFeedTypes (val), getSupportedSduiTreatmentTypes (val), HttpService (val)
    -- upvalues: u44 (val), MakeOmniRecommendationsRequest (val), validateResponseBody (val)
    -- upvalues: seedHomeOmniSduiV2Payload (val), SduiErrors (val), SduiParseHelpers (val)
    -- types: a2: string, a3: string, a4: string, a5: string, a6: function, a7: table
    local loadTimer = a7.loadTimer

    if not loadTimer then
        loadTimer = SduiLoadTimer.createLoadTimer(a2)
    end

    loadTimer.start("feed-item-refresh")

    local v1 = {}

    for k, v in pairs(OmniFeedTypes) do
        table.insert(v1, v)
    end

    local v2 = nil
    local success, err = pcall(getSupportedSduiTreatmentTypes)

    if success then
        v2 = err
    end

    local u47 = ("%*:%*:%*"):format(a2, a3, a4)
    local u55 = HttpService:GenerateGUID(false):lower()
    u44[u47] = u55

    return (((MakeOmniRecommendationsRequest(
        a1,
        a2,
        HttpService:GenerateGUID(false):lower(),
        nil,
        v1,
        a5,
        {a3},
        v2,
        a7.contextFeatures
    )):andThen(function(a1)
        -- Line: 218
        -- upvalues: u47 (val), u55 (val), u44 (upval), validateResponseBody (upval), a3 (val), a4 (val), a6 (val)
        -- upvalues: seedHomeOmniSduiV2Payload (upval), a2 (val), loadTimer (val), SduiErrors (upval)
        if not (u44[u47] == u55) then
            return
        end

        local responseBody = if typeof(a1) ~= "table" then nil else a1.responseBody
        local v1, v2 = validateResponseBody(responseBody, a3, a4)

        if not v1 then
            assert(v2, "Validation error should exist when response is invalid")

            a6(
                v2.errorType,
                {
                    name = "discovery-api/omni-recommendation/sduiv2",
                    message = ("%*, topicIds: %*"):format(v2.message, a3),
                }
            )

            return
        end

        local success, err = pcall(function()
            -- Line: 233
            -- upvalues: seedHomeOmniSduiV2Payload (upval), responseBody (val), a2 (upval), loadTimer (upval)
            seedHomeOmniSduiV2Payload(responseBody.sduiv2, a2, loadTimer)
        end)

        if success then
            return
        end

        a6(
            SduiErrors.SduiErrorType.ErrorStoringOmniData,
            {
                name = "discovery-api/omni-recommendation/sduiv2",
                message = ("Error seeding omni recommendation feed item: %*, topicIds: %*"):format(err, a3),
            }
        )
    end)):catch(function(a1)
        -- Line: 246
        -- upvalues: u47 (val), u55 (val), u44 (upval), a6 (val), a3 (val), SduiErrors (upval), SduiParseHelpers (upval)
        if not (u44[u47] == u55) then
            return
        end

        a6(
            SduiErrors.SduiErrorType.FailedToFetchPage,
            {
                name = "discovery-api/omni-recommendation/sduiv2",
                message = ("Omni recommendation feed item refresh failed: %*, topicIds: %*"):format(SduiParseHelpers.stringifyValue(a1), a3),
            }
        )
    end)):finally(function() -- Line: 253; upvalues: u47 (val), u55 (val), u44 (upval), loadTimer (val)
        if u44[u47] == u55 then
            loadTimer.logRefreshComplete()

            u44[u47] = nil
        end
    end)
end