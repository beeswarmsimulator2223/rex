-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["timetrialclient.local 2"]
-- Decompile time: 19.90 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local testdrive = LocalPlayer.PlayerGui:WaitForChild("testdrive")
local v1 = testdrive:WaitForChild("Stats")
local timetrial = v1:WaitForChild("timetrial")
local testdrive_2 = v1:WaitForChild("testdrive")
local u43 = testdrive:WaitForChild("timetrial")
local countdown = u43:WaitForChild("countdown")
local u52 = TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u57 = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u62 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u67 = countdown:WaitForChild("txt")
local UIShadow = (countdown:WaitForChild("Frame")):WaitForChild("UIShadow")
local u80 = u43:WaitForChild("timer")
local pb = u43:WaitForChild("pb")
local u91 = ColorSequence.new(Color3.fromRGB(92, 222, 85))
local u98 = ColorSequence.new(Color3.fromRGB(167, 199, 147))
local u101 = NumberSequence.new(0)
local u104 = NumberSequence.new(0.5)
local u107 = NumberSequence.new(1)
local u108 = {}
local u109 = 0
local u110 = 2
local u111 = false
local u112 = 0
local u113 = nil
local u114 = false
local u115 = 0

local function setTimerText(a1) -- Line: 47; upvalues: u80 (val)
    if u80 then
        u80.Text = a1
    end
end

local function formatTime(a1) -- Line: 53
    return string.format("%02d:%02d", math.floor(a1), (math.floor(a1 % 1 * 100)))
end

local function getBeam(a1) -- Line: 57
    return a1 and a1:FindFirstChildWhichIsA("Beam", true)
end

local function getCheckpointPart(a1) -- Line: 61
    return a1 and (a1.PrimaryPart or a1:FindFirstChild("checkpoint", true))
end

local function setBeam(a1, a2, a3) -- Line: 65
    if not a1 then
        return
    end

    if a2 then
        a1.Color = a2
    end

    if a3 then
        a1.Transparency = a3
    end
end

local function updateBeams()
    -- Line: 77
    -- upvalues: u108 (val), u111 (ref), u91 (val), u101 (val), u104 (val), u107 (val), u110 (ref), u98 (val)
    local Beam, v1, v2

    for k, v in pairs(u108) do
        Beam = v and v:FindFirstChildWhichIsA("Beam", true)

        if Beam then
            if k == 1 then
                v1 = u111 and u91 or nil
                v2 = u111 and u101 or u104

                if Beam then
                    if v1 then
                        Beam.Color = v1
                    end

                    if v2 then
                        Beam.Transparency = v2
                    end
                end
            elseif not u111 then
                if k == u110 then
                    v2 = u101

                    if Beam then
                        if u91 then
                            Beam.Color = u91
                        end

                        if v2 then
                            Beam.Transparency = v2
                        end
                    end
                elseif u110 < k then
                    v2 = u101

                    if Beam then
                        if u98 then
                            Beam.Color = u98
                        end

                        if v2 then
                            Beam.Transparency = v2
                        end
                    end
                elseif Beam and u107 then
                    Beam.Transparency = u107
                end
            elseif Beam and u107 then
                Beam.Transparency = u107
            end
        end
    end
end

local function getChassis() -- Line: 97; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    return Vehicles and Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
end

local function reachedTarget() -- Line: 102; upvalues: u111 (ref), u108 (val), u110 (ref), LocalPlayer (val)
    local v1 = u111 and u108[1] or u108[u110]
    local PrimaryPart = v1 and (v1.PrimaryPart or v1:FindFirstChild("checkpoint", true))
    local Vehicles = workspace:FindFirstChild("Vehicles")
    v1 = Vehicles and Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)

    if PrimaryPart and v1 then
        local v2 = PrimaryPart.Size.Magnitude / 2 + 6
        return (v1:GetPivot().Position - PrimaryPart.Position).Magnitude <= v2
    end

    return false
end

local function showPersonalBest(a1, a2) -- Line: 115; upvalues: pb (val), formatTime (val)
    pb.Text = string.format(("<i><font color=\"rgb(%*)\">%*PERSONAL BEST:</font></i> %%s"):format(if not a2 then "217, 133, 180" else "255,82,148", if not a2 then "" else "NEW "), formatTime(a1))
    pb.Visible = true
