-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.swipeLatencyMachine
-- Decompile time: 4.35 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.MomentsCommon)

return function(a1) -- Line: 68; types: a1: table
    local now = a1.now
    local u2 = nil
    local u3 = 0

    local function tryComplete() -- Line: 76; upvalues: u2 (ref), a1 (val)
        local v1 = u2

        if v1 == nil then
            return
        end

        local settledAt = v1.settledAt
        local frameAt = v1.frameAt

        if settledAt ~= nil and frameAt ~= nil then
            u2 = nil
            a1.onMeasurement(math.round((math.max(0, frameAt - settledAt))), math.round((math.max(frameAt, settledAt)) - v1.committedAt), v1.dimensions)
        end
    end

    local schedule = a1.schedule

    if not schedule then
        schedule = task.delay
    end

    local function armCap(a1_2)
        -- Line: 97
        -- upvalues: a1 (val), schedule (val), u3 (ref), u2 (ref)
        -- types: a1_2: number
        if a1.capMs <= 0 then
            return
        end

        schedule(
            a1.capMs / 1000,
            function() -- Line: 101; upvalues: a1_2 (val), u3 (upval), u2 (upval)
                if a1_2 ~= u3 then
                    return
                end

                u2 = nil
            end
        )
    end

    return {
        start = function(a1_2, a2, a3)
            -- Line: 110
            -- upvalues: u3 (ref), now (val), u2 (ref), a1 (val), schedule (val)
            -- types: a1_2: boolean, a2: boolean, a3: table
            u3 = u3 + 1
            local v1 = now()
            u2 = {
                committedAt = v1,
                settledAt = if not a1_2 then nil else v1,
                frameAt = if not a2 then nil else v1,
                dimensions = a3,
            }
            local u20 = u3

            if not (a1.capMs <= 0) then
                schedule(
                    a1.capMs / 1000,
                    function() -- Line: 101; upvalues: u20 (val), u3 (upval), u2 (upval)
                        if u20 ~= u3 then
                            return
                        end

                        u2 = nil
                    end
                )
            end

            local v2 = u2

            if v2 == nil then
                return
            end

            local settledAt = v2.settledAt
            local frameAt = v2.frameAt

            if settledAt ~= nil then
                if frameAt == nil then
                    return
                end

                u2 = nil
                a1.onMeasurement(math.round((math.max(0, frameAt - settledAt))), math.round((math.max(frameAt, settledAt)) - v2.committedAt), v2.dimensions)
            end
        end,
        update = function(a1_2, a2) -- Line: 126; upvalues: u2 (ref), now (val), a1 (val); types: a1_2: boolean, a2: boolean
            local v1 = u2

            if v1 == nil then
                return
            end

            if v1.settledAt == nil and a1_2 then
                v1.settledAt = now()
            end

            if v1.frameAt == nil and a2 then
                v1.frameAt = now()
            end

            local v2 = u2

            if v2 == nil then
                return
            end

            local settledAt = v2.settledAt
            local frameAt = v2.frameAt

            if settledAt ~= nil then
                if frameAt == nil then
                    return
                end

                u2 = nil
                a1.onMeasurement(math.round((math.max(0, frameAt - settledAt))), math.round((math.max(frameAt, settledAt)) - v2.committedAt), v2.dimensions)
            end
        end,
    }
end