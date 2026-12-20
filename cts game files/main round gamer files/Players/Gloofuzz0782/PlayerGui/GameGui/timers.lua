-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.timers.timers
-- Decompile time: 3.74 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("RunService")

local TweenService = game:GetService("TweenService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local u25 = ReplicatedStorage:WaitForChild("Intermission")
local PreMatchTimer = ReplicatedStorage:WaitForChild("PreMatchTimer")
local upd_timer = ReplicatedStorage:WaitForChild("upd_timer")
local Parent = script.Parent
local template = Parent:WaitForChild("template")
local u44 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u45 = {}

upd_timer.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 20
    -- upvalues: u45 (val), template (val), LocalPlayer (val), u25 (val), PreMatchTimer (val), TweenService (val)
    -- upvalues: u44 (val), Parent (val)
    local u7 = a2:sub(1, 5)

    if not u45[u7] then
        local reset
        u45[u7] = {conns = {}}
        local u13 = nil
        local u17 = template:Clone()
        u17.Name = "timer"
        u17.BackgroundColor3 = a3
        u17.str.Text = a2
        u17.time.Text = a1
        local u22 = tick()
        local u23 = false

        function reset() -- Line: 40; upvalues: u17 (ref), u22 (ref), u45 (upval), u7 (val), reset (ref)
            u17:Destroy()

            u17 = nil
            u22 = nil

            for k, v in pairs(u45[u7].conns) do
                if typeof(v) == "thread" then
                    pcall(function() -- Line: 48; upvalues: v (val)
                        task.cancel(v)
                    end)
                elseif typeof(v) == "RBXScriptConnection" then
                    v:Disconnect()
                end
            end

            reset = nil
            u45[u7] = nil
        end

        local v1 = task.spawn(function()
            -- Line: 61
            -- upvalues: u23 (ref), LocalPlayer (upval), u17 (ref), u25 (upval), PreMatchTimer (upval), reset (ref)
            -- upvalues: u13 (ref), a1 (val), u22 (ref), TweenService (upval), u44 (upval)
            local v1, v2

            while task.wait(0.25) do
                u23 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))
                u17.BackgroundTransparency = if u23 then 0.2 else 0.5
                v2 = if u23 then 0.05 else 0.5
                u17.str.TextTransparency = v2
                v2 = if u23 then 0.05 else 0.5
                u17.time.TextTransparency = v2

                if not u25.Value and not PreMatchTimer.Value then
                    if u13 and not (1 <= tick() - u13) then
                        continue
                    end

                    u13 = tick()
                    v1 = math.floor(a1 - ((tick()) - u22))
                    u17.time.TextColor3 = Color3.fromRGB(255, 255, 255)
                    u17.time.Text = ("%*"):format((math.clamp(v1, 0, (1 / 0))))

                    if v1 <= 10 then
                        TweenService:Create(
                            u17.time,
                            u44,
                            {TextColor3 = Color3.fromRGB(255, 0, 0)}
                        ):Play()
                    end

                    if not (v1 < 0) then
                        continue
                    end

                    reset()
                    break
                end

                reset()
                break
            end

            if u25.Value or PreMatchTimer.Value then
                reset()
            end
        end)

        table.insert(u45[u7].conns, v1)

        u17.Visible = true
        u17.Parent = Parent
        u45[u7].frame = u17
    end
end)

;(workspace:GetAttributeChangedSignal("gamemode")):Connect(function() -- Line: 111; upvalues: u45 (val)
    for k, v in pairs(u45) do
        if v.frame then
            v.frame.Visible = false
        end
    end
end)