-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.createCommentsMockHarness
-- Decompile time: 2.59 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsComments = require(Parent.DataHydration.MomentsComments)
local MomentsCreateCommentsMockNetwork = require(Parent.DataHydration.MomentsCreateCommentsMockNetwork)

require(Parent.DataHydration.MomentsStoreTypes)

local createCommentCollectionStore = require(script.Parent.GetCommentCollectionStore.createCommentCollectionStore)
local createCommentSessionFiltersStore = require(script.Parent.GetCommentSessionFiltersStore.createCommentSessionFiltersStore)

return function(a1)
    -- Line: 35
    -- upvalues: MomentsCreateCommentsMockNetwork (val), MomentsComments (val), createCommentSessionFiltersStore (val)
    -- upvalues: createCommentCollectionStore (val)
    -- types: a1: table?
    local v1 = MomentsCreateCommentsMockNetwork({
        latencySeconds = if a1 == nil then nil else a1.latencySeconds,
        postOutcome = if a1 == nil then nil else a1.postOutcome,
    })
    local u18 = MomentsComments.createMomentsCommentsStore({network = v1})
    local v2 = createCommentSessionFiltersStore()
    local u23 = createCommentCollectionStore({sessionFilters = v2})

    u23.selectFeed("feed-1", u18.getOwnerGeneration(false))

    local u30 = false

    return {
        network = v1,
        commentsEntityStore = u18,
        collectionStore = u23,
        sessionFilters = v2,
        dispose = function() -- Line: 50; upvalues: u30 (ref), u23 (val), u18 (val)
            if u30 then
                return
            end

            u30 = true
            u23.dispose()
            u18.dispose()
        end,
    }
end