-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.createUserVoteFeedbackMetadataStore
-- Decompile time: 3.58 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local UserVoteFeedbackMetadataStoreTypes = require(script.Parent.UserVoteFeedbackMetadataStoreTypes)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local fetchUserVoteFeedbackMetadata = require(script.Parent.fetchUserVoteFeedbackMetadata)
local UserVoteFeedbackMetdataUrlBuilder = require(script.Parent.UserVoteFeedbackMetdataUrlBuilder)
local UserVoteFeedbackMetadataDerivedFields = require(script.Parent.UserVoteFeedbackMetadataDerivedFields)

return function()
    -- Line: 17
    -- upvalues: createDataCache (val), createDataResolver (val), logResponseError (val)
    -- upvalues: UserVoteFeedbackMetdataUrlBuilder (val), fetchUserVoteFeedbackMetadata (val)
    -- upvalues: UserVoteFeedbackMetadataStoreTypes (val), DiscoveryEventErrorLogger (val)
    -- upvalues: UserVoteFeedbackMetadataDerivedFields (val)
    local u1 = createDataCache()
    local u6 = createDataResolver({
        supportsMultiGet = false,
        cache = u1,
        logError = function(a1) -- Line: 24; upvalues: logResponseError (upval), UserVoteFeedbackMetdataUrlBuilder (upval)
            logResponseError(UserVoteFeedbackMetdataUrlBuilder.USER_VOTE_FEEDBACK_METADATA_URL, a1)
        end,
        fetchFn = function(a1, a2)
            -- Line: 27
            -- upvalues: fetchUserVoteFeedbackMetadata (upval), UserVoteFeedbackMetadataStoreTypes (upval)
            -- upvalues: DiscoveryEventErrorLogger (upval)
            -- types: a1: string
            return (fetchUserVoteFeedbackMetadata(a1)):andThen(function(a1_2)
                -- Line: 33
                -- upvalues: UserVoteFeedbackMetadataStoreTypes (upval), DiscoveryEventErrorLogger (upval), a1 (val)
                local responseBody = a1_2.responseBody

                if not UserVoteFeedbackMetadataStoreTypes.userVoteFeedbackMetadataResponseValidator(responseBody) then
                    DiscoveryEventErrorLogger.reportError(
                        "createUserVoteFeedbackMetadataStore",
                        "Invalid user vote feedback metadata response",
                        {rootPlaceId = a1, responseBody = responseBody}
                    )

                    error({StatusCode = a1_2.responseCode})
                end

                local v1 = {rootPlaceId = a1}
                local capabilities = responseBody.capabilities
                    and responseBody.capabilities.can_submit_review
                v1.canSubmitReview = capabilities
                local capabilities_2 = responseBody.capabilities
                    and responseBody.capabilities.can_submit_comment
                v1.canSubmitComment = capabilities_2
                local categories = responseBody.categories or {}
                v1.categories = categories
                local comment = responseBody.comment or {}
                v1.comment = comment
                local metadata = responseBody.metadata or {}
                v1.metadata = metadata

                return v1
            end)
        end,
    })

    return {
        fetchUserVoteFeedbackMetadata = u6.fetchItem,
        fetchUserVoteFeedbackMetadatas = u6.fetchItems,
        getUserVoteFeedbackMetadata = u6.getCachedItem,
        getUserVoteFeedbackMetadatas = u6.getCachedItems,
        getAndFetchUserVoteFeedbackMetadata = u6.getAndFetchItem,
        getAndFetchUserVoteFeedbackMetadatas = u6.getAndFetchItems,
        clearItem = function(a1) -- Line: 80; upvalues: u1 (val); types: a1: string
            u1.replaceItem(a1, nil)
        end,
        calculateDerivedField = UserVoteFeedbackMetadataDerivedFields.calculateDerivedField,
        clear = function() -- Line: 63; upvalues: u1 (val), u6 (val)
            u1.clear()
            u6.clear()
        end,
        dispose = function() -- Line: 68; upvalues: u6 (val)
            u6.dispose()
        end,
    }
end