end

local function complete()
    -- Line: 121
    -- upvalues: u114 (ref), u112 (ref), u80 (val), u115 (ref), ReplicatedStorage (val), pb (val), formatTime (val)
    if not u114 then
        return
    end

    local u4 = tick() - u112
    local v1 = string.format("%02d:%02d", math.floor(u4), (math.floor(u4 % 1 * 100)))

    if u80 then
        u80.Text = v1
    end

    _G.stoptimetrial(true)

    local u21 = u115
    task.spawn(function()
        -- Line: 131
        -- upvalues: ReplicatedStorage (upval), u4 (val), u115 (upval), u21 (val), pb (upval), formatTime (upval)
        local v1 = ReplicatedStorage:WaitForChild("getbesttime"):InvokeServer()
        local v2 = true

        if typeof(v1) == "number" then
            v2 = true

            if not (v1 <= 0) then
                v2 = u4 < v1
            end
        end

        ;(ReplicatedStorage:WaitForChild("endtimetrial")):FireServer(u4)

        if v2 then
            ReplicatedStorage.confetti:Fire()
        end

        if u115 == u21 then
            pb.Text = string.format(("<i><font color=\"rgb(%*)\">%*PERSONAL BEST:</font></i> %%s"):format(if not v2 then "217, 133, 180" else "255,82,148", if not v2 then "" else "NEW "), formatTime(v2 and u4 or v1))
            pb.Visible = true
        end
    end)
end

local __G = _G

function __G.starttimetrial()
    -- Line: 149
    -- upvalues: u67 (val), u115 (ref), u110 (ref), u111 (ref), updateBeams (val), testdrive_2 (val), u43 (val)
    -- upvalues: u80 (val), pb (val), u108 (val), u109 (ref), u112 (ref), u114 (ref), u80 (val), u113 (ref)
    -- upvalues: RunService (val), reachedTarget (val), complete (val)
    local Attribute
    u67.Visible = false
    u115 = u115 + 1
    u110 = 2
    u111 = false

    updateBeams()

    local timetrialassets = workspace:WaitForChild("timetrialassets", 10)

    if not timetrialassets then
        return
    end

    testdrive_2.Visible = false
    u43.Visible = true
    u80.Visible = true
    pb.Visible = false

    table.clear(u108)

    u109 = 0

    for i, v in ipairs(timetrialassets:GetChildren()) do
        Attribute = v:GetAttribute("order")

        if typeof(Attribute) == "number" then
            u108[Attribute] = v
            u109 = math.max(u109, Attribute)
        end
    end

    u110 = 2
    u111 = false
    u112 = tick()
    u114 = true

    updateBeams()

    local v1 = string.format("%02d:%02d", 0, 0)

    if u80 then
        u80.Text = v1
    end

    if u113 then
        u113:Disconnect()
    end

    u113 = RunService.Heartbeat:Connect(function()
        -- Line: 192
        -- upvalues: u114 (upval), u112 (upval), u80 (upval), reachedTarget (upval), u111 (upval), complete (upval)
        -- upvalues: u110 (upval), u109 (upval), updateBeams (upval)
        if not u114 then
            return
        end

        local v1 = tick() - u112
        local v2 = string.format("%02d:%02d", math.floor(v1), (math.floor(v1 % 1 * 100)))

        if u80 then
            u80.Text = v2
        end

        if reachedTarget() then
            if u111 then
                complete()
                return
            end

            if u109 <= u110 then
                u111 = true
                updateBeams()

                return
            end

            u110 = u110 + 1
            updateBeams()
        end
    end)
end

local __G_2 = _G

