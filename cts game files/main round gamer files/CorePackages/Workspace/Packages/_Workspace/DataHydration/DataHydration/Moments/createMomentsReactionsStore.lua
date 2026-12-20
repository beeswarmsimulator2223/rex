-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsReactionsStore
-- Decompile time: 2.93 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)

require(Parent.MomentsTypes)
require(script.Parent.MomentsStoreTypes)

local reactToFeedItem = require(script.Parent.Requests.reactToFeedItem)
local reactToFeedItemV2 = require(script.Parent.Requests.reactToFeedItemV2)
local createMomentsEmojiSetsStore = require(script.Parent.createMomentsEmojiSetsStore)
local FFlagMomentsEmojiSetsApi = require(script.Parent.FFlagMomentsEmojiSetsApi)
local FFlagMomentsComments = (require(Parent.SharedFlags)).FFlagMomentsComments

return function(a1)
    -- Line: 20
    -- upvalues: HttpClient (val), reactToFeedItem (val), reactToFeedItemV2 (val), Promise (val)
    -- upvalues: FFlagMomentsEmojiSetsApi (val), FFlagMomentsComments (val), createMomentsEmojiSetsStore (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local function reactToFeedItem_2(a1) -- Line: 23; upvalues: HttpClient (upval), reactToFeedItem (upval), u2 (val)
        return HttpClient.asPromise(reactToFeedItem(a1, u2.network))
    end

    if not FFlagMomentsEmojiSetsApi and not FFlagMomentsComments then
        return {reactToFeedItem = reactToFeedItem_2}
    end

    local v1 = createMomentsEmojiSetsStore(u2)
    local v2 = {reactToFeedItem = reactToFeedItem_2, getAndFetchEmojiSets = v1.getAndFetchEmojiSets}

    if FFlagMomentsComments then
        v2.getCachedEmojiCatalog = v1.getCachedEmojiCatalog
    end

    if FFlagMomentsEmojiSetsApi then
        function v2.reactToFeedItemV2(a1)
            -- Line: 27
            -- upvalues: HttpClient (upval), reactToFeedItemV2 (upval), u2 (val), Promise (upval)
            return (HttpClient.asPromise((reactToFeedItemV2(a1, u2.network)))):catch(function(a1)
                -- Line: 28
                -- upvalues: Promise (upval)
                warn((("[Moments] Failed to react to feed item (v2): %*"):format((tostring(a1)))))
                return Promise.reject(a1)
            end)
        end

        v2.getEmojis = v1.getEmojis
    end

    return v2
end