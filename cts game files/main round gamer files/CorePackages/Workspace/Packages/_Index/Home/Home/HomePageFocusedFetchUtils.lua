-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomePageFocusedFetchUtils
-- Decompile time: 6.29 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiRequestConcurrencyPolicy = SduiSharedUtilities.SduiRequestConcurrencyPolicy
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local HomeConstants = require(Home.HomeConstants)
local FFlagSduiRefreshFeedItemIsOmissionExpected = (require(Parent.SharedFlags)).FFlagSduiRefreshFeedItemIsOmissionExpected
local u21 = {}
local u22 = 0
local u23 = {}

local function getMountedInputData() -- Line: 36; upvalues: getSduiApiStore (val), HomeConstants (val)
    return getSduiApiStore().getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier)
end

local function isTargetMounted(a1)
    -- Line: 40
    -- upvalues: getSduiApiStore (val), HomeConstants (val)
    -- types: a1: string
    local v1 = getSduiApiStore().getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier)
    local v2 = false

    if typeof(v1) == "table" then
        v2 = false

        if typeof(v1.entry_map) == "table" then
            v2 = v1.entry_map[a1] ~= nil
        end
    end

    return v2
end

function u23.isCurrent(a1)
    -- Line: 47
    -- upvalues: getSduiApiStore (val), u21 (val), HomeConstants (val)
    -- types: a1: table
    local v1 = getSduiApiStore()
    local v2 = false

    if u21[a1.options.feedItemKey] == a1.requestId then
        v2 = false

        if (v1.getDataUpdatedTimestamp(HomeConstants.ConfigKey, false, HomeConstants.FeedEntryCacheKey))
            == a1.capturedTimestamp then
            local feedItemKey = a1.options.feedItemKey
            local v3 = getSduiApiStore().getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier)
            v2 = false

            if typeof(v3) == "table" then
                v2 = false

                if typeof(v3.entry_map) == "table" then
                    v2 = v3.entry_map[feedItemKey] ~= nil
                end
            end
        end
    end

    return v2
end

function u23.register(a1)
    -- Line: 54
    -- upvalues: getSduiApiStore (val), HomeConstants (val), u22 (ref), u21 (val)
    -- types: a1: table
    local v1 = getSduiApiStore().getDataUpdatedTimestamp(HomeConstants.ConfigKey, false, HomeConstants.FeedEntryCacheKey)

    if v1 ~= nil then
        local feedItemKey = a1.feedItemKey
        local v2 = getSduiApiStore().getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier)
        local v3 = false

        if typeof(v2) == "table" then
            v3 = false

            if typeof(v2.entry_map) == "table" then
                v3 = v2.entry_map[feedItemKey] ~= nil
            end
        end

        if v3 then
            u22 = u22 + 1
            u21[a1.feedItemKey] = u22

            return {foundTarget = false, options = a1, requestId = u22, capturedTimestamp = v1}
        end
    end

    return nil
end

function u23.applyToRequestConfig(a1, a2)
    -- Line: 71
    -- upvalues: HomeConstants (val), SduiRequestConcurrencyPolicy (val), u23 (val)
    -- types: a1: table, a2: table
    a1.concurrencyKey = ("%*_%*"):format(HomeConstants.ConfigKey, a2.options.feedItemKey)
    a1.concurrencyPolicy = SduiRequestConcurrencyPolicy.LatestWins

    function a1.isResponseCurrent() -- Line: 74; upvalues: u23 (upval), a2 (val)
        return u23.isCurrent(a2)
    end

    a1.enableInputDataMerge = true
    a1.cacheSingleEntryWithIdentifier = true

    function a1.mergeStrategy(a1) -- Line: 79; upvalues: a2 (val); types: a1: table
        if #a1 == 1 then
            if a1[1] == "entry_map" then
                return nil
            end

            if a1[1] == "content_pools" then
                return "merge"
            end

            return "preserve"
        end

        if #a1 == 2 and a1[1] == "entry_map" then
            if a1[2] ~= a2.options.feedItemKey then
                return "preserve"
            end

            a2.foundTarget = true

            return "replace"
        end

        return nil
    end
end

local function reportError(a1, a2, a3) -- Line: 97; upvalues: HomeConstants (val); types: a1: table, a3: string
    a1.options.reportError(
        a2,
        {
            name = HomeConstants.ApiName,
            message = ("%*, topicIds: %*"):format(a3, a1.options.topicId),
        }
    )
end

function u23.resolve(a1, a2)
    -- Line: 104
    -- upvalues: u23 (val), FFlagSduiRefreshFeedItemIsOmissionExpected (val), SduiCoreSystem (val), HomeConstants (val)
    -- types: a2: table
    return a1:andThen(
        function()
            -- Line: 105
            -- upvalues: u23 (upval), a2 (val), FFlagSduiRefreshFeedItemIsOmissionExpected (upval)
            -- upvalues: SduiCoreSystem (upval), HomeConstants (upval)
            if not u23.isCurrent(a2) then
                return false
            end

            if a2.foundTarget then
                return true
            end

            if not FFlagSduiRefreshFeedItemIsOmissionExpected or not a2.options.isOmissionExpected then
                a2.options.reportError(
                    SduiCoreSystem.SduiErrors.SduiErrorType.InvalidFeedInResponse,
                    {
                        name = HomeConstants.ApiName,
                        message = ("Focused response omitted target, topicIds: %*"):format(a2.options.topicId),
                    }
                )
            end

            return false
        end,
        function(a1) -- Line: 120; upvalues: u23 (upval), a2 (val), SduiCoreSystem (upval), HomeConstants (upval)
            if u23.isCurrent(a2) then
                local FailedToFetchPage = SduiCoreSystem.SduiErrors.SduiErrorType.FailedToFetchPage
                local v1 = SduiCoreSystem.SduiParseHelpers.stringifyValue(a1)

                a2.options.reportError(
                    FailedToFetchPage,
                    {
                        name = HomeConstants.ApiName,
                        message = ("%*, topicIds: %*"):format(v1, a2.options.topicId),
                    }
                )
            end

            return false
        end
    )
end

return u23