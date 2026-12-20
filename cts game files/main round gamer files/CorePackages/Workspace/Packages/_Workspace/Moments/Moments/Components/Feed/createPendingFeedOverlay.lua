-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.createPendingFeedOverlay
-- Decompile time: 8.93 ms

local v1
local Parent = (script:FindFirstAncestor("Moments")).Parent

require(Parent.MomentsTypes)
require(script.Parent.FeedTypes)

local function matches(a1, a2) -- Line: 17
    if a2 == nil then
        return false
    end

    local feedItemId = a2.recommendationMetadata.feedItemId
    local v1 = true

    if a1.momentId ~= a2.momentId then
        v1 = false

        if feedItemId ~= nil then
            v1 = false

            if feedItemId ~= "" then
                v1 = a1.recommendationMetadata.feedItemId == feedItemId
            end
        end
    end

    return v1
end

return function() -- Line: 26
    local u0 = {}
    local u1 = {}

    local function identity(a1) -- Line: 55; upvalues: u0 (val)
        local feedItemId, moment, published, v1

        if a1.kind ~= "moment" then
            return nil
        end

        local v2 = nil
        local v3 = nil
        local v4 = a1

        for i, j in u0, v2, v3 do
            if v4.moment.momentId ~= i then
                moment = v4.moment
                published = j.published

                if published ~= nil then
                    feedItemId = published.recommendationMetadata.feedItemId
                    v1 = true

                    if moment.momentId ~= published.momentId then
                        v1 = false

                        if feedItemId ~= nil then
                            v1 = false

                            if feedItemId ~= "" then
                                v1 = moment.recommendationMetadata.feedItemId == feedItemId
                            end
                        end
                    end
                else
                    v1 = false
                end

                if not v1 then
                    continue
                end
            end

            return i
        end

        return v4.moment.momentId
    end

    return {
        update = function(a1, a2) -- Line: 30; upvalues: u1 (ref), u0 (val); types: a2: table
            local moment, v1
            local v2 = false
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                moment = j.moment
                v1 = u0[moment.momentId]

                if v1 == nil then
                    u0[moment.momentId] = {retired = false, admitted = false}
                    v2 = true
                end

                if j.publishedMoment ~= nil then
                    v1.published = j.publishedMoment
                end
            end

            for k, n in u0 do
                if n.published ~= nil and table.find(v5, n.published.momentId) ~= nil then
                    n.retired = true
                end
            end

            return v2
        end,
        retireMissing = function(a1) -- Line: 68; upvalues: identity (val), u0 (val); types: a1: table
            local v1
            local v2 = {}

            for i, j in a1 do
                v1 = identity(j)

                if v1 ~= nil then
                    v2[v1] = true
                end
            end

            for k, n in u0 do
                if n.admitted and not v2[k] then
                    n.retired = true
                end
            end
        end,
        merge = function(a1) -- Line: 83; upvalues: u0 (val), u1 (ref), identity (val); types: a1: table
            local moment, momentId, published, v1, v2, v3, v4, v5, v6, v7

            for i, j in u0 do
                j.admitted = false
            end

            local v8 = {}

            for k, n in u1 do
                v8[n.moment.momentId] = true
            end

            local v9 = {}

            for m, i5 in a1 do
                v6 = identity(i5)

                if v6 ~= nil then
                    v9[v6] = true
                    v7 = u0[v6]

                    if v7 ~= nil and i5.kind == "moment" and i5.moment.momentId ~= v6 then
                        v7.published = i5.moment
                    end
                end
            end

            local u195 = {}
            local u197 = {}

            local function append(a1) -- Line: 106; upvalues: identity (upval), u197 (val), u195 (val)
                local v1 = identity(a1)

                if v1 ~= nil then
                    if u197[v1] then
                        return
                    end

                    u197[v1] = true
                end

                table.insert(u195, a1)
            end

            local v10 = nil
            v6 = nil

            for i6, i7 in u1, v10, v6 do
                moment = i7.moment
                momentId = moment.momentId
                v3 = u0[momentId]

                if not v9[momentId] and not v3.retired then
                    v4 = {kind = "moment", moment = v3.published or moment}
                    v5 = identity(v4)

                    if v5 == nil then
                        table.insert(u195, v4)
                    elseif not u197[v5] then
                        u197[v5] = true
                        table.insert(u195, v4)
                    end

                    v3.admitted = true
                end
            end

            v10 = nil
            v6 = nil

            for i8, i9 in a1, v10, v6 do
                v1 = identity(i9)
                v2 = if v1 == nil then nil else u0[v1]

                if v2 == nil or i9.kind ~= "moment" then
                    v3 = identity(i9)

                    if v3 == nil then
                        table.insert(u195, i9)
                    elseif not u197[v3] then
                        u197[v3] = true
                        table.insert(u195, i9)
                    end
                elseif not v2.retired then
                    if v8[v1] or i9.moment.momentId ~= v1 then
                        published = v2.published or i9.moment
                        v4 = if published ~= i9.moment then
                            {kind = "moment", moment = published}
                        else
                            i9
                        v5 = identity(v4)

                        if v5 == nil then
                            table.insert(u195, v4)
                        elseif not u197[v5] then
                            u197[v5] = true
                            table.insert(u195, v4)
                        end

                        v2.admitted = true
                    end
                end
            end

            return u195
        end,
        identity = identity,
    }
end