-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Stores.GetExperienceInviteRetryAfterStore.createExperienceInviteRetryAfterStore
-- Decompile time: 4.90 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
require(Parent.Signals)

local createSessionScopedSignal = (require(Parent.SignalsUtils)).createSessionScopedSignal

local function defaultSchedule(a1, a2) -- Line: 39; types: a1: number, a2: function
    local u5 = task.delay(a1, a2)
    return function() -- Line: 41; upvalues: u5 (val)
        task.cancel(u5)
    end
end

return function(a1) -- Line: 46; upvalues: defaultSchedule (val), createSessionScopedSignal (val); types: a1: table?
    local schedule

    if not a1 then
        schedule = defaultSchedule
    else
        schedule = a1.schedule

        if not schedule then
            schedule = defaultSchedule
        end
    end

    local u5, u6 = createSessionScopedSignal(nil)
    local u7 = nil

    local function v1() -- Line: 54; upvalues: u7 (ref)
        if u7 then
            u7()

            u7 = nil
        end
    end

    return {
        getBlockedSquadId = u5,
        block = function(a1, a2) -- Line: 76; upvalues: u7 (ref), u6 (val), schedule (val); types: a1: string, a2: number
            if u7 then
                u7()

                u7 = nil
            end

            if a2 <= 0 then
                u6(nil)
                return
            end

            u6(a1)

            u7 = schedule(
                a2,
                function() -- Line: 85; upvalues: u7 (upval), u6 (upval)
                    u7 = nil
                    u6(nil)
                end
            )
        end,
        unblock = function(a1) -- Line: 64; upvalues: u5 (val), u7 (ref), u6 (val); types: a1: string?
            if a1 ~= nil and u5(false) ~= a1 then
                return
            end

            if u7 then
                u7()

                u7 = nil
            end

            u6(nil)
        end,
    }
end