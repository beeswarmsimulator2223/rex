-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.HullSyncClient
-- Decompile time: 11.32 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local v1 = ReplicatedStorage:WaitForChild("VehicleModuleScripts")
local HullSyncCodec = require(v1:WaitForChild("HullSyncCodec"))
local HullSync = require(v1:WaitForChild("HullSync"))
local u38 = ReplicatedStorage:WaitForChild(HullSyncCodec.REMOTE_DATA, 60)
local u43 = ReplicatedStorage:WaitForChild(HullSyncCodec.REMOTE_SUB, 60)
local u49 = workspace:WaitForChild("Vehicles")

if u38 and u43 then
    local u52 = "Chassis" .. LocalPlayer.Name
    local u53 = {}
    local u54 = {}
    local u55 = {}
    local u56 = nil
    local u57 = 0
    local u58 = (-1 / 0)
    local u59 = 0

    local function hullOf(a1) -- Line: 28
        local HullNode = a1:FindFirstChild("HullNode")

        if HullNode and HullNode:IsA("BasePart") then
            return HullNode
        end

        return nil
    end

    local function isOwn(a1) -- Line: 36; upvalues: u52 (val), HullSyncCodec (val), LocalPlayer (val)
        local v1 = true

        if a1.Name ~= u52 then
            v1 = true

            if (a1:GetAttribute(HullSyncCodec.ATTR_OWNER)) ~= LocalPlayer.Name then
                v1 = a1.Name == LocalPlayer:GetAttribute("CrewChassis")
            end
        end

        return v1
    end

    local function eligible(a1) -- Line: 40; upvalues: u52 (val), HullSyncCodec (val), LocalPlayer (val)
        local v1 = true

        if a1.Name ~= u52 then
            v1 = true

            if (a1:GetAttribute(HullSyncCodec.ATTR_OWNER)) ~= LocalPlayer.Name then
                v1 = a1.Name == LocalPlayer:GetAttribute("CrewChassis")
            end
        end

        if v1 then
            return false
        end

        if not a1:GetAttribute("heli")
            and not a1:GetAttribute("plane")
            and not a1:GetAttribute("hover") then
            if not a1:GetAttribute("Dead") and not a1:GetAttribute("TurretPopped") then
                local HullNode = a1:FindFirstChild("HullNode")
                return (if not HullNode then
                    nil
                else
                    if not HullNode:IsA("BasePart") then nil else HullNode)
                    ~= nil
            end

            return false
        end

        return false
    end

    local function optsFor(a1) -- Line: 53; upvalues: u49 (val), u55 (ref), eligible (val)
        return {
            shouldSync = function() -- Line: 55; upvalues: a1 (val), u49 (upval), u55 (upval), eligible (upval)
                local v1 = false

                if a1.Parent == u49 then
                    v1 = false

                    if u55[a1] == true then
                        v1 = eligible(a1)
                    end
                end

                return v1
            end,
        }
    end

    local function register(a1)
        -- Line: 61
        -- upvalues: u52 (val), u56 (ref), u54 (val), u53 (val), HullSyncCodec (val), HullSync (val)
        if not a1:IsA("Model") then
            return
        end

        if a1.Name == u52 then
            u56 = a1
        end

        local v1 = u54[a1]

        if v1 and u53[v1] == a1 then
            u53[v1] = nil
        end

        local Attribute = a1:GetAttribute(HullSyncCodec.ATTR_ID)

        if type(Attribute) ~= "number" then
            u54[a1] = nil
        else
            u53[Attribute] = a1
            u54[a1] = Attribute
        end

        ;(a1:GetAttributeChangedSignal(HullSyncCodec.ATTR_ID)):Connect(function()
            -- Line: 68
            -- upvalues: u54 (upval), a1 (val), u53 (upval), HullSyncCodec (upval)
            local v1 = u54[a1]

            if v1 and u53[v1] == a1 then
                u53[v1] = nil
            end

            local Attribute = a1:GetAttribute(HullSyncCodec.ATTR_ID)

            if type(Attribute) ~= "number" then
                u54[a1] = nil
                return
            end

            u53[Attribute] = a1
            u54[a1] = Attribute
        end)

        ;(a1:GetAttributeChangedSignal(HullSyncCodec.ATTR_OWNER)):Connect(function()
            -- Line: 83
            -- upvalues: a1 (val), HullSync (upval)
            local HullNode = a1:FindFirstChild("HullNode")
            local v1 = if not HullNode then
                nil
            else
                if not HullNode:IsA("BasePart") then nil else HullNode

            if v1 then
                HullSync.detach(v1)
            end
        end)
    end

    u49.ChildAdded:Connect(register)

    u49.ChildRemoved:Connect(function(a1)
        -- Line: 91
        -- upvalues: u54 (val), u53 (val), u55 (ref), u56 (ref), HullSync (val)
        local v1 = u54[a1]

        if v1 and u53[v1] == a1 then
            u53[v1] = nil
        end

        u54[a1] = nil
        u55[a1] = nil

        if a1 == u56 then
            u56 = nil
        end

        local HullNode = a1:FindFirstChild("HullNode")

        if HullNode then
            HullSync.detach(HullNode)
        end
    end)

    for i, v in ipairs(u49:GetChildren()) do
        register(v)
    end

    local function active() -- Line: 113; upvalues: HullSyncCodec (val)
        return HullSyncCodec.enabled() and not shared.hullSyncDisabled
    end

    local function reselect(a1)
        -- Line: 117
        -- upvalues: HullSyncCodec (val), u49 (val), u54 (val), eligible (val), u55 (ref), HullSync (val), u58 (ref)
        -- upvalues: u43 (val)
        local v1, v2
        local v3 = {}
        local CurrentCamera = workspace.CurrentCamera
        local v4 = HullSyncCodec.enabled() and not shared.hullSyncDisabled

        if v4 and CurrentCamera then
            local HullNode, Magnitude, v5
            local Position = CurrentCamera.CFrame.Position
            v2 = HullSyncCodec.range()
            v1 = a1

            for i, v in ipairs(u49:GetChildren()) do
                v5 = u54[v]

                if v5 and eligible(v) then
                    HullNode = v:FindFirstChild("HullNode")
                    Magnitude = ((if not HullNode then nil else if not HullNode:IsA("BasePart") then nil else HullNode).Position - Position).Magnitude

                    if Magnitude <= v2 then
                        v3[#v3 + 1] = {chassis = v, id = v5, d = Magnitude}
                    end
                end
            end

            table.sort(
                v3,
                function(a1, a2) -- Line: 132
                    return a1.d < a2.d
                end
            )

            local v6 = #v3
            local v7 = HullSyncCodec.maxHulls() + 1

            for i2 = v6, v7, -1 do
                v3[i2] = nil
            end
        end

        local v8 = {}
        v4 = {}
        v2 = false

        for i3, j in ipairs(v3) do
            v8[j.chassis] = true
            v4[#v4 + 1] = j.id

            if not u55[j.chassis] then
                v2 = true
            end
        end

        for k in pairs(u55) do
            if not v8[k] then
                v2 = true
                v3 = k:FindFirstChild("HullNode")

                if v3 then
                    HullSync.detach(v3)
                end
            end
        end

        u55 = v8

        if v2 or #v4 > 0 and 5 <= v1 - u58 then
            u58 = v1
            u43:FireServer(v4)
        end
    end

    u38.OnClientEvent:Connect(function(a1)
        -- Line: 165
        -- upvalues: HullSyncCodec (val), u53 (val), u55 (ref), HullSync (val), u49 (val), eligible (val)
        local v1 = HullSyncCodec.enabled() and not shared.hullSyncDisabled

        if not v1 then
            return
        end

        HullSyncCodec.each(
            a1,
            function(a1)
                -- Line: 169
                -- upvalues: u53 (upval), u55 (upval), HullSync (upval), u49 (upval), eligible (upval)
                local u3 = u53[a1.id]

                if u3 and u55[u3] then
                    local v1
                    local HullNode = u3:FindFirstChild("HullNode")

                    if not (if not HullNode then
                        nil
                    else
                        if not HullNode:IsA("BasePart") then nil else HullNode) then
                        return
                    end

                    if not HullSync.isAttached(v1) then
                        HullSync.attach(
                            v1,
                            u3,
                            {
                                shouldSync = function() -- Line: 55; upvalues: u3 (val), u49 (upval), u55 (upval), eligible (upval)
                                    local v1 = false

                                    if u3.Parent == u49 then
                                        v1 = false

                                        if u55[u3] == true then
                                            v1 = eligible(u3)
                                        end
                                    end

                                    return v1
                                end,
                            }
                        )
                    end

                    HullSync.push(v1, a1)
                end
            end
        )
    end)

    RunService.Heartbeat:Connect(function()
        -- Line: 185
        -- upvalues: u57 (ref), reselect (val), HullSyncCodec (val), u56 (ref), u49 (val), LocalPlayer (val), u54 (val)
        -- upvalues: u59 (ref), u38 (val)
        local v1 = os.clock()

        if u57 <= v1 then
            u57 = v1 + 0.5
            reselect(v1)
        end

        local v2 = HullSyncCodec.enabled() and not shared.hullSyncDisabled

        if not v2 then
            return
        end

        v2 = u56

        if v2 and v2.Parent == u49 then
            if (v2:GetAttribute(HullSyncCodec.ATTR_OWNER)) ~= LocalPlayer.Name then
                return
            end

            local v3 = u54[v2]
            local HullNode = v2:FindFirstChild("HullNode")
            local v4 = if not HullNode then
                nil
            else
                if not HullNode:IsA("BasePart") then nil else HullNode

            if v3 and v4 then
                if v1 - u59 < 1 / HullSyncCodec.rate() then
                    return
                end

                local v5, v6 = HullSyncCodec.sample(v2, v3, v4, v1)

                if v6 and v1 - u59 < 1 / HullSyncCodec.IDLE_RATE then
                    return
                end

                u59 = v1
                u38:FireServer(v5)
            end
        end
    end)
end