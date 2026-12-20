-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.PageHeartbeatTimer
-- Decompile time: 2.44 ms

local Analytics = require(script.Parent.Analytics)
local u5 = {2, 10}
local u8 = {}
local v1 = {}

local function createDelayedTask(a1, a2, a3) -- Line: 11
    local u3 = false
    task.delay(
        a1,
        function() -- Line: 14; upvalues: u3 (ref), a3 (val), a2 (val)
            if not u3 then
                a3(a2)
            end
        end
    )

    return function() -- Line: 19; upvalues: u3 (ref)
        u3 = true
    end
end

local function cancelTasks() -- Line: 24; upvalues: u8 (ref)
    for i, v in ipairs(u8) do
        if v ~= nil then
            v()
        end
    end

    u8 = {}
end

function v1.onPageChanged(a1) -- Line: 33; upvalues: cancelTasks (val), u5 (val), u8 (ref), Analytics (val)
    local v1
    cancelTasks()

    for i, v in ipairs(u5) do
        v1 = u8

        local function u16(a1_2) -- Line: 39; upvalues: Analytics (upval), a1 (val)
            Analytics.reportPageHeartbeat(a1_2, a1)
        end

        local u18 = false

        task.delay(
            v,
            function() -- Line: 14; upvalues: u18 (ref), u16 (val), i (val)
                if not u18 then
                    u16(i)
                end
            end
        )

        v1[i] = function() -- Line: 19; upvalues: u18 (ref)
            u18 = true
        end
    end
end

return v1