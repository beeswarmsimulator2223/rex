-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu.SelectedCharacterIndicator
-- Decompile time: 3.26 ms

local u0 = {}
u0.__index = u0
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

game:GetService("InsertService")

local CurrentCamera = Workspace.CurrentCamera

local function removeScripts(a1) -- Line: 22
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("LuaSourceContainer") then
            v:Destroy()
        end
    end
end

local function ApplyArrow(a1, a2)
    -- Line: 30
    -- upvalues: CurrentCamera (val), removeScripts (val), TweenService (val), RunService (val)
    local Model = Instance.new("Model")
    Model.Name = "ContextMenuArrow"
    Model.Parent = CurrentCamera
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if Humanoid == nil and (a1:WaitForChild("Humanoid", 15)) == nil then
        return
    end

    local HumanoidRootPart = a1:WaitForChild("HumanoidRootPart")
    local u26 = a2.SelectedCharacterIndicator:Clone()

    removeScripts(u26)

    u26.Anchored = true
    u26.Transparency = 0
    u26.CanCollide = false
    u26.Parent = Model
    local u46 = TweenService:Create(
        u26,
        TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false),
        {Orientation = Vector3.new(0, 360, 180)}
    )

    u46:Play()

    local u51 = false

    local function kill() -- Line: 64; upvalues: u51 (ref), Model (val), u46 (val), RunService (upval)
        if u51 then
            return
        end

        u51 = true
        Model:Destroy()
        u46:Destroy()
        RunService:UnbindFromRenderStep("ContextActionMenuRenderArrow")
    end

    Humanoid.Died:Connect(kill)
    a1.AncestryChanged:Connect(kill)

    RunService:BindToRenderStep(
        "ContextActionMenuRenderArrow",
        Enum.RenderPriority.Camera.Value + 1,
        function() -- Line: 59; upvalues: u26 (val), HumanoidRootPart (val)
            u26.Position = HumanoidRootPart.Position + Vector3.new(0, 5, 0)
        end
    )

    Model.Parent = CurrentCamera

    return kill
end

function u0.ChangeSelectedPlayer(a1, a2, a3) -- Line: 82; upvalues: ApplyArrow (val)
    coroutine.wrap(function() -- Line: 83; upvalues: a1 (val), a2 (val), ApplyArrow (upval), a3 (val)
        if a1.SelectedPlayer then
            a1.SelectedPlayer = nil
            a1.CharacterAddedConn:Disconnect()

            a1.CharacterAddedConn = nil

            if a1.KillOldRenderFunction then
                a1.KillOldRenderFunction()

                a1.KillOldRenderFunction = nil
            end
        end

        if a2 then
            a1.SelectedPlayer = a2
            a1.CharacterAddedConn = a2.CharacterAdded:Connect(function(a1_2)
                -- Line: 96
                -- upvalues: a1 (upval), ApplyArrow (upval), a3 (upval)
                if a1.KillOldRenderFunction then
                    a1.KillOldRenderFunction()
                end

                a1.KillOldRenderFunction = ApplyArrow(a1_2, a3)
            end)

            if a2.Character then
                a1.KillOldRenderFunction = ApplyArrow(a2.Character, a3)
            end
        end
    end)()
end

function u0.new() -- Line: 109; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.KillOldRenderFunction = nil
    v1.SelectedPlayer = nil
    v1.CharacterAddedConn = nil

    return v1
end

return u0.new()