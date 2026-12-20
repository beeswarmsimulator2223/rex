-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Features.EnableSafetyBubbleDummy
-- Decompile time: 3.25 ms

local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CorePackages = game:GetService("CorePackages")
local Workspace = game:GetService("Workspace")
local GenerateDummy = require(script.Parent.Parent.Utility.GenerateDummy)
local CurrentCamera = workspace.CurrentCamera
local FIntSafetyBubbleRadius = (require(CorePackages.Workspace.Packages.VrCommon)).FIntSafetyBubbleRadius
local u47 = require(CorePackages.Workspace.Packages.VrCommon).FIntSafetyBubbleTransparencyPercent
    * 0.01
local u48 = true
local u53 = math.max(FIntSafetyBubbleRadius * CurrentCamera.HeadScale, 0.1)
local u54 = nil

function initDummy() -- Line: 22; upvalues: u54 (ref), GenerateDummy (val), Workspace (val)
    u54 = GenerateDummy(Vector3.new(0, 8.800000190734863, -50.5), (Vector3.new(0, 180, 0)))
    u54.Parent = Workspace
end

local function calculateTransparency(a1, a2)
    -- Line: 27
    -- upvalues: VRService (val), CurrentCamera (val), u54 (ref), u53 (val), u47 (val)
    if not a2 then
        return 0
    end

    local Magnitude = ((CurrentCamera.CFrame * (VRService:GetUserCFrame(Enum.UserCFrame.Head))).Position - u54.HumanoidRootPart.Position).Magnitude
    local v1 = u53 * 0.75

    return (math.clamp(if not (Magnitude < v1) then (1 - (Magnitude - v1) / (u53 - v1)) * u47 else u47, 0, 1))
end

function EnableSafetyBubbleDummy()
    -- Line: 50
    -- upvalues: u54 (ref), UserGameSettings (val), u48 (ref), calculateTransparency (val), RunService (val)
    initDummy()

    RunService.Stepped:Connect(function()
        -- Line: 53
        -- upvalues: u54 (upval), UserGameSettings (upval), u48 (upval), calculateTransparency (upval)
        local v1, v2
        local Children = u54:GetChildren()
        u48 = UserGameSettings.VRSafetyBubbleMode ~= Enum.VRSafetyBubbleMode.Anyone

        for i, v in ipairs(game:GetService("Players"):GetPlayers()) do
            if v.Character then
                v1 = calculateTransparency(v, u48)
                u54.Head.Face.Transparency = v1
                v2 = #Children

                for i2 = 1, v2 do
                    if Children[i2]:IsA("Part") then
                        Children[i2].Transparency = v1
                    end
                end
            end
        end
    end)
end

return EnableSafetyBubbleDummy