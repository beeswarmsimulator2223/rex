-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.ModelViewport
-- Decompile time: 3.91 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local CharacterUtility = require(Parent.Thumbnailing).CharacterUtility
local CameraUtility = require(Parent.Thumbnailing).CameraUtility
local CFrameUtility = require(Parent.Thumbnailing).CFrameUtility
local EmoteUtility = (require(Parent.Thumbnailing)).EmoteUtility

return function(a1)
    -- Line: 25
    -- upvalues: React (val), EmoteUtility (val), RunService (val), CFrameUtility (val), CharacterUtility (val)
    -- upvalues: CameraUtility (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1, u9 = React.useBinding(nil)
    local u13 = React.useRef(false)

    React.useEffect(
        function() -- Line: 30; upvalues: u13 (val)
            u13.current = true
            return function() -- Line: 32; upvalues: u13 (upval)
                u13.current = false
            end
        end,
        {}
    )

    React.useEffect(
        function()
            -- Line: 37
            -- upvalues: a1 (val), u4 (val), EmoteUtility (upval), RunService (upval), u13 (val), CFrameUtility (upval)
            -- upvalues: CharacterUtility (upval), CameraUtility (upval), u9 (val)
            task.spawn(function()
                -- Line: 39
                -- upvalues: a1 (upval), u4 (upval), EmoteUtility (upval), RunService (upval), u13 (upval)
                -- upvalues: CFrameUtility (upval), CharacterUtility (upval), CameraUtility (upval), u9 (upval)
                local v1, v2, v3
                local v4 = a1.model:Clone()
                local Camera = Instance.new("Camera")
                Camera.CameraType = Enum.CameraType.Scriptable
                Camera.Parent = u4.current
                Camera.HeadLocked = true
                Camera.VRTiltAndRollEnabled = true
                v4.Parent = u4.current

                if v4:IsA("Model") and v4.PrimaryPart then
                    local v5
                    v4:MoveTo((Vector3.new(0, 0, 0)))
                    EmoteUtility.SetPlayerCharacterPoseWithMoodFallback(v4)
                    RunService.PostSimulation:Wait()

                    if not u13.current then
                        return
                    end

                    local v6 = CFrameUtility.CalculateTargetCFrame(v4.Head.CFrame)
                    v1 = v6 - v6.Position + v4.PrimaryPart.CFrame.Position
                    v5, v2 = CharacterUtility.CalculateModelExtents(v4, v1)
                    v3 = {
                        optFieldOfView = 30,
                        extentScale = 1,
                        targetCFrame = v1,
                        minExtent = v5,
                        maxExtent = v2,
                        optCameraXRot = CameraUtility.XRotForFullBody,
                        optCameraDistanceScale = CameraUtility.DistanceScaleForFullBody,
                    }
                    v3.extentScale = CameraUtility.DefaultBodyMarginScale

                    CameraUtility.SetupCamera(Camera, v3)
                    u9(Camera)

                    return
                end

                if not u13.current then
                    return
                end

                v1 = v4

                if not v4:IsA("Model") then
                    v1 = Instance.new("Model")
                    v4.Parent = v1
                    v1.Parent = u4.current
                end

                local Head = v1:FindFirstChild("Head")

                if Head and Head:IsA("MeshPart") and not v1:FindFirstChild("HumanoidRootPart") then
                    local CFrame = Head.CFrame
                    v2, v3 = CharacterUtility.CalculateBodyPartsExtents(
                        CFrame,
                        {Head}
                    )
                    local v7 = {
                        optFieldOfView = 30,
                        extentScale = 1.2,
                        optCameraXRot = 5,
                        optCameraYRot = 20,
                        targetCFrame = CFrame,
                        minExtent = v2,
                        maxExtent = v3,
                    }

                    CameraUtility.SetupCamera(Camera, v7)
                    u9(Camera)

                    return
                end

                CameraUtility.SetupAccessoryCamera(v1, Camera)
                u9(Camera)
            end)
        end,
        {}
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = a1.Size,
            Position = a1.Position,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            ViewportFrame = React.createElement(
                "ViewportFrame",
                {
                    BackgroundTransparency = 1,
                    LightDirection = Vector3.new(9.5, -12, 7.5),
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    LightColor = Color3.fromRGB(240, 240, 240),
                    Ambient = Color3.fromRGB(160, 160, 160),
                    CurrentCamera = v1,
                },
                {
                    WorldModel = React.createElement(
                        "WorldModel",
                        {ref = u4}
                    ),
                }
            ),
        }
    )
end