-- Script path: game:GetService("StarterGui").GameGui.timers.timers
-- Decompile time: 15.09 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("RunService")

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer.PlayerGui
local Intermission = ReplicatedStorage:WaitForChild("Intermission")
local PreMatchTimer = ReplicatedStorage:WaitForChild("PreMatchTimer")
local upd_timer = ReplicatedStorage:WaitForChild("upd_timer")
local cancel_timer = ReplicatedStorage:WaitForChild("cancel_timer")
local Parent = script.Parent
local template = Parent:WaitForChild("template")
local u52 = PlayerGui:WaitForChild("GameGui"):WaitForChild("skip")
template.Visible = false
local u58 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u59 = {}
local u60 = false
local u61 = false

cancel_timer.OnClientEvent:Connect(function(a1) -- Line: 38; upvalues: u59 (val)
    local v1 = a1:sub(1, 5)

    if u59[v1] and u59[v1].reset then
        u59[v1].reset()
    end
end)

upd_timer.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 46
    -- upvalues: u59 (val), template (val), u60 (ref), u52 (val), Players (val), LocalPlayer (val), Intermission (val)
    -- upvalues: PreMatchTimer (val), TweenService (val), u58 (val), Parent (val)
    local u7 = a2:sub(1, 5)

    if not u59[u7] then
        local reset
        u59[u7] = {conns = {}}
        local u13 = nil
        local u17 = template:Clone()
        u17.Name = "timer"
        u17.BackgroundColor3 = a3
        u17.str.Text = a2
        u17.time.Text = a1
        local u22 = tick()
        local u23 = false
        u60 = false
        u52.Visible = false

        task.delay(
            1,
            function() -- Line: 69; upvalues: a2 (val), u60 (upval), Players (upval), u52 (upval)
                if a2:find("wave begins") then
                    u60 = true
                    local v1 = #Players:GetPlayers()
                    u52.frame.str.Text = ("Vote to Skip [0/%*]"):format(v1 > 2 and v1 - 1 or v1)
                    u52.Visible = true
                end
            end
        )

        function reset() -- Line: 80; upvalues: u17 (ref), u22 (ref), u59 (upval), u7 (val), reset (ref)
            u17:Destroy()

            u17 = nil
            u22 = nil

            for k, v in pairs(u59[u7].conns) do
                if typeof(v) == "thread" then
                    pcall(function() -- Line: 88; upvalues: v (val)
                        task.cancel(v)
                    end)
                elseif typeof(v) == "RBXScriptConnection" then
                    v:Disconnect()
                end
            end

            reset = nil
            u59[u7] = nil
        end

        local v1 = task.spawn(function()
            -- Line: 101
            -- upvalues: u23 (ref), LocalPlayer (upval), reset (ref), Intermission (upval), PreMatchTimer (upval)
            -- upvalues: u13 (ref), a1 (val), u22 (ref), u17 (ref), u60 (upval), u52 (upval), a2 (val)
            -- upvalues: TweenService (upval), u58 (upval)
            local v1

            while task.wait() do
                u23 = workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))

                if reset then
                    if not Intermission.Value and not PreMatchTimer.Value then
                        if u13 and not (1 <= tick() - u13) then
                            continue
                        end

                        u13 = tick()
                        v1 = math.floor(a1 - ((tick()) - u22))
                        u17.time.TextColor3 = Color3.fromRGB(255, 255, 255)
                        u17.time.Text = ("%*"):format((math.clamp(v1, 0, (1 / 0))))

                        if v1 <= 3 then
                            u60 = false
                            u52.Visible = false
                        end

                        if a2:find("Defend the point") then
                            _G.current_timer = v1
                            workspace:SetAttribute("current_timer", v1)
                        end

                        if v1 <= 10 then
                            TweenService:Create(
                                u17.time,
                                u58,
                                {TextColor3 = Color3.fromRGB(255, 0, 0)}
                            ):Play()
                        end

                        if reset and v1 <= 0 then
                            reset()
                            break
                        end

                        continue
                    end

                    reset()
                    break
                end

                if u13 and not (1 <= tick() - u13) then
                    continue
                end

                u13 = tick()
                v1 = math.floor(a1 - ((tick()) - u22))
                u17.time.TextColor3 = Color3.fromRGB(255, 255, 255)
                u17.time.Text = ("%*"):format((math.clamp(v1, 0, (1 / 0))))

                if v1 <= 3 then
                    u60 = false
                    u52.Visible = false
                end

                if a2:find("Defend the point") then
                    _G.current_timer = v1
                    workspace:SetAttribute("current_timer", v1)
                end

                if v1 <= 10 then
                    TweenService:Create(
                        u17.time,
                        u58,
                        {TextColor3 = Color3.fromRGB(255, 0, 0)}
                    ):Play()
                end

                if reset and v1 <= 0 then
                    reset()
                    break
                end
            end

            if reset then
                if Intermission.Value or PreMatchTimer.Value then
                    reset()
                end
            end
        end)

        table.insert(u59[u7].conns, v1)

        u17.Visible = true
        u17.Parent = Parent
        u59[u7].frame = u17
        u59[u7].reset = reset
    end
end)

local function voteskip()
    -- Line: 158
    -- upvalues: u60 (ref), u61 (ref), u52 (val), ReplicatedStorage (val), Players (val)
    if u60 and not u61 then
        local v1
        u61 = true

        u52.select:Play()

        _, v1 = ReplicatedStorage:WaitForChild("skipcurrent"):InvokeServer()
        local v2 = #Players:GetPlayers()
        u52.frame.str.Text = ("Vote to Skip [%*/%*]"):format(v1 or 0, v2 > 2 and v2 - 1 or v2)

        task.wait(0.4)

        u61 = false
    end
end

u52.Activated:Connect(voteskip)

_G.voteskip = voteskip
;(ReplicatedStorage:WaitForChild("onskip")).OnClientEvent:Connect(function(a1, a2)
    -- Line: 180
    -- upvalues: Players (val), u52 (val), u60 (ref)
    local v1 = #Players:GetPlayers()
    u52.frame.str.Text = ("Vote to Skip [%*/%*]"):format(a1 or 0, v1 > 2 and v1 - 1 or v1)

    if a2 then
        task.delay(
            1,
            function() -- Line: 186; upvalues: u60 (upval), u52 (upval)
                u60 = false
                u52.Visible = false
            end
        )
    end
end)

;(workspace:GetAttributeChangedSignal("gamemode")):Connect(function() -- Line: 193; upvalues: u59 (val)
    for k, v in pairs(u59) do
        if v.frame then
            v.frame.Visible = false
        end
    end
end)