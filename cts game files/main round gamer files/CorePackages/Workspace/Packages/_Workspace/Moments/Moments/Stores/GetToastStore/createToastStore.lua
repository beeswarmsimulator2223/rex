-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetToastStore.createToastStore
-- Decompile time: 9.23 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Signals = require(Parent.Signals)
local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local createSignal = Signals.createSignal

local function u14(a1) -- Line: 75
    return false
end

return function()
    -- Line: 79
    -- upvalues: createSignal (val), u14 (val), FFlagMomentsLinkCopiedOnce (val), Parent (val), Signals (val)
    local u0 = 0
    local u3, u4 = createSignal({})
    local u14_2 = nil
    local v1 = u14

    if FFlagMomentsLinkCopiedOnce then
        local v2, v3 = createSignal(false)
        u14_2 = {pending = {}, setHasPending = v3}
        v1 = v2
    end

    local function addEntry(a1) -- Line: 92; upvalues: u3 (val), u4 (val); types: a1: table
        local v1
        local v2 = u3(false)

        if not (#v2 >= 4) then
            v1 = table.clone(v2)
            table.insert(v1, a1)
            u4(v1)

            return
        end

        v1 = {}
        local v3 = #v2 - 4 + 2
        local v4 = #v2

        for i = v3, v4 do
            table.insert(v1, v2[i])
        end

        table.insert(v1, a1)
        u4(v1)
    end

    local function triggerReplacingToast(a1, a2, a3)
        -- Line: 109
        -- upvalues: u3 (val), addEntry (val), Parent (upval), u4 (val)
        -- types: a1: table, a2: table, a3: string
        local v1 = a1.pending[a3]

        if v1 ~= nil then
            v1.entry = a2
            return a2.id
        end

        local v2 = u3(false)
        local v3 = {}

        for i, j in v2 do
            if j.data.replaceKey ~= a3 then
                table.insert(v3, j)
            end
        end

        if #v3 == #v2 then
            addEntry(a2)
            return a2.id
        end

        local v4 = math.max(0, (require(Parent.SharedFlags)).FIntMomentsLinkCopiedReplaceGapMs)
            / 1000
        local u39 = {entry = a2}
        u39.thread = task.delay(
            v4,
            function() -- Line: 135; upvalues: a1 (val), a3 (val), addEntry (upval), u39 (val)
                a1.pending[a3] = nil
                addEntry(u39.entry)
                a1.setHasPending(next(a1.pending) ~= nil)
            end
        )
        a1.pending[a3] = u39

        a1.setHasPending(true)
        u4(v3)

        return a2.id
    end

    local function cancelPendingReplacement(a1, a2) -- Line: 148; types: a1: table, a2: number
        local pending = a1.pending
        local v1 = nil
        local v2 = nil
        local v3, v4 = a2, a1

        for i, j in pending, v1, v2 do
            if j.entry.id == v3 then
                if j.thread ~= nil then
                    task.cancel(j.thread)
                end

                v4.pending[i] = nil
                v4.setHasPending(next(v4.pending) ~= nil)
            end
        end
    end

    return {
        getToasts = u3,
        getHasPendingReplacement = v1,
        getToast = Signals.createComputed(function(a1) -- Line: 198; upvalues: u3 (val)
            local v1 = u3(a1)

            if #v1 == 0 then
                return nil
            end

            return v1[#v1].data
        end),
        triggerToast = function(a1)
            -- Line: 160
            -- upvalues: u0 (ref), FFlagMomentsLinkCopiedOnce (upval), u14_2 (ref), triggerReplacingToast (val)
            -- upvalues: u3 (val), u4 (val)
            -- types: a1: table
            local v1
            u0 = u0 + 1
            local v2 = {id = u0, data = a1}

            if FFlagMomentsLinkCopiedOnce and u14_2 ~= nil and a1.replaceKey ~= nil then
                return (triggerReplacingToast(u14_2, v2, a1.replaceKey))
            end

            local v3 = u3(false)

            if not (#v3 >= 4) then
                v1 = table.clone(v3)
            else
                local v4 = #v3 - 4 + 2
                local v5 = #v3

                for i = v4, v5 do
                    table.insert(
                        {},
                        v3[i]
                    )
                end
            end

            table.insert(v1, v2)
            u4(v1)

            return v2.id
        end,
        dismissToast = function(a1)
            -- Line: 184
            -- upvalues: FFlagMomentsLinkCopiedOnce (upval), u14_2 (ref), cancelPendingReplacement (val), u3 (val)
            -- upvalues: u4 (val)
            -- types: a1: number
            if FFlagMomentsLinkCopiedOnce and u14_2 ~= nil then
                cancelPendingReplacement(u14_2, a1)
            end

            local v1 = {}

            for i, j in (u3(false)) do
                if j.id ~= a1 then
                    table.insert(v1, j)
                end
            end

            u4(v1)
        end,
    }
end