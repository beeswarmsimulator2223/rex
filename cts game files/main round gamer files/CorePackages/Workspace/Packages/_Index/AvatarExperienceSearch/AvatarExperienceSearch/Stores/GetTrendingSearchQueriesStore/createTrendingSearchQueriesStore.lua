-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Stores.GetTrendingSearchQueriesStore.createTrendingSearchQueriesStore
-- Decompile time: 2.44 ms

local Players = game:GetService("Players")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local Signals = require(Parent.Signals)
local mutedError = require(Parent.Loggers).mutedError
local getTrendingSearchQueries = require(AvatarExperienceSearch.Api.GetTrendingSearchQueries.getTrendingSearchQueries)
local getLocalUserId = require(AvatarExperienceSearch.Utils.getLocalUserId)
local FIntAXMaxTrendingSearchQueries = require(AvatarExperienceSearch.Flags.FIntAXMaxTrendingSearchQueries)

local function capQueries(a1) -- Line: 46; upvalues: FIntAXMaxTrendingSearchQueries (val); types: a1: table
    if #a1 <= FIntAXMaxTrendingSearchQueries then
        return a1
    end

    return table.move(
        a1,
        1,
        FIntAXMaxTrendingSearchQueries,
        1,
        {}
    )
end

return function()
    -- Line: 53
    -- upvalues: Signals (val), getLocalUserId (val), Players (val), getTrendingSearchQueries (val), capQueries (val)
    -- upvalues: mutedError (val)
    local v1, u4 = Signals.createSignal({})
    local u5 = nil
    local u6 = nil
    local u7 = false

    local function isCacheFresh() -- Line: 61; upvalues: u5 (ref)
        local v1 = false

        if u5 ~= nil then
            v1 = os.clock() - u5 < 3600
        end

        return v1
    end

    return {
        getQueries = v1,
        fetchQueriesIfNeeded = function(a1)
            -- Line: 66
            -- upvalues: getLocalUserId (upval), Players (upval), u5 (ref), u6 (ref), u4 (val), u7 (ref)
            -- upvalues: getTrendingSearchQueries (upval), capQueries (upval), mutedError (upval)
            local u3 = getLocalUserId(Players)

            if u5 ~= nil and u3 ~= u6 then
                u5 = nil
                u6 = nil

                u4({})
            end

            if not u7 then
                local v1 = false

                if u5 ~= nil then
                    v1 = os.clock() - u5 < 3600
                end

                if not v1 then
                    u7 = true
                    local u23 = false
                    local u24 = false
                    local v2, u30 = getTrendingSearchQueries(a1)

                    v2:andThen(
                        function(a1)
                            -- Line: 87
                            -- upvalues: u23 (ref), u24 (ref), u7 (upval), u5 (upval), u6 (upval), u3 (val), u4 (upval)
                            -- upvalues: capQueries (upval)
                            -- types: a1: table
                            if u23 then
                                return
                            end

                            u24 = true
                            u7 = false
                            u5 = os.clock()
                            u6 = u3

                            u4(capQueries(a1))
                        end,
                        function(a1) -- Line: 96; upvalues: u23 (ref), u24 (ref), u7 (upval), mutedError (upval)
                            if u23 then
                                return
                            end

                            u24 = true
                            u7 = false

                            mutedError((("Failed to fetch trending search queries: %*"):format((tostring(a1)))))
                        end
                    )

                    return function() -- Line: 105; upvalues: u23 (ref), u24 (ref), u7 (upval), u30 (val)
                        if not u23 and not u24 then
                            u23 = true
                            u7 = false

                            u30()
                        end
                    end
                end
            end

            return function() -- Line: 79
            end
        end,
    }
end