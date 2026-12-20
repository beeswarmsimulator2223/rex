-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.GetNextToastCoordinator.createNextToastCoordinator
-- Decompile time: 21.63 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.HttpClient)
require(Parent.DataHydration.MomentsStoreTypes)
require(Parent.MomentsTypes)

local Signals = require(Parent.Signals)
local FFlagMomentsEngagementToastAnalytics = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)
local u23 = {"comments", "reactionMilestone", "likes", "rollup"}
local u30 = Signals.createSignal(false)

local function defaultSchedule(a1, a2) -- Line: 100; types: a1: number, a2: function
    local u5 = task.delay(a1 / 1000, a2)
    return function() -- Line: 102; upvalues: u5 (val)
        pcall(task.cancel, u5)
    end
end

local function observeRequest(a1, a2) -- Line: 107; upvalues: Signals (val); types: a2: function
    local u2 = false
    local u3 = nil

    local function stop() -- Line: 111; upvalues: u2 (ref), u3 (ref), a1 (val)
        if u2 then
            return
        end

        u2 = true

        if u3 ~= nil then
            u3()

            u3 = nil
        end

        a1.dispose()
    end

    local function settle(a1_2) -- Line: 123; upvalues: u2 (ref), u3 (ref), a1 (val), a2 (val)
        if not u2 and a1_2.status ~= "pending" then
            if not u2 then
                u2 = true

                if u3 ~= nil then
                    u3()

                    u3 = nil
                end

                a1.dispose()
            end

            a2(a1_2)
        end
    end

    local v1 = a1.state(false)

    if v1.status == "pending" then
        u3 = Signals.createEffect(function(a1_2) -- Line: 137; upvalues: a1 (val), u2 (ref), u3 (ref), a2 (val)
            local v1 = a1.state(a1_2)

            if not u2 then
                if v1.status == "pending" then
                    return
                end

                if not u2 then
                    u2 = true

                    if u3 ~= nil then
                        u3()

                        u3 = nil
                    end

                    a1.dispose()
                end

                a2(v1)
            end
        end)

        if u2 and u3 ~= nil then
            u3()

            u3 = nil
        end

        return stop
    end

    if not u2 and v1.status ~= "pending" then
        if not u2 then
            u2 = true

            if u3 ~= nil then
                u3()

                u3 = nil
            end

            a1.dispose()
        end

        a2(v1)
    end

    return stop
end

