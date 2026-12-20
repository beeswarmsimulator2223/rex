-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.createMomentsUsageHeartbeat
-- Decompile time: 2.73 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local createMomentsSessionHeartbeat = require(script.Parent.createMomentsSessionHeartbeat)
local FIntMomentsUsageMinCreditedGapSec = require(MomentsCommon.Flags.FIntMomentsUsageMinCreditedGapSec)

return function(a1, a2, a3, a4, a5)
    -- Line: 30
    -- upvalues: FIntMomentsUsageMinCreditedGapSec (val), createMomentsSessionHeartbeat (val)
    -- types: a1: number, a2: function, a3: function?, a5: function?
    local clock = a5

    if not clock then
        clock = os.clock
    end

    local u7 = nil

    local function send() -- Line: 40; upvalues: u7 (ref), clock (val), a2 (val)
        u7 = clock()
        a2()
    end

    local function sendEdge()
        -- Line: 45
        -- upvalues: u7 (ref), clock (val), FIntMomentsUsageMinCreditedGapSec (upval), a2 (val)
        if u7 == nil then
            u7 = clock()
            a2()
        else
            local v1 = clock() - u7

            if FIntMomentsUsageMinCreditedGapSec <= v1 then
                u7 = clock()
                a2()
            end
        end
    end

    local u18 = createMomentsSessionHeartbeat(
        a1,
        function(a1) -- Line: 51; upvalues: u7 (ref), clock (val), a2 (val); types: a1: string
            u7 = clock()
            a2()
        end,
        a4
    )
    local u19 = false
    local u20 = true
    local u21 = false
    local u22 = false
    local u23 = false

    local function reconcile()
        -- Line: 61
        -- upvalues: u19 (ref), u20 (ref), u21 (ref), u23 (ref), u22 (ref), u18 (val), u7 (ref), clock (val)
        -- upvalues: FIntMomentsUsageMinCreditedGapSec (upval), a2 (val), a3 (val)
        local v1 = u19 and u20
        local v2 = v1 and not u21
        local v3 = v2 ~= u23
        local v4 = v1 ~= u22
        u23 = v2
        u22 = v1

        if v3 then
            if not v2 then
                u18.stop()
            else
                u18.start("watch_tab")
            end

            if u7 == nil then
                u7 = clock()
                a2()
            else
                local v5 = clock() - u7

                if FIntMomentsUsageMinCreditedGapSec <= v5 then
                    u7 = clock()
                    a2()
                end
            end
        end

        if v4 and a3 ~= nil then
            a3(v1)
        end
    end

    return {
        setTabFocused = function(a1) -- Line: 83; upvalues: u19 (ref), reconcile (val); types: a1: boolean
            u19 = a1
            reconcile()
        end,
        setForegrounded = function(a1) -- Line: 87; upvalues: u20 (ref), reconcile (val); types: a1: boolean
            u20 = a1
            reconcile()
        end,
        setSuspended = function(a1) -- Line: 91; upvalues: u21 (ref), reconcile (val); types: a1: boolean
            u21 = a1
            reconcile()
        end,
        getIsWatching = function() -- Line: 95; upvalues: u22 (ref)
            return u22
        end,
        stop = function() -- Line: 98; upvalues: u19 (ref), reconcile (val)
            u19 = false
            reconcile()
        end,
    }
end