function __G_2.stoptimetrial(a1, a2)
    -- Line: 211
    -- upvalues: u114 (ref), u113 (ref), u115 (ref), u80 (val), pb (val), timetrial (val), testdrive (val)
    local v1 = u114
    u114 = false

    if u113 then
        u113:Disconnect()

        u113 = nil
    end

    workspace:SetAttribute("timetrialactive", false)

    u115 = u115 + 1
    local u18 = u115

    if a2 then
        u80.Visible = false
        pb.Visible = false
    end

    if not a1 then
        u80.Visible = false
        pb.Visible = false
    else
        task.delay(
            10,
            function() -- Line: 230; upvalues: u115 (upval), u18 (val), u80 (upval), pb (upval)
                if u115 ~= u18 then
                    return
                end

                u80.Visible = false
                pb.Visible = false
            end
        )
    end

    timetrial.Visible = false

    if not a1 and v1 then
        testdrive.disqualified:Play()
        return
    end

    if v1 then
        testdrive.finished:Play()
    end
end

function hide() -- Line: 252; upvalues: UIShadow (val), u67 (val)
    UIShadow.Transparency = 1
    u67.TextTransparency = 1
    u67.UIStroke.Transparency = 1
end

function startcountdown()
    -- Line: 258
    -- upvalues: ReplicatedStorage (val), pb (val), formatTime (val), u67 (val), testdrive (val), TweenService (val)
    -- upvalues: u62 (val), UIShadow (val), u52 (val), testdrive_2 (val), timetrial (val), u57 (val)
    local v1 = ReplicatedStorage:WaitForChild("getbesttime"):InvokeServer()

    if v1 and v1 > 5 then
        pb.Text = string.format("<i><font color=\"rgb(217, 133, 180)\">PERSONAL BEST:</font></i> %s", formatTime(v1))
        pb.Visible = true
    end

    for i = 1, 3 do
        task.spawn(function()
            -- Line: 266
            -- upvalues: u67 (upval), i (val), testdrive (upval), TweenService (upval), u62 (upval), UIShadow (upval)
            -- upvalues: u52 (upval)
            u67.Visible = true
            u67.Text = ("%*"):format(4 - i)

            testdrive.beep:Play()

            TweenService:Create(
                u67,
                u62,
                {TextTransparency = 0.1}
            ):Play()

            TweenService:Create(
                UIShadow,
                u62,
                {Transparency = 0.68}
            ):Play()

            TweenService:Create(
                u67.UIStroke,
                u62,
                {Transparency = 0.1}
            ):Play()

            task.wait(1 - u52.Time * 0.98)

            TweenService:Create(
                u67,
                u52,
                {TextTransparency = 1}
            ):Play()

            TweenService:Create(
                UIShadow,
                u52,
                {Transparency = 1}
            ):Play()

            TweenService:Create(
                u67.UIStroke,
                u52,
                {Transparency = 1}
            ):Play()
        end)

        task.wait(1)
    end

    u67.Text = "GO!!!"
    testdrive.start:Play()

    TweenService:Create(
        u67,
        u62,
        {TextTransparency = 0.1}
    ):Play()

    TweenService:Create(
        UIShadow,
        u62,
        {Transparency = 0.68}
    ):Play()

    TweenService:Create(
        u67.UIStroke,
        u62,
        {Transparency = 0.1}
    ):Play()

    _G.starttimetrial()

    testdrive_2.Visible = true
    timetrial.Visible = true

    task.wait(2)

    TweenService:Create(
        u67,
        u57,
        {TextTransparency = 1}
    ):Play()

    TweenService:Create(
        UIShadow,
        u57,
        {Transparency = 1}
    ):Play()

    TweenService:Create(
        u67.UIStroke,
        u57,
        {Transparency = 1}
    ):Play()

    u67.Visible = false
    UIShadow.Enabled = false
end

function countdownphase()
    -- Line: 308
    -- upvalues: u43 (val), u67 (val), UIShadow (val), timetrial (val), testdrive_2 (val)
    u43.Visible = true
    u67.Visible = true
    UIShadow.Enabled = true
    timetrial.Visible = false
    testdrive_2.Visible = false

    if shared.lookForwardCam then
        shared.lookForwardCam()
    end

    hide()
    startcountdown()
end

function start() -- Line: 324
    if game.ReplicatedStorage.timetrial:InvokeServer() then
        if shared.lookForwardCam then
            shared.lookForwardCam()
        end

        task.wait(0.5)
        countdownphase()
    end
end

_G.timetrialext = start