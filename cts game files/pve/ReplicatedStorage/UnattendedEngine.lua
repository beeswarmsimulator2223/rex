-- Script path: game:GetService("ReplicatedStorage").UnattendedEngine
-- Decompile time: 15.25 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local v1 = {}

local function remote() -- Line: 15; upvalues: ReplicatedStorage (val)
    local fuelsync = ReplicatedStorage:FindFirstChild("fuelsync")

    if fuelsync and fuelsync:IsA("RemoteEvent") then
        return fuelsync
    end

    return nil
end

local function tanksOf(a1) -- Line: 21
    local v1 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v:GetAttribute("fuel_litres") ~= nil then
            table.insert(v1, v)
        end
    end

    return v1
end

local u18 = 0

function v1.push(a1, a2, a3) -- Line: 33; upvalues: ReplicatedStorage (val), u18 (ref), tanksOf (val)
    if a1 and a1.Parent then
        local v1
        local fuelsync = ReplicatedStorage:FindFirstChild("fuelsync")

        if not (if not fuelsync then nil else if not fuelsync:IsA("RemoteEvent") then nil else fuelsync) then
            return false
        end

        local v2 = os.clock()

        if not a3 and v2 - u18 < 3 then
            return false
        end

        u18 = v2
        v2 = {}

        for i, v in ipairs((tanksOf(a1))) do
            table.insert(
                v2,
                {v, v:GetAttribute("fuel_litres")}
            )
        end

        if #v2 == 0 then
            return false
        end

        v1:FireServer(a1, v2, a2)

        return true
    end

    return false
end

local u20 = {}

function v1.hold(a1) -- Line: 54; upvalues: u20 (val)
    if a1 and a1.Parent then
        local EngineOn = a1:FindFirstChild("EngineOn")

        if EngineOn and EngineOn:IsA("BoolValue") and EngineOn.Value then
            u20[a1] = tonumber((a1:GetAttribute("idle_burn_lps"))) or 0
            return
        end

        u20[a1] = nil
    end
end

function v1.release(a1) -- Line: 64; upvalues: u20 (val)
    u20[a1] = nil
end

local function shutDown(a1) -- Line: 68; upvalues: u20 (val)
    u20[a1] = nil
    local EngineOn = a1:FindFirstChild("EngineOn")

    if EngineOn and EngineOn:IsA("BoolValue") then
        EngineOn.Value = false
    end

    local HotStart = a1:FindFirstChild("HotStart")

    if HotStart and HotStart:IsA("BoolValue") then
        HotStart.Value = false
    end
end

local function drain(a1, a2) -- Line: 77; upvalues: u20 (val), tanksOf (val)
    local v1
    local v2 = (u20[a1] or 0) * a2

    if v2 <= 0 then
        return true
    end

    local v3 = v2
    local v4 = 0

    for i, v in ipairs((tanksOf(a1))) do
        v2 = v:GetAttribute("fuel_litres") or 0

        if v2 > 0 and v3 > 0 then
            v1 = math.min(v2, v3)
            v2 = v2 - v1
            v3 = v3 - v1

            v:SetAttribute("fuel_litres", v2)
        end

        v4 = v4 + v2
    end

    return v4 > 0
end

function v1.serve()
    -- Line: 95
    -- upvalues: RunService (val), ReplicatedStorage (val), u20 (val), drain (val), Players (val)
    if not RunService:IsServer() then
        return
    end

    local fuelsync = ReplicatedStorage:FindFirstChild("fuelsync")
    local v1 = if not fuelsync then nil else if not fuelsync:IsA("RemoteEvent") then nil else fuelsync

    if not v1 then
        v1 = Instance.new("RemoteEvent")
        v1.Name = "fuelsync"
        v1.Parent = ReplicatedStorage
    end

    v1.OnServerEvent:Connect(function(a1, a2, a3, a4) -- Line: 105; upvalues: ReplicatedStorage (upval)
        local success, err = pcall(require, (ReplicatedStorage:FindFirstChild("SeatControl")))

        if success and err and err.flying(a1) == a2 then
            local Attribute, v1, v2

            if typeof(a3) ~= "table" then
                return
            end

            local v3, v4 = a4, a2

            for i, v in ipairs(a3) do
                v2 = false

                if typeof(v) == "table" then
                    v2 = v[1]
                end

                v1 = false

                if typeof(v) == "table" then
                    v1 = v[2]
                end

                if typeof(v2) == "Instance"
                    and v2:IsA("BasePart")
                    and v2:IsDescendantOf(v4)
                    and v2:GetAttribute("fuel_litres") ~= nil
                    and type(v1) == "number"
                    and v1 == v1 then
                    Attribute = v2:GetAttribute("orig")

                    if Attribute then
                        v2:SetAttribute("fuel_litres", (math.clamp(v1, 0, Attribute)))
                    end
                end
            end

            if type(v3) == "number" and v3 == v3 then
                v4:SetAttribute("idle_burn_lps", (math.clamp(v3, 0, 5)))
            end
        end
    end)

    local u28 = 0
    RunService.Heartbeat:Connect(function(a1) -- Line: 132; upvalues: u28 (ref), u20 (upval), drain (upval)
        local EngineOn, EngineOn_2, HotStart
        u28 = u28 + a1

        if u28 < 1 then
            return
        end

        local v1 = u28
        u28 = 0

        for k in pairs(u20) do
            if k.Parent then
                EngineOn = k:FindFirstChild("EngineOn")

                if not EngineOn or not EngineOn:IsA("BoolValue") or not EngineOn.Value then
                    u20[k] = nil
                elseif not drain(k, v1) then
                    u20[k] = nil
                    EngineOn_2 = k:FindFirstChild("EngineOn")

                    if EngineOn_2 and EngineOn_2:IsA("BoolValue") then
                        EngineOn_2.Value = false
                    end

                    HotStart = k:FindFirstChild("HotStart")

                    if HotStart and HotStart:IsA("BoolValue") then
                        HotStart.Value = false
                    end
                end
            else
                u20[k] = nil
            end
        end
    end)

    Players.PlayerRemoving:Connect(function() -- Line: 152; upvalues: u20 (upval)
        for k in pairs(u20) do
            if not k.Parent then
                u20[k] = nil
            end
        end
    end)
end

return v1