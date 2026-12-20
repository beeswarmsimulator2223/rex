-- Script path: game:GetService("ReplicatedStorage").PlaneHi.ExhaustReport
-- Decompile time: 10.23 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u5 = {}
u5.__index = u5

function u5.new(a1, a2, a3) -- Line: 24; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.model = a1
    v1.engine = a3
    local CONTRAIL_ETA = a2.CONTRAIL_ETA or (if not a3.isProp then 0.3 else 0.25)
    v1.eta = CONTRAIL_ETA
    v1.remote = nil
    v1.off = a2.EXHAUST_CONTRAILS == false
    v1.states = {}
    v1.parts = {}
    v1.outs = {}
    v1.sent = {}
    v1.sentEta = nil
    v1.at = 0

    return v1
end

function u5:_send(a2) -- Line: 38
    local v1
    local remote = self.remote

    if not remote then
        return
    end

    local v2 = a2
    local v3 = self

    for i, v in ipairs(self.outs) do
        v1 = v3.sent[i]

        if 0.04 < (math.abs(v - (v1 or -1))) or v == 0 and (v3.sent[i] or 0) ~= 0 then
            v2 = true
        end
    end

    if not v2 then
        return
    end

    for i2, i3 in ipairs(v3.outs) do
        v3.sent[i2] = i3
    end

    v3.sentEta = v3.etaNow
    remote:FireServer(v3.model, v3.etaNow, v3.parts, v3.outs)
end

function u5.Update(a1, a2) -- Line: 51; upvalues: ReplicatedStorage (val)
    local outs_2, v1

    if a1.off then
        return
    end

    local remote = a1.remote or ReplicatedStorage:FindFirstChild("ExhaustTrail")
    a1.remote = remote

    if not a1.remote then
        return
    end

    a1.at = a1.at + a2

    if a1.at < 0.25 then
        return
    end

    a1.at = 0
    local EngineStates = a1.engine:GetEngineStates(a1.states)

    table.clear(a1.parts)
    table.clear(a1.outs)

    local v2 = a1

    for i, v in ipairs(EngineStates) do
        v2.parts[i] = v.part
        outs_2 = v2.outs
        v1 = not v.failed and v.live and math.clamp(v.output or 0, 0, 1.2) or 0
        outs_2[i] = v1
    end

    v2.etaNow = v2.eta
    v2:_send(v2.sentEta == nil)
end

function u5.Stop(a1) -- Line: 71
    if not a1.off and a1.remote and #a1.outs ~= 0 then
        for i in ipairs(a1.outs) do
            a1.outs[i] = 0
        end

        local etaNow = a1.etaNow or a1.eta
        a1.etaNow = etaNow

        pcall(function() -- Line: 75; upvalues: a1 (val)
            a1:_send(true)
        end)

        a1.off = true
    end
end

u5.Destroy = u5.Stop

return u5