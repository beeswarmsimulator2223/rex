-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["WheelExtra.local 2"]
-- Decompile time: 5.24 ms

local Attribute, MaxActivationDistance, v1, v2
local DailyWheel = workspace:WaitForChild("DailyWheel")
local prompt = DailyWheel:WaitForChild("Wheel"):WaitForChild("prompt")
local CurrentCamera = workspace.CurrentCamera
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v3 = {}
local v4 = {}

for k, v in pairs(DailyWheel:GetDescendants()) do
    if v:IsA("ClickDetector") then
        MaxActivationDistance = v.MaxActivationDistance
        v:SetAttribute("orig", MaxActivationDistance)
        table.insert(v3, v)
    elseif v:IsA("SurfaceGui") and v.Parent.Name == "Display" then
        table.insert(v4, v)
    end
end

local function isconsole() -- Line: 23; upvalues: GuiService (val)
    if _G.PLATFORM then
        return _G.PLATFORM == "console"
    end

    return GuiService:IsTenFootInterface()
end

local u53 = 0
local u54 = nil

local function getremote() -- Line: 34; upvalues: u54 (ref), ReplicatedStorage (val)
    if not u54 or not u54.Parent then
        u54 = ReplicatedStorage:FindFirstChild("WheelSpinRequest")
    end

    return u54
end

local function freecamowns() -- Line: 42; upvalues: ContextActionService (val)
    return ContextActionService:GetAllBoundActionInfo().FC_GpBtn ~= nil
end

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 46
    -- upvalues: ContextActionService (val), prompt (val), CurrentCamera (val), u53 (ref), u54 (ref)
    -- upvalues: ReplicatedStorage (val)
    if a1.KeyCode == Enum.KeyCode.ButtonX then
        local v1 = ContextActionService:GetAllBoundActionInfo().FC_GpBtn ~= nil

        if not v1 then
            local Value = prompt.Value

            if not Value
                or Value.MaxActivationDistance
                    < (Value.Parent.Position - CurrentCamera.CFrame.Position).Magnitude
                or os.clock() - u53 < 0.3 then
                return
            end

            if not u54 or not u54.Parent then
                u54 = ReplicatedStorage:FindFirstChild("WheelSpinRequest")
            end

            v1 = u54

            if not v1 then
                return
            end

            u53 = os.clock()
            v1:FireServer()
        end
    end
end)

while task.wait(1) do
    for k2, i in pairs(v3) do
        v2 = math.abs((i.Parent.Position - CurrentCamera.CFrame.Position).Magnitude)
        Attribute = if not (i:GetAttribute("orig") < v2) then i:GetAttribute("orig") else 0
        i.MaxActivationDistance = Attribute
    end

    for k3, j in pairs(v4) do
        v1 = (math.abs((j.Parent.Position - CurrentCamera.CFrame.Position).Magnitude))
            <= 70
        j.AlwaysOnTop = v1
    end

    if prompt.Value then
        prompt.Value.Enabled = if not _G.PLATFORM then
            GuiService:IsTenFootInterface()
        else
            _G.PLATFORM == "console"
    end
end