-- Script path: game:GetService("ReplicatedStorage").AntennaManager
-- Decompile time: 12.30 ms

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local v1 = {}
local u17 = {}
local u18 = 0
local u19 = nil

local function step(a1) -- Line: 21; upvalues: Workspace (val), u18 (ref), u17 (val)
    local CFrame_2, rootPart, v1, v2, v3, v4, v5, v6, v7
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CFrame = CurrentCamera.CFrame
    local Position = CFrame.Position
    local LookVector = CFrame.LookVector
    local Gravity = Workspace.Gravity
    local GlobalWind = Workspace.GlobalWind
    local Magnitude = GlobalWind.Magnitude
    local v8 = os.clock()

    for i = 1, u18 do
        v1 = u17[i]
        rootPart = v1.rootPart

        if rootPart.Parent then
            CFrame_2 = rootPart.CFrame
            v2 = CFrame_2.X - Position.X
            v3 = CFrame_2.Y - Position.Y
            v4 = CFrame_2.Z - Position.Z
            v5 = v2 * v2 + v3 * v3 + v4 * v4

            if v5 <= 22500 then
                v6 = true

                if not (v5 < 625) then
                    v7 = v2 * LookVector.X + v3 * LookVector.Y + v4 * LookVector.Z
                    v6 = math.sqrt(v5) * -0.15 < v7
                end

                if v6 then
                    v1.step(a1, v8, CFrame_2, Gravity, GlobalWind, Magnitude)
                end
            end
        end
    end
end

local function addActive(a1) -- Line: 53; upvalues: u18 (ref), u17 (val), u19 (ref), RunService (val), step (val)
    if a1.activeIdx then
        return
    end

    u18 = u18 + 1
    u17[u18] = a1
    a1.activeIdx = u18

    if not u19 then
        u19 = RunService.Heartbeat:Connect(step)
    end
end

local function removeActive(a1) -- Line: 63; upvalues: u17 (val), u18 (ref), u19 (ref)
    local activeIdx = a1.activeIdx

    if not activeIdx then
        return
    end

    local v1 = u17[u18]
    u17[activeIdx] = v1
    v1.activeIdx = activeIdx
    u17[u18] = nil
    u18 = u18 - 1
    a1.activeIdx = nil

    if u18 == 0 and u19 then
        u19:Disconnect()

        u19 = nil
    end
end

function v1.register(a1, a2, a3)
    -- Line: 78
    -- upvalues: Workspace (val), LocalPlayer (val), u18 (ref), u17 (val), u19 (ref), RunService (val), step (val)
    local u3 = {rootPart = a2, antennaScript = a1, step = a3}

    local function evaluate()
        -- Line: 88
        -- upvalues: a1 (val), Workspace (upval), a2 (val), LocalPlayer (upval), u3 (val), u18 (upval), u17 (upval)
        -- upvalues: u19 (upval), RunService (upval), step (upval)
        local v1 = a1:IsDescendantOf(Workspace) and (a2:GetAttribute("Owner")) == LocalPlayer.Name

        if v1 then
            if u3.activeIdx then
                return
            end

            u18 = u18 + 1
            u17[u18] = u3
            u3.activeIdx = u18

            if u19 then
                return
            end

            local v2 = step
            u19 = RunService.Heartbeat:Connect(v2)

            return
        end

        local activeIdx = u3.activeIdx

        if not activeIdx then
            return
        end

        local v3 = u17[u18]
        u17[activeIdx] = v3
        v3.activeIdx = activeIdx
        u17[u18] = nil
        u18 = u18 - 1
        u3.activeIdx = nil

        if u18 == 0 and u19 then
            u19:Disconnect()

            u19 = nil
        end
    end

    u3.ownerConn = (a2:GetAttributeChangedSignal("Owner")):Connect(evaluate)
    u3.ancestryConn = a1.AncestryChanged:Connect(evaluate)
    local v1 = a1:IsDescendantOf(Workspace) and (a2:GetAttribute("Owner")) == LocalPlayer.Name

    if v1 then
        if u3.activeIdx then
            return u3
        end

        u18 = u18 + 1
        u17[u18] = u3
        u3.activeIdx = u18

        if u19 then
            return u3
        end

        local v2 = step
        u19 = RunService.Heartbeat:Connect(v2)

        return u3
    end

    local activeIdx = u3.activeIdx

    if not activeIdx then
        return u3
    end

    local v3 = u17[u18]
    u17[activeIdx] = v3
    v3.activeIdx = activeIdx
    u17[u18] = nil
    u18 = u18 - 1
    u3.activeIdx = nil

    if u18 == 0 and u19 then
        u19:Disconnect()

        u19 = nil
    end

    return u3
end

function v1.unregister(a1) -- Line: 106; upvalues: u17 (val), u18 (ref), u19 (ref)
    if not a1 then
        return
    end

    local activeIdx = a1.activeIdx

    if activeIdx then
        local v1 = u17[u18]
        u17[activeIdx] = v1
        v1.activeIdx = activeIdx
        u17[u18] = nil
        u18 = u18 - 1
        a1.activeIdx = nil

        if u18 == 0 and u19 then
            u19:Disconnect()

            u19 = nil
        end
    end

    if a1.ownerConn then
        a1.ownerConn:Disconnect()

        a1.ownerConn = nil
    end

    if a1.ancestryConn then
        a1.ancestryConn:Disconnect()

        a1.ancestryConn = nil
    end
end

return v1