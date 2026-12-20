-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.FadeController
-- Decompile time: 4.57 ms

local RunService = game:GetService("RunService")
local u5 = {}
u5.__index = u5

function u5.new() -- Line: 6; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.lastInputTimeSec = -1
    v1.subscriptions = {}
    v1.lastProgress = -1

    return v1
end

function u5:getCurrentProgress() -- Line: 15
    local v1 = os.clock() - self.lastInputTimeSec

    if v1 < self.dwellTimeSec then
        return 1
    end

    if v1 < self.dwellTimeSec + self.fadeDurationSec then
        return 1 - (v1 - self.dwellTimeSec) / self.fadeDurationSec
    end

    return 0
end

function u5.inProgress(a1) -- Line: 26
    return 0 < (a1:getCurrentProgress())
end

function u5:isFading() -- Line: 30
    local v1 = os.clock() - self.lastInputTimeSec
    local v2 = false

    if self.dwellTimeSec <= v1 then
        v2 = v1 < self.dwellTimeSec + self.fadeDurationSec
    end

    return v2
end

function u5.updateLastInputTime(a1) -- Line: 35
    a1.lastInputTimeSec = os.clock()
end

function u5.skipToFade(a1) -- Line: 39
    if not a1:isFading() then
        a1.lastInputTimeSec = os.clock() - a1.dwellTimeSec
    end
end

function u5.zeroOut(a1) -- Line: 45
    a1.lastInputTimeSec = -1
end

function u5.subscribe(a1, a2) -- Line: 49; upvalues: RunService (val)
    table.insert(a1.subscriptions, a2)

    if not a1.heartbeatConnection then
        a1.heartbeatConnection = RunService.RenderStepped:Connect(function() -- Line: 53; upvalues: a1 (val)
            local v1 = a1:getCurrentProgress()

            if v1 ~= a1.lastProgress then
                a1.lastProgress = v1

                for i, v in ipairs(a1.subscriptions) do
                    v(v1)
                end
            end
        end)
    end
end

function u5.unsubscribe(a1, a2) -- Line: 65
    for i, v in ipairs(a1.subscriptions) do
        if v == a2 then
            table.remove(a1.subscriptions, i)
            break
        end
    end

    if #a1.subscriptions == 0 and a1.heartbeatConnection then
        a1.heartbeatConnection:Disconnect()

        a1.heartbeatConnection = nil
    end
end

u5.fadeDurationSec = 1
u5.dwellTimeSec = 1

return u5