return function(a1)
    -- Line: 148
    -- upvalues: defaultSchedule (val), Signals (val), u23 (val), FFlagMomentsEngagementToastAnalytics (val)
    -- upvalues: observeRequest (val), u30 (val)
    -- types: a1: table
    local schedule = a1.schedule

    if not schedule then
        schedule = defaultSchedule
    end

    local u6, u7 = Signals.createSignal(nil)
    local u8 = nil
    local u12, u13 = Signals.createSignal({})
    local u14 = 0
    local u18, u19 = Signals.createSignal(true)
    local u23_2, u24 = Signals.createSignal({})
    local u25 = 0
    local u29 = Signals.createComputed(function(a1) -- Line: 162; upvalues: u23_2 (val), u23 (upval)
        local v1 = {}

        for i, j in u23_2(a1) do
            for k, n in j do
                v1[n] = true
            end
        end

        local v2 = {}

        for m, i5 in u23 do
            if v1[i5] then
                table.insert(v2, i5)
            end
        end

        return v2
    end)
    local u33 = Signals.createComputed(function(a1) -- Line: 178; upvalues: u12 (val)
        for i, j in u12(a1) do
            if not j(a1) then
                return true
            end
        end

        return false
    end)
    local u38 = Signals.createComputed(function(a1_2)
        -- Line: 188
        -- upvalues: u33 (val), u18 (val), u6 (val), a1 (val), u29 (val)
        local v1 = u33(a1_2)

        if v1 then
            v1 = u18(a1_2)

            if v1 then
                v1 = false

                if u6(a1_2) == nil then
                    v1 = not a1.getHasOtherToast(a1_2)
                        and not a1.getIsUploading(a1_2)
                            and not a1.getIsCoveringSheetOpen(a1_2) and #u29(a1_2) > 0
                end
            end
        end

        return v1
    end)
    local u39 = nil
    local u40 = nil
    local u41 = nil
    local u42 = false
    local u43 = false

    local function clearTimer() -- Line: 208; upvalues: u41 (ref), u42 (ref)
        if u41 ~= nil then
            u41()

            u41 = nil
        end

        u42 = false
    end

    local u45 = nil

    local function enqueue(a1, a2) -- Line: 220; upvalues: u43 (ref), u39 (ref), u45 (ref); types: a2: boolean
        if u43 then
            return
        end

        local v1 = u39
        local v2 = {
            trigger = if a1 == "open" then
                "open"
            else
                if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
        }
        local fromPing = a2

        if not fromPing then
            fromPing = false

            if v1 ~= nil then
                fromPing = v1.fromPing
            end
        end

        v2.fromPing = fromPing
        u39 = v2

        u45()
    end

    local function retryLater(a1, a2)
        -- Line: 232
        -- upvalues: u41 (ref), u42 (ref), schedule (val), u43 (ref), u39 (ref), u45 (ref)
        -- types: a1: number, a2: boolean
        if u41 ~= nil then
            u41()

            u41 = nil
        end

        u42 = false
        u42 = a2
        u41 = schedule(
            a1,
            function() -- Line: 235; upvalues: u41 (upval), u42 (upval), u43 (upval), u39 (upval), u45 (upval)
                u41 = nil
                u42 = false

                if u43 then
                    return
                end

                local v1 = u39
                local v2 = {
                    trigger = if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
                }
                local fromPing = false

                if v1 ~= nil then
                    fromPing = v1.fromPing
                end

                v2.fromPing = fromPing
                u39 = v2

                u45()
            end
        )
    end

    local function settle(a1, a2)
        -- Line: 242
        -- upvalues: FFlagMomentsEngagementToastAnalytics (upval), u8 (ref), u7 (val), u41 (ref), u42 (ref)
        -- upvalues: schedule (val), u43 (ref), u39 (ref), u45 (ref)
        -- types: a1: table
        if a2.status == "succeeded" and a2.result ~= nil then
            local result = a2.result

            if result.toast ~= nil then
                if FFlagMomentsEngagementToastAnalytics then
                    u8 = a1.trigger
                end

                u7(result.toast)

                return
            end

            if result.retryAfter ~= nil then
                if u41 ~= nil then
                    u41()

                    u41 = nil
                end

                u42 = false
                u42 = false
                u41 = schedule(
                    math.clamp(result.retryAfter, 1, 1800) * 1000,
                    function() -- Line: 235; upvalues: u41 (upval), u42 (upval), u43 (upval), u39 (upval), u45 (upval)
                        u41 = nil
                        u42 = false

                        if u43 then
                            return
                        end

                        local v1 = u39
                        local v2 = {
                            trigger = if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
                        }
                        local fromPing = false

                        if v1 ~= nil then
                            fromPing = v1.fromPing
                        end

                        v2.fromPing = fromPing
                        u39 = v2

                        u45()
                    end
                )

                return
            end

            if a1.fromPing then
                if u41 ~= nil then
                    u41()

                    u41 = nil
                end

                u42 = false
                u42 = true
                u41 = schedule(
                    2000,
                    function() -- Line: 235; upvalues: u41 (upval), u42 (upval), u43 (upval), u39 (upval), u45 (upval)
                        u41 = nil
                        u42 = false

                        if u43 then
                            return
                        end

                        local v1 = u39
                        local v2 = {
                            trigger = if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
                        }
                        local fromPing = false

                        if v1 ~= nil then
                            fromPing = v1.fromPing
                        end

                        v2.fromPing = fromPing
                        u39 = v2

                        u45()
                    end
                )
            end
        end
    end

    function u45()
        -- Line: 265
        -- upvalues: u39 (ref), u43 (ref), u40 (ref), u38 (val), u42 (ref), u41 (ref), observeRequest (upval), a1 (val)
        -- upvalues: u29 (val), settle (val), u45 (ref)
        local u10 = u39

        if not u43 and u40 == nil and u10 ~= nil and u38(false) then
            u39 = nil

            if u42 then
                u10 = {fromPing = true, trigger = u10.trigger}
            end

            if u41 ~= nil then
                u41()

                u41 = nil
            end

            u42 = false
            local u16 = false
            local v1 = observeRequest(
                a1.postNextToast(
                    {surface = "moments", kinds = u29(false), trigger = u10.trigger},
                    a1.network
                ),
                function(a1) -- Line: 284; upvalues: u16 (ref), u40 (upval), settle (upval), u10 (ref), u45 (upval)
                    u16 = true
                    u40 = nil

                    settle(u10, a1)
                    u45()
                end
            )

            if not u16 then
                u40 = v1
            end
        end
    end

    local u51 = false
    local u52 = {}
    u52[1] = Signals.createEffect(function(a1)
        -- Line: 301
        -- upvalues: u12 (val), u38 (val), u51 (ref), u43 (ref), u39 (ref), u45 (ref)
        local v1 = next(u12(a1)) ~= nil
        local v2 = u38(a1)
        local v3 = v1 and not u51
        u51 = v1

        if not v3 then
            if v2 then
                u45()
            end

            return
        end

        if u43 then
            return
        end

        local v4 = u39
        local v5 = {trigger = "open"}
        local fromPing = false

        if v4 ~= nil then
            fromPing = v4.fromPing
        end

        v5.fromPing = fromPing
        u39 = v5

        u45()
    end)
    local u62 = {}

    if a1.onAppHidden ~= nil and a1.onAppShown ~= nil then
        table.insert(
            u62,
            (a1.onAppHidden:Connect(function() -- Line: 376; upvalues: u19 (val)
                u19(false)
            end))
        )

        table.insert(
            u62,
            (a1.onAppShown:Connect(function()
                -- Line: 382
                -- upvalues: u18 (val), u43 (ref), u39 (ref), u45 (ref), u19 (val)
                if not u18(false) and not u43 then
                    local v1 = u39
                    local v2 = {trigger = "open"}
                    local fromPing = false

                    if v1 ~= nil then
                        fromPing = v1.fromPing
                    end

                    v2.fromPing = fromPing
                    u39 = v2

                    u45()
                end

                u19(true)
            end))
        )
    end

    return {
        getCurrentToast = u6,
        getCurrentToastTrigger = function() -- Line: 418; upvalues: u8 (ref)
            return u8
        end,
        ping = function() -- Line: 316; upvalues: u43 (ref), u39 (ref), u45 (ref)
            if u43 then
                return
            end

            local v1 = u39
            u39 = {
                fromPing = true,
                trigger = if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
            }

            u45()
        end,
        request = function(a1) -- Line: 320; upvalues: u43 (ref), u39 (ref), u45 (ref)
            if u43 then
                return
            end

            local v1 = u39
            local v2 = {
                trigger = if a1 == "open" then
                    "open"
                else
                    if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
            }
            local fromPing = false

            if v1 ~= nil then
                fromPing = v1.fromPing
            end

            v2.fromPing = fromPing
            u39 = v2

            u45()
        end,
        markSurfaceVisible = function(a1) -- Line: 324; upvalues: u14 (ref), u13 (val), u30 (upval)
            u14 = u14 + 1
            local u3 = u14

            u13(function(a1_2) -- Line: 327; upvalues: u3 (val), a1 (val), u30 (upval)
                local v1 = table.clone(a1_2)
                v1[u3] = a1 or u30

                return v1
            end)

            return function() -- Line: 332; upvalues: u13 (upval), u3 (val)
                u13(function(a1) -- Line: 333; upvalues: u3 (upval)
                    if a1[u3] == nil then
                        return a1
                    end

                    local v1 = table.clone(a1)
                    v1[u3] = nil

                    return v1
                end)
            end
        end,
        setForegrounded = function(a1)
            -- Line: 345
            -- upvalues: u18 (val), u43 (ref), u39 (ref), u45 (ref), u19 (val)
            -- types: a1: boolean
            if a1 and not u18(false) and not u43 then
                local v1 = u39
                local v2 = {trigger = "open"}
                local fromPing = false

                if v1 ~= nil then
                    fromPing = v1.fromPing
                end

                v2.fromPing = fromPing
                u39 = v2

                u45()
            end

            u19(a1)
        end,
        registerKinds = function(a1) -- Line: 352; upvalues: u25 (ref), u24 (val); types: a1: table
            u25 = u25 + 1
            local u3 = u25

            u24(function(a1_2) -- Line: 355; upvalues: u3 (val), a1 (val)
                local v1 = table.clone(a1_2)
                v1[u3] = (table.clone(a1))

                return v1
            end)

            return function() -- Line: 360; upvalues: u24 (upval), u3 (val)
                u24(function(a1) -- Line: 361; upvalues: u3 (upval)
                    if a1[u3] == nil then
                        return a1
                    end

                    local v1 = table.clone(a1)
                    v1[u3] = nil

                    return v1
                end)
            end
        end,
        toastClosed = function()
            -- Line: 389
            -- upvalues: u6 (val), u43 (ref), u39 (ref), u45 (ref), FFlagMomentsEngagementToastAnalytics (upval)
            -- upvalues: u8 (ref), u7 (val)
            if u6(false) == nil then
                return
            end

            if not u43 then
                local v1 = u39
                local v2 = {
                    trigger = if v1 == nil then "live" else if v1.trigger ~= "open" then "live" else "open",
                }
                local fromPing = false

                if v1 ~= nil then
                    fromPing = v1.fromPing
                end

                v2.fromPing = fromPing
                u39 = v2

                u45()
            end

            if FFlagMomentsEngagementToastAnalytics then
                u8 = nil
            end

            u7(nil)
        end,
        dispose = function() -- Line: 400; upvalues: u43 (ref), u39 (ref), u41 (ref), u42 (ref), u40 (ref), u52 (val), u62 (val)
            u43 = true
            u39 = nil

            if u41 ~= nil then
                u41()

                u41 = nil
            end

            u42 = false

            if u40 ~= nil then
                u40()

                u40 = nil
            end

            for i, j in u52 do
                j()
            end

            table.clear(u52)

            for k, n in u62 do
                n:Disconnect()
            end

            table.clear(u62)
        end,
    }
end