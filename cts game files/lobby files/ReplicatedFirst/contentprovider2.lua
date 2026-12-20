-- Script path: game:GetService("ReplicatedFirst").contentprovider2
-- Decompile time: 10.66 ms

local RunService = game:GetService("RunService")
game:GetService("UserInputService")

local TweenService = game:GetService("TweenService")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local u21 = os.clock()
local LocalPlayer = game:GetService("Players").LocalPlayer
local u32 = LocalPlayer:WaitForChild("PlayerGui")
local hints = require(script.hints)
local LoadingGui = ReplicatedFirst.LoadingGui
LoadingGui.Background.GamepadIcon.Visible = false
LoadingGui.Parent = u32

ReplicatedFirst:RemoveDefaultLoadingScreen()

LoadingGui.Enabled = true
local Background = LoadingGui.Background
local u46 = false
local u51 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

local function fadeOutGui() -- Line: 25; upvalues: LoadingGui (val), TweenService (val), u51 (val)
    local _next = next
    local Descendants, Descendants_2 = LoadingGui:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("ImageLabel") then
            TweenService:Create(
                v,
                u51,
                {BackgroundTransparency = 1, ImageTransparency = 1}
            ):Play()
        elseif v:IsA("Frame") then
            TweenService:Create(
                v,
                u51,
                {BackgroundTransparency = 1}
            ):Play()
        elseif v:IsA("TextLabel") or v:IsA("TextButton") then
            TweenService:Create(
                v,
                u51,
                {BackgroundTransparency = 1, TextTransparency = 1, TextStrokeTransparency = 1}
            ):Play()
        elseif v:IsA("CanvasGroup") then
            TweenService:Create(
                v,
                u51,
                {GroupTransparency = 1}
            ):Play()
        elseif v:IsA("UIStroke") then
            TweenService:Create(
                v,
                u51,
                {Transparency = 1}
            ):Play()
        end
    end
end

local function destroyGui() -- Line: 41; upvalues: u32 (val)
    task.wait(1)

    if u32:FindFirstChild("LoadingGui") then
        u32.LoadingGui:Destroy()
    end
end

local function finishLoading() -- Line: 48; upvalues: u46 (ref), RunService (val), u32 (val), fadeOutGui (val)
    if u46 then
        return
    end

    u46 = true
    _G._loaded = true

    RunService:UnbindFromRenderStep("introdetail")

    if u32:FindFirstChild("LoadingGui") then
        task.wait(0.5)
        fadeOutGui()
        task.wait(1)

        if u32:FindFirstChild("LoadingGui") then
            u32.LoadingGui:Destroy()
        end
    end
end

Background.Loading.Text = "Loading..."

if Background:FindFirstChild("Bar") and Background.Bar:FindFirstChild("ProgressCont") then
    Background.Bar.ProgressCont.Visible = false
end

task.delay(
    20,
    function() -- Line: 68; upvalues: u46 (ref), RunService (val), u32 (val), fadeOutGui (val)
        if not _G._loaded then
            warn("[loading] watchdog: forcing finish after 20s")

            if u46 then
                return
            end

            u46 = true
            _G._loaded = true

            RunService:UnbindFromRenderStep("introdetail")

            if u32:FindFirstChild("LoadingGui") then
                task.wait(0.5)
                fadeOutGui()
                task.wait(1)

                if u32:FindFirstChild("LoadingGui") then
                    u32.LoadingGui:Destroy()
                end
            end
        end
    end
)

task.defer(function() -- Line: 75; upvalues: Background (val), hints (val), u32 (val), TweenService (val)
    local v1
    local Hints = Background.Hints
    local v2 = table.clone(hints)

    while u32:FindFirstChild("LoadingGui") do
        v1 = table.remove(v2, (math.random(1, #v2)))

        if #v2 == 0 then
            v2 = table.clone(hints)
        end

        TweenService:Create(
            Hints,
            TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
            {TextTransparency = 0.1, TextStrokeTransparency = 0.5}
        ):Play()

        task.wait(4)

        if not u32:FindFirstChild("LoadingGui") then
            break
        end

        TweenService:Create(
            Hints,
            TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
            {TextTransparency = 1, TextStrokeTransparency = 1}
        ):Play()

        task.wait(0.5)

        if not u32:FindFirstChild("LoadingGui") then
            break
        end

        Hints.Text = v1
    end
end)

task.defer(function() -- Line: 99; upvalues: Background (val), u32 (val), TweenService (val)
    local v1, v2, v3
    local BGS = Background.BGS
    local v4 = Random.new()
    local v5 = {}

    for k, v in pairs(BGS:GetChildren()) do
        if tonumber(v.Name) then
            table.insert(v5, (tonumber(v.Name)))
        end
    end

    local v6 = 0

    while u32:FindFirstChild("LoadingGui") do
        task.wait(4)

        if not u32:FindFirstChild("LoadingGui") then
            break
        end

        v2 = {}

        for i, i2 in ipairs(v5) do
            if i2 ~= v6 then
                table.insert(v2, i2)
            end
        end

        v3 = #v2 > 0 and v2[v4:NextInteger(1, #v2)] or v5[1] or 0
        v6 = v3

        if v3 == 0 then
            TweenService:Create(
                Background.BG,
                TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {ImageTransparency = 0}
            ):Play()

            for k3, k4 in pairs(BGS:GetChildren()) do
                v1 = TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                TweenService:Create(
                    k4,
                    v1,
                    {ImageTransparency = 1}
                ):Play()
            end
        elseif not BGS:FindFirstChild((tostring(v3))) then
            warn("Couldn't find background image: " .. tostring(v3))
        else
            TweenService:Create(
                Background.BG,
                TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {ImageTransparency = 1}
            ):Play()

            for k2, j in pairs(BGS:GetChildren()) do
                v2 = if j.Name ~= tostring(v3) then 1 else 0
                v1 = TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)

                TweenService:Create(
                    j,
                    v1,
                    {ImageTransparency = v2}
                ):Play()
            end
        end
    end
end)

local u94 = if LocalPlayer:GetAttribute("zonky") then 0 else if not RunService:IsStudio() then 1 else 0

local function startLoading()
    -- Line: 147
    -- upvalues: u94 (val), u21 (val), u46 (ref), RunService (val), u32 (val), fadeOutGui (val)
    local v1 = u94 - (os.clock() - u21)

    if v1 > 0 then
        task.wait(v1)
    end

    if u46 then
        return
    end

    u46 = true
    _G._loaded = true

    RunService:UnbindFromRenderStep("introdetail")

    if u32:FindFirstChild("LoadingGui") then
        task.wait(0.5)
        fadeOutGui()
        task.wait(1)

        if u32:FindFirstChild("LoadingGui") then
            u32.LoadingGui:Destroy()
        end
    end
end

if not game:IsLoaded() then
    game.Loaded:Once(startLoading)
else
    task.spawn(startLoading)
end