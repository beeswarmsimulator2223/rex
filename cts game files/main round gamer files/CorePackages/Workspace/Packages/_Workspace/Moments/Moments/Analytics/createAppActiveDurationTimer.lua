-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.createAppActiveDurationTimer
-- Decompile time: 7.07 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local GetAppAttentionStore = require(Parent.AppAttention.GetAppAttentionStore)

return function(a1) -- Line: 18; upvalues: GetAppAttentionStore (val), Signals (val); types: a1: table?
    local v1 = a1 or {}
    local getIsAway = v1.getIsAway

    if not getIsAway then
        getIsAway = GetAppAttentionStore(false).getIsAway
    end

    local clock = v1.clock

    if not clock then
        clock = os.clock
    end

    local u12 = 0
    local u13 = nil
    local u14 = false
    local u15 = true
    local u16 = false

    local function updateActiveTime()
        -- Line: 28
        -- upvalues: clock (val), u13 (ref), u12 (ref), u16 (ref), u14 (ref), u15 (ref)
        local v1 = clock()

        if u13 ~= nil then
            u12 = u12 + math.max(0, v1 - u13)
        end

        u13 = if u16 then nil else if u14 then nil else if not u15 then nil else v1
    end

    local u24 = Signals.createEffect(function(a1)
        -- Line: 36
        -- upvalues: u14 (ref), getIsAway (val), clock (val), u13 (ref), u12 (ref), u16 (ref), u15 (ref)
        u14 = getIsAway(a1)
        local v1 = clock()

        if u13 ~= nil then
            u12 = u12 + math.max(0, v1 - u13)
        end

        u13 = if u16 then nil else if u14 then nil else if not u15 then nil else v1
    end)

    return {
        setIsVisible = function(a1)
            -- Line: 42
            -- upvalues: u16 (ref), u15 (ref), clock (val), u13 (ref), u12 (ref), u14 (ref)
            -- types: a1: boolean
            if not u16 and u15 ~= a1 then
                local v1 = clock()

                if u13 ~= nil then
                    u12 = u12 + math.max(0, v1 - u13)
                end

                u13 = if u16 then nil else if u14 then nil else if not a1 then nil else v1
            end
        end,
        finish = function()
            -- Line: 48
            -- upvalues: u16 (ref), u24 (val), clock (val), u13 (ref), u12 (ref), u14 (ref), u15 (ref)
            if not u16 then
                u16 = true
                u24()

                local v1 = clock()

                if u13 ~= nil then
                    u12 = u12 + math.max(0, v1 - u13)
                end

                u13 = if u16 then nil else if u14 then nil else if not u15 then nil else v1
            end

            return u12
        end,
    }
end