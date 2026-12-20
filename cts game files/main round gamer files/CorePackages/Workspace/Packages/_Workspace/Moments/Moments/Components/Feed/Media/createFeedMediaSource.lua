-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Media.createFeedMediaSource
-- Decompile time: 10.11 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.Signals)
require(Parent.MomentsCommon)
require(Moments.Components.Feed.FeedTypes)

local FFlagMomentsModeratedMomentPage = require(Moments.Flags.FFlagMomentsModeratedMomentPage)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local GameGetPlayabilityStore = if not FFlagMomentsServeEDPVideos then
    nil
else
    require(Parent.DataHydration.GameGetPlayabilityStore)
local isVideoEligibleForPlayability = if not FFlagMomentsServeEDPVideos then
    nil
else
    require(Parent.VideoUtils).isVideoEligibleForPlayability
local toMediaItem = require(script.Parent.toMediaItem)

local function hasMedia(a1) -- Line: 47; upvalues: FFlagMomentsRenderAvatarPostsInFeed (val)
    if FFlagMomentsRenderAvatarPostsInFeed and a1.kind == "avatarMoment" then
        return a1.moment.metadata ~= nil
    end

    if a1.kind ~= "moment" then
        return false
    end

    local moment = a1.moment
    local v1 = false

    if moment ~= nil then
        v1 = moment.metadata ~= nil
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 58
    -- upvalues: FFlagMomentsServeEDPVideos (val), FFlagMomentsRenderAvatarPostsInFeed (val)
    -- upvalues: GameGetPlayabilityStore (val), isVideoEligibleForPlayability (val), toMediaItem (val)
    -- upvalues: FFlagMomentsModeratedMomentPage (val)
    local u5 = if not FFlagMomentsServeEDPVideos then nil else {}
    local u9 = if not FFlagMomentsServeEDPVideos then
        nil
    else
        function(a1, a2)
            -- Line: 65
            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), u5 (val), GameGetPlayabilityStore (upval)
            -- upvalues: isVideoEligibleForPlayability (upval)
            local moment, v1

            if not FFlagMomentsRenderAvatarPostsInFeed then
                if a1.kind == "moment" then
                    moment = a1.moment
                    v1 = false

                    if moment ~= nil then
                        v1 = moment.metadata ~= nil
                    end
                else
                    v1 = false
                end
            elseif a1.kind == "avatarMoment" then
                v1 = a1.moment.metadata ~= nil
            elseif a1.kind == "moment" then
                moment = a1.moment
                v1 = false

                if moment ~= nil then
                    v1 = moment.metadata ~= nil
                end
            else
                v1 = false
            end

            if not v1 then
                return false
            end

            local moment_2 = a1.moment

            if moment_2.entityType ~= "edpVideo" then
                return true
            end

            local universeId = moment_2.metadata.universeId

            if universeId ~= nil and not (universeId <= 0) then
                local v2 = tostring(universeId)
                local v3 = u5[v2]

                if v3 == nil then
                    u5[v2] = (GameGetPlayabilityStore(false).getPlayability(v2))
                end

                return isVideoEligibleForPlayability((v3.status(a2)) == "Ready", v3.data(a2))
            end

            return false
        end

    local function v1(a1_2)
        -- Line: 99
        -- upvalues: a1 (val), FFlagMomentsServeEDPVideos (upval), u9 (val), toMediaItem (upval)
        local v1
        local v2 = {}
        local v3 = (a1.getItems(a1_2))
        local v4 = nil
        local v5 = nil

        for i, j in v3, v4, v5 do
            if not FFlagMomentsServeEDPVideos or u9(j, a1_2) then
                v1 = toMediaItem(
                    j,
                    {includeLocalTts = true}
                )

                if v1 ~= nil then
                    table.insert(v2, v1)
                end
            end
        end

        return v2
    end

    return {
        getActiveIndex = if FFlagMomentsModeratedMomentPage then
            function(a1_2)
                -- Line: 113
                -- upvalues: a1 (val), FFlagMomentsServeEDPVideos (upval), u9 (val)
                -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval)
                local moment, v1
                local v2 = a1.getItems(a1_2)
                local v3 = a1.getCurrentIndex(a1_2)
                local v4 = 0
                local v5 = v3 - 1

                for i = 1, (math.min(v5, #v2)) do
                    if not FFlagMomentsServeEDPVideos then
                        v5 = v2[i]

                        if not FFlagMomentsRenderAvatarPostsInFeed then
                            if v5.kind == "moment" then
                                moment = v5.moment
                                v1 = false

                                if moment ~= nil then
                                    v1 = moment.metadata ~= nil
                                end
                            else
                                v1 = false
                            end
                        elseif v5.kind == "avatarMoment" then
                            v1 = v5.moment.metadata ~= nil
                        elseif v5.kind == "moment" then
                            moment = v5.moment
                            v1 = false

                            if moment ~= nil then
                                v1 = moment.metadata ~= nil
                            end
                        else
                            v1 = false
                        end
                    else
                        v1 = u9(v2[i], a1_2)
                    end

                    if v1 then
                        v4 = v4 + 1
                    end
                end

                local v6 = v2[v3]

                if v6 ~= nil then
                    local v7

                    if FFlagMomentsServeEDPVideos then
                        v7 = u9(v6, a1_2)
                    else
                        local moment_2

                        if not FFlagMomentsRenderAvatarPostsInFeed then
                            if v6.kind == "moment" then
                                moment_2 = v6.moment
                                v7 = false

                                if moment_2 ~= nil then
                                    v7 = moment_2.metadata ~= nil
                                end
                            else
                                v7 = false
                            end
                        elseif v6.kind == "avatarMoment" then
                            v7 = v6.moment.metadata ~= nil
                        elseif v6.kind == "moment" then
                            moment_2 = v6.moment
                            v7 = false

                            if moment_2 ~= nil then
                                v7 = moment_2.metadata ~= nil
                            end
                        else
                            v7 = false
                        end
                    end

                    if v7 then
                        return v4 + 1
                    end
                end

                return v4 + 0.5
            end
        else
            if not FFlagMomentsServeEDPVideos then
                a1.getCurrentIndex
            else
                function(a1_2)
                    -- Line: 113
                    -- upvalues: a1 (val), FFlagMomentsServeEDPVideos (upval), u9 (val)
                    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval)
                    local moment, v1
                    local v2 = a1.getItems(a1_2)
                    local v3 = a1.getCurrentIndex(a1_2)
                    local v4 = 0
                    local v5 = v3 - 1

                    for i = 1, (math.min(v5, #v2)) do
                        if not FFlagMomentsServeEDPVideos then
                            v5 = v2[i]

                            if not FFlagMomentsRenderAvatarPostsInFeed then
                                if v5.kind == "moment" then
                                    moment = v5.moment
                                    v1 = false

                                    if moment ~= nil then
                                        v1 = moment.metadata ~= nil
                                    end
                                else
                                    v1 = false
                                end
                            elseif v5.kind == "avatarMoment" then
                                v1 = v5.moment.metadata ~= nil
                            elseif v5.kind == "moment" then
                                moment = v5.moment
                                v1 = false

                                if moment ~= nil then
                                    v1 = moment.metadata ~= nil
                                end
                            else
                                v1 = false
                            end
                        else
                            v1 = u9(v2[i], a1_2)
                        end

                        if v1 then
                            v4 = v4 + 1
                        end
                    end

                    local v6 = v2[v3]

                    if v6 ~= nil then
                        local v7

                        if FFlagMomentsServeEDPVideos then
                            v7 = u9(v6, a1_2)
                        else
                            local moment_2

                            if not FFlagMomentsRenderAvatarPostsInFeed then
                                if v6.kind == "moment" then
                                    moment_2 = v6.moment
                                    v7 = false

                                    if moment_2 ~= nil then
                                        v7 = moment_2.metadata ~= nil
                                    end
                                else
                                    v7 = false
                                end
                            elseif v6.kind == "avatarMoment" then
                                v7 = v6.moment.metadata ~= nil
                            elseif v6.kind == "moment" then
                                moment_2 = v6.moment
                                v7 = false

                                if moment_2 ~= nil then
                                    v7 = moment_2.metadata ~= nil
                                end
                            else
                                v7 = false
                            end
                        end

                        if v7 then
                            return v4 + 1
                        end
                    end

                    return v4 + 0.5
                end,
        getItems = v1,
        getPlaybackActive = a2,
        getCanAutoPlay = a3,
    }
end