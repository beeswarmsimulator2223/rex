-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Stores.GetScheduledSquadsStore.createScheduledSquadStore
-- Decompile time: 2.98 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local createComputed = Signals.createComputed
local getSubscribedScheduledSquads = require(SquadsCore.NetworkRequests).getSubscribedScheduledSquads
local getScheduledSquadStatus = require(SquadsCore.NetworkRequests).getScheduledSquadStatus

require(SquadsCore.Types)

return function()
    -- Line: 25
    -- upvalues: Signals (val), createComputed (val), getSubscribedScheduledSquads (val), Cryo (val)
    -- upvalues: getScheduledSquadStatus (val)
    local u3, u4 = Signals.createSignal({})
    local u8, u9 = Signals.createSignal({})
    local v1 = createComputed(function(a1) -- Line: 30; upvalues: u3 (val)
        return u3(a1)
    end)
    local v2 = createComputed(function(a1) -- Line: 34; upvalues: u8 (val)
        return u8(a1)
    end)

    local function v3(a1) -- Line: 44; upvalues: u8 (val), u9 (val), Cryo (upval)
        local v1 = u8(false)
        u9(
            Cryo.Dictionary.join(
                v1,
                {[a1.scheduledGroupUpId] = a1}
            )
        )
    end

    return {
        getSubscribedScheduledSquads = v1,
        getScheduledSquadsStatus = v2,
        fetchSubscribedScheduledSquads = function() -- Line: 38; upvalues: getSubscribedScheduledSquads (upval), u4 (val)
            getSubscribedScheduledSquads(
                function(a1) -- Line: 39; upvalues: u4 (upval)
                    u4(a1)
                end,
                nil
            )
        end,
        fetchAndCacheScheduledSquadStatus = function(a1, a2)
            -- Line: 49
            -- upvalues: getScheduledSquadStatus (upval), u8 (val), u9 (val), Cryo (upval)
            -- types: a1: number, a2: function?
            getScheduledSquadStatus(
                a1,
                function(a1) -- Line: 50; upvalues: u8 (upval), u9 (upval), Cryo (upval), a2 (val)
                    local v1 = u8(false)
                    u9(
                        Cryo.Dictionary.join(
                            v1,
                            {[a1.scheduledGroupUpId] = a1}
                        )
                    )

                    if a2 then
                        a2()
                    end
                end,
                function() -- Line: 55; upvalues: a2 (val)
                    if a2 then
                        a2()
                    end
                end
            )
        end,
    }
end