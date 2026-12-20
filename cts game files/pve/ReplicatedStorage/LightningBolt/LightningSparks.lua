-- Script path: game:GetService("ReplicatedStorage").LightningBolt.LightningSparks
-- Decompile time: 13.88 ms

local Parent = require(script.Parent)
local u4 = {}
local new = Random.new
local u6 = {}
u6.__index = u6

function u6.new(a1, a2) -- Line: 27; upvalues: u6 (val), u4 (val); types: a2: number?
    local v1 = setmetatable(
        {},
        u6
    )
    v1.Enabled = true
    v1.LightningBolt = a1
    v1.MaxSparkCount = a2 or 10
    v1.MinSpeed = 4
    v1.MaxSpeed = 6
    v1.MinDistance = 3
    v1.MaxDistance = 6
    v1.MinPartsPerSpark = 8
    v1.MaxPartsPerSpark = 10
    v1.SparksN = 0
    v1.SlotTable = {}
    v1.RefIndex = #u4 + 1
    u4[v1.RefIndex] = v1

    return v1
end

function u6:Destroy() -- Line: 45; upvalues: u4 (val)
    u4[self.RefIndex] = nil

    for i, v in ipairs(self.SlotTable) do
        if v._Parts[1].Parent == nil then
            self.SlotTable[i] = nil
        end
    end
end

function RandomVectorOffset(a1, a2) -- Line: 57; upvalues: new (val)
    return ((CFrame.new(Vector3.new(0, 0, 0), a1)) * CFrame.Angles(0, 0, new():NextNumber(0, 6.283185307179586)) * CFrame.Angles(math.acos(((new()):NextNumber(math.cos(a2), 1))), 0, 0)).LookVector
end

;(game:GetService("RunService")).Heartbeat:Connect(function() -- Line: 61; upvalues: u4 (val), new (val), Parent (val)
    local LightningBolt, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14

    for k, v in pairs(u4) do
        if v.Enabled == true and v.SparksN < v.MaxSparkCount then
            LightningBolt = v.LightningBolt

            if LightningBolt.Destroyed then
                v:Destroy()
                return
            end

            v12 = {}
            v13 = #LightningBolt._Parts

            for i = 1, v13 do
                if LightningBolt._Parts[i].Transparency < 0.3 then
                    table.insert(v12, (i - 0.5) / #LightningBolt._Parts)
                end
            end

            v13 = nil
            v14 = nil

            if #v12 ~= 0 then
                v13 = math.ceil(v12[1] * v.MaxSparkCount)
                v14 = math.ceil(v12[#v12] * v.MaxSparkCount)
            end

            for j = 1, (math.floor(((new()):NextNumber(1, v.MaxSparkCount - v.SparksN)))) do
                if #v12 == 0 then
                    break
                end

                v1 = {}

                for k2 = v13, v14 do
                    if v.SlotTable[k2] == nil then
                        table.insert(v1, k2)
                    end
                end

                if #v1 ~= 0 then
                    local u271 = v1[math.floor(((new()):NextNumber(1, #v1)))]
                    v2 = new():NextNumber(-0.5, 0.5)
                    v3 = (u271 - 0.5 + v2) / v.MaxSparkCount
                    v4 = 10
                    v5 = 1
                    v6 = #v12

                    for n = 1, v6 do
                        v9 = math.abs(v12[n] - v3)

                        if v9 < v4 then
                            v4 = v9
                            v5 = math.floor(v12[n] * #LightningBolt._Parts + 0.5 + 0.5)
                        end
                    end

                    v4 = LightningBolt._Parts[v5]
                    v6 = {}
                    v7 = {}
                    v6.WorldPosition = v4.Position
                        + v2 * v4.CFrame.RightVector * v4.Size.X
                    v7.WorldPosition = v6.WorldPosition
                        + (RandomVectorOffset(v4.CFrame.RightVector, 0.7853981633974483))
                            * (new()):NextNumber(v.MinDistance, v.MaxDistance)
                    v6.WorldAxis = (v7.WorldPosition - v6.WorldPosition).Unit
                    v7.WorldAxis = v6.WorldAxis
                    local u238 = Parent.new(v6, v7, (new()):NextInteger(v.MinPartsPerSpark, v.MaxPartsPerSpark))
                    u238.MinRadius = 0
                    u238.MaxRadius = 0.8
                    u238.AnimationSpeed = 0
                    u238.Thickness = v4.Size.Y / 2
                    u238.MinThicknessMultiplier = 1
                    u238.MaxThicknessMultiplier = 1
                    u238.PulseLength = 0.5
                    u238.PulseSpeed = (new()):NextNumber(v.MinSpeed, v.MaxSpeed)
                    u238.FadeLength = 0.25
                    v8, _, v10 = v4.Color:ToHSV()
                    u238.Color = Color3.fromHSV(v8, 0.5, v10)

                    u238.Destroying:Once(function() -- Line: 125; upvalues: v (val), u271 (val), u238 (val)
                        if v.SlotTable[u271] == u238 then
                            v.SlotTable[u271] = nil
                        end
                    end)

                    v.SlotTable[u271] = u238
                end
            end
        end

        v11 = 0

        for k3, m in pairs(v.SlotTable) do
            if m._Parts[1].Parent == nil then
                v.SlotTable[k3] = nil
            else
                v11 = v11 + 1
            end
        end

        v.SparksN = v11
    end
end)

return u6