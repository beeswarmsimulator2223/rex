-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Sources.createMockFeedSource
-- Decompile time: 3.92 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Moments.Components.Feed.FeedTypes)

local MomentsMomentFixtures = require(Parent.DataHydration.MomentsMomentFixtures)

return function(a1) -- Line: 60; upvalues: MomentsMomentFixtures (val); types: a1: table?
    local v1 = a1 or {}
    local u5 = v1.pageSize or 5
    local total = v1.total
    local u8 = v1.latencySeconds or 0
    local failAfterPages = v1.failAfterPages
    local u12 = v1.deferred == true
    local u13 = 0
    local u14 = {}

    local function buildPage(a1)
        -- Line: 73
        -- upvalues: total (val), u5 (val), MomentsMomentFixtures (upval)
        -- types: a1: number
        local v1 = math.min(u5, if total == nil then u5 else math.max(total - (a1 - 1), 0))
        local v2 = a1 + v1
        local v3 = if total == nil then true else v2 <= total

        return {
            items = MomentsMomentFixtures.buildMomentFeedItems(a1, v1),
            nextCursor = if not v3 then nil else v2,
        }
    end

    return {
        fetchAsync = function(a1)
            -- Line: 84
            -- upvalues: u13 (ref), u12 (val), u14 (val), u8 (val), failAfterPages (val), buildPage (val)
            -- types: a1: number?
            u13 = u13 + 1
            local v1 = u13

            if not u12 then
                if u8 > 0 then
                    task.wait(u8)
                end

                if failAfterPages ~= nil and failAfterPages < v1 then
                    error((("mock feed source failed on page %*"):format(v1)))
                end
            else
                table.insert(u14, (coroutine.running()))

                local v2, v3 = coroutine.yield()

                if not v2 then
                    error(v3 or "mock feed source fetch rejected")
                end
            end

            return (buildPage(a1 or 1))
        end,
        id = v1.id or "mock",
        recommendationSource = v1.recommendationSource or "Trending",
        endsWithCaughtUp = v1.endsWithCaughtUp,
        dispose = function() -- Line: 136
        end,
        getPendingCount = function() -- Line: 110; upvalues: u14 (val)
            return #u14
        end,
        resolveNext = function() -- Line: 114; upvalues: u14 (val)
            local v1 = table.remove(u14, 1)

            if v1 ~= nil then
                local v2, v3 = coroutine.resume(v1, true)

                if not v2 then
                    error(v3)
                end
            end
        end,
        rejectNext = function(a1) -- Line: 126; upvalues: u14 (val); types: a1: string?
            local v1 = table.remove(u14, 1)

            if v1 ~= nil then
                local v2, v3 = coroutine.resume(v1, false, a1)

                if not v2 then
                    error(v3)
                end
            end
        end,
    }
end