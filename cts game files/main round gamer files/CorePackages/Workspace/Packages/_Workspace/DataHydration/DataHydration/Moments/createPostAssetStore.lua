-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createPostAssetStore
-- Decompile time: 3.82 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)

require(script.Parent.MomentsStoreTypes)

return function(a1)
    -- Line: 19
    -- upvalues: createSingleEntityResolver (val), Promise (val), Parent (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local momentsService = v1.momentsService

    if not momentsService then
        momentsService = game:GetService("MomentsService")
    end

    local postDecoder = v1.postDecoder
    local v2 = createSingleEntityResolver(
        function(a1)
            -- Line: 25
            -- upvalues: Promise (upval), postDecoder (ref), Parent (upval), momentsService (val)
            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval)
            -- types: a1: number
            return Promise.new(function(a1_2, a2)
                -- Line: 26
                -- upvalues: postDecoder (upval), Parent (upval), momentsService (upval), a1 (val)
                -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval)
                task.spawn(function()
                    -- Line: 27
                    -- upvalues: postDecoder (upval), Parent (upval), momentsService (upval), a1 (upval)
                    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), a1_2 (val), a2 (val)
                    local v1 = table.pack(
                        pcall(function()
                            -- Line: 28
                            -- upvalues: postDecoder (upval), Parent (upval), momentsService (upval), a1 (upval)
                            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval)
                            if postDecoder == nil then
                                postDecoder = require(Parent.ServiceContractsProto).posts.postasset.post.Post
                            end

                            local v1 = momentsService:FetchPostAsync(a1)

                            if not FFlagMomentsRenderAvatarPostsInFeed then
                                return postDecoder.decode(v1)
                            end

                            if typeof(v1) ~= "buffer" then
                                error((("FetchPostAsync returned %* instead of a buffer for Post %*"):format(typeof(v1), a1)))
                            end

                            local v2 = postDecoder.decode(v1)

                            if v2 == nil then
                                error((("Post decoder returned nil for Post %* (%* bytes)"):format(a1, (buffer.len(v1)))))
                            end

                            return v2
                        end)
                    )

                    if v1[1] then
                        a1_2(v1[2])
                        return
                    end

                    a2(v1[2])
                end)
            end)
        end,
        {resolver = {replaceItems = true}}
    )

    return {
        getCachedPostAsset = v2.get,
        getAndFetchPostAsset = v2.getAndFetch,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end