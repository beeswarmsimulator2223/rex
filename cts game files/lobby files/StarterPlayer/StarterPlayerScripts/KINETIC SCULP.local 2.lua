-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["KINETIC SCULP.local 2"]
-- Decompile time: 3.12 ms

local PrimaryPart = workspace.Kinetic_Sculpture_1.Orb.PrimaryPart
local WHAT = PrimaryPart.Parent.WHAT
local RunService = game:GetService("RunService")
local u11 = 0
local u12 = 0
local u13 = 0

local function vibrateOrb(a1) -- Line: 8; upvalues: RunService (val), u11 (ref), u12 (ref), u13 (ref)
    local u2 = tick()
    RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 12
        -- upvalues: u2 (val), u11 (upval), u12 (upval), u13 (upval), a1 (val)
        local v1 = tick() - u2
        local v2 = math.noise(v1 * 0.5, 0, 0) * 3.141592653589793 * 2 * 0.01
        local v3 = math.noise(0, v1 * 0.5, 0) * 3.141592653589793 * 2 * 0.01
        local v4 = math.noise(0, 0, v1 * 0.5) * 3.141592653589793 * 2 * 0.01
        v1 = u11 + (v2 - u11) * 0.1
        v2 = u12 + (v3 - u12) * 0.1
        v3 = u13 + (v4 - u13) * 0.1
        u11 = v1
        u12 = v2
        u13 = v3
        a1.CFrame = a1.CFrame * CFrame.Angles(v1, v2, v3)
    end)
end

local u16 = tick()

RunService.Heartbeat:Connect(function(a1)
    -- Line: 12
    -- upvalues: u16 (val), u11 (ref), u12 (ref), u13 (ref), PrimaryPart (val)
    local v1 = tick() - u16
    local v2 = math.noise(v1 * 0.5, 0, 0) * 3.141592653589793 * 2 * 0.01
    local v3 = math.noise(0, v1 * 0.5, 0) * 3.141592653589793 * 2 * 0.01
    local v4 = math.noise(0, 0, v1 * 0.5) * 3.141592653589793 * 2 * 0.01
    v1 = u11 + (v2 - u11) * 0.1
    v2 = u12 + (v3 - u12) * 0.1
    v3 = u13 + (v4 - u13) * 0.1
    u11 = v1
    u12 = v2
    u13 = v3
    PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame.Angles(v1, v2, v3)
end)

local u26 = tick()
RunService.Heartbeat:Connect(function(a1)
    -- Line: 12
    -- upvalues: u26 (val), u11 (ref), u12 (ref), u13 (ref), WHAT (val)
    local v1 = tick() - u26
    local v2 = math.noise(v1 * 0.5, 0, 0) * 3.141592653589793 * 2 * 0.01
    local v3 = math.noise(0, v1 * 0.5, 0) * 3.141592653589793 * 2 * 0.01
    local v4 = math.noise(0, 0, v1 * 0.5) * 3.141592653589793 * 2 * 0.01
    v1 = u11 + (v2 - u11) * 0.1
    v2 = u12 + (v3 - u12) * 0.1
    v3 = u13 + (v4 - u13) * 0.1
    u11 = v1
    u12 = v2
    u13 = v3
    WHAT.CFrame = WHAT.CFrame * CFrame.Angles(v1, v2, v3)
end)