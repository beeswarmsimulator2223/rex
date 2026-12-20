-- Script path: game:GetService("StarterGui").GameGui.hudlayout
-- Decompile time: 12.95 ms

local v1, v2, v3
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local u139 = Players.LocalPlayer:WaitForChild("PlayerGui")
local Parent = script.Parent
local u145 = {"spawn", "gameplay"}
local v4 = {"Caps", "progress", "extra", "timers", "modifiers", "skip"}
local CurrentCamera = workspace.CurrentCamera
local u149 = {}
local u135 = {}
local progress = Parent:WaitForChild("progress")
local u153 = nil

for k, v in pairs(v4) do
    v3 = Parent:FindFirstChild(v)

    if v3 and v3:IsA("GuiObject") then
        u149[v3] = v3.Position
        u135[v3] = not (v == "skip") and v3.Size or nil
    end
end

function bottom(a1) -- Line: 30
    return a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
end

function shown(a1) -- Line: 34
    return a1 and a1:IsA("GuiObject") and a1.Visible and 0 < a1.AbsoluteSize.Y
end

function centerbottom(a1) -- Line: 38
    local v1 = nil

    for k, v in pairs({a1:FindFirstChild("points"), (a1:FindFirstChild("timer", true))}) do
        if shown(v) then
            v1 = math.max(v1 or (-1 / 0), (bottom(v)))
        end
    end

    return v1 or bottom(a1)
end

function spawnbottom(a1, a2, a3) -- Line: 51
    local v1, v2
    local u89 = nil

    local function take(a1) -- Line: 54; upvalues: a3 (val), a2 (val), u89 (ref)
        if shown(a1)
            and a1.AbsolutePosition.X < a3
            and a2 < a1.AbsolutePosition.X + a1.AbsoluteSize.X then
            local v1 = bottom(a1)
            u89 = math.max(u89 or (-1 / 0), v1)
        end
    end

    local points = a1:FindFirstChild("points")

    if shown(points)
        and points.AbsolutePosition.X < a3
        and a2 < points.AbsolutePosition.X + points.AbsoluteSize.X then
        local v3 = bottom(points)
        u89 = math.max(u89 or (-1 / 0), v3)
    end

    for k, v in pairs({"left", "mid", "right"}) do
        v1 = a1:FindFirstChild(v)

        if shown(v1) then
            for k2, i in pairs(v1:GetChildren()) do
                if shown(i)
                    and i.AbsolutePosition.X < a3
                    and a2 < i.AbsolutePosition.X + i.AbsoluteSize.X then
                    v2 = bottom(i)
                    u89 = math.max(u89 or (-1 / 0), v2)
                end
            end
        end
    end

    return u89
end

function barbottom(a1, a2) -- Line: 75; upvalues: u145 (val), u139 (val)
    local Enabled, v1

    for k, v in pairs(u145) do
        v1 = u139:FindFirstChild(v)
        Enabled = v1 and v1:IsA("ScreenGui") and v1.Enabled and v1:FindFirstChild("top")

        if Enabled and Enabled:IsA("GuiObject") and Enabled.Visible then
            if v == "gameplay" then
                return centerbottom(Enabled)
            end

            return (spawnbottom(Enabled, v2, v3)), true
        end
    end
end

function userscale() -- Line: 91
    local v1 = tonumber(shared.WavePanelScale)
    return v1 and math.clamp(v1, 0.5, 2) or 1
end

function apply() -- Line: 97; upvalues: Parent (val), u135 (val), progress (val), u149 (val), u153 (ref)
    local new, new_2, v1, v2, v3
    local Y = Parent.AbsoluteSize.Y

    if Y <= 0 then
        return
    end

    local v4 = userscale()
    local v5 = v4
        * math.max(1, 20 / (math.max(u135[progress].Y.Scale * Y, 1)))
    local X = Parent.AbsoluteSize.X
    local v6 = u135[progress].X.Scale * X * v4 * 0.5
    local v7, v8 = barbottom(Parent.AbsolutePosition.X + X * 0.5 - v6, Parent.AbsolutePosition.X + X * 0.5 + v6)
    v6 = 0

    if v7 then
        local v9 = Parent:FindFirstChildOfClass("UIPadding")
        local v10 = v9 and v9.PaddingTop.Scale * Y + v9.PaddingTop.Offset or 0
        local v11 = v9 and v9.PaddingBottom.Scale * Y + v9.PaddingBottom.Offset or 0
        v9 = Y - v10 - v11
        v11 = Parent.AbsolutePosition.Y + v10 + u149[progress].Y.Scale * v9
        v6 = math.max(0, (math.round(v7 + (if not v8 then math.max(6, 0.02 * v9) else 4) - v11)))
    end

    v8 = ("%*|%*|%*"):format(v6, v4, v5)

    if v8 == u153 then
        return
    end

    u153 = v8
    local Scale = u149[progress].Y.Scale

    for k, v in pairs(u149) do
        if k.Parent then
            new = UDim2.new
            v1 = 0.5 + (v.X.Scale - 0.5) * v4
            v2 = v.X.Offset * v4
            v3 = Scale + (v.Y.Scale - Scale) * v5
            k.Position = new(v1, v2, v3, v.Y.Offset + v6)
            v7 = u135[k]

            if v7 then
                new_2 = UDim2.new
                v1 = v7.X.Scale * v4
                v2 = v7.X.Offset * v4
                v3 = v7.Y.Scale * v5
                k.Size = new_2(v1, v2, v3, v7.Y.Offset * v5)
            end
        end
    end
end

function watch(a1) -- Line: 141
    (a1:GetPropertyChangedSignal("Enabled")):Connect(apply)

    local top = a1:FindFirstChild("top")

    if top then
        (top:GetPropertyChangedSignal("AbsoluteSize")):Connect(apply)
        ;(top:GetPropertyChangedSignal("Visible")):Connect(apply)
    end

    apply()
end

for k2, i in pairs(u145) do
    v4 = u139:FindFirstChild(i)

    if v4 then
        watch(v4)
    end
end

u139.ChildAdded:Connect(function(a1) -- Line: 160; upvalues: u145 (val)
    if a1:IsA("ScreenGui") and table.find(u145, a1.Name) then
        task.defer(watch, a1)
    end
end)

;(CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(apply)
;(Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(apply)

local u101 = 0
RunService.Heartbeat:Connect(function(a1) -- Line: 172; upvalues: u101 (ref)
    u101 = u101 + a1

    if u101 >= 0.5 then
        u101 = 0
        apply()
    end
end)

apply()

shared.refreshWavePanelScale = apply