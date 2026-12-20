-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.AnimationAutoplay.AutoplayStage
-- Decompile time: 4.28 ms

local TweenService = game:GetService("TweenService")
local AnimationAutoplayTuning = require(script.Parent.AnimationAutoplayTuning)

require(script.Parent.Types)

local u19 = Color3.fromRGB(218, 203, 173)
local u24 = Color3.fromRGB(170, 170, 170)
local u25 = nil
local u26 = nil
local u27 = nil

local function cancelTween() -- Line: 32; upvalues: u27 (ref)
    if u27 then
        u27:Cancel()

        u27 = nil
    end
end

local function createStage()
    -- Line: 39
    -- upvalues: u24 (val), u19 (val), AnimationAutoplayTuning (val), u25 (ref), u26 (ref)
    local Frame = Instance.new("Frame")
    Frame.Name = "AnimationAutoplayStage"
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundTransparency = 1
    Frame.Visible = false
    local ViewportFrame = Instance.new("ViewportFrame")
    ViewportFrame.Name = "Viewport"
    ViewportFrame.Size = UDim2.fromScale(1, 1)
    ViewportFrame.BackgroundTransparency = 1
    ViewportFrame.Ambient = u24
    ViewportFrame.LightColor = u19
    ViewportFrame.LightDirection = Vector3.new(-1, -1, 2)
    ViewportFrame.ZIndex = 2
    ViewportFrame.Parent = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.Parent = ViewportFrame
    local WorldModel = Instance.new("WorldModel")
    WorldModel.Parent = ViewportFrame
    local Camera = Instance.new("Camera")
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.FieldOfView = AnimationAutoplayTuning.cameraFieldOfView
    Camera.Parent = ViewportFrame
    ViewportFrame.CurrentCamera = Camera

    Frame.Destroying:Connect(function() -- Line: 70; upvalues: u25 (upval), Frame (val), u26 (upval)
        if u25 and u25.frame == Frame then
            u25 = nil
            u26 = nil
        end
    end)

    return {
        frame = Frame,
        viewport = ViewportFrame,
        worldModel = WorldModel,
        camera = Camera,
        corner = UICorner,
    }
end

local function getStage() -- Line: 86; upvalues: u25 (ref), createStage (val)
    if u25 == nil then
        u25 = createStage()
    end

    return u25
end

local function reset(a1) -- Line: 93; upvalues: u27 (ref); types: a1: table
    if u27 then
        u27:Cancel()

        u27 = nil
    end

    a1.worldModel:ClearAllChildren()

    a1.frame.Visible = false
    a1.viewport.ImageTransparency = 0
end

return {
    acquire = function(a1, a2)
        -- Line: 102
        -- upvalues: u25 (ref), createStage (val), u27 (ref), u26 (ref), TweenService (val)
        -- types: a1: userdata, a2: number
        if u25 == nil then
            u25 = createStage()
        end

        local u14 = u25

        if not pcall(function() -- Line: 105; upvalues: u14 (ref), a1 (val)
            u14.frame.Parent = a1
        end) then
            u25 = nil

            if u25 == nil then
                u25 = createStage()
            end

            u14 = u25
            u14.frame.Parent = a1
        end

        local v1 = u14

        if u27 then
            u27:Cancel()

            u27 = nil
        end

        v1.worldModel:ClearAllChildren()

        v1.frame.Visible = false
        v1.viewport.ImageTransparency = 0
        u14.corner.CornerRadius = UDim.new(0, a2)
        local u44 = {}
        u26 = u44

        return {
            worldModel = u14.worldModel,
            camera = u14.camera,
            getAspectRatio = function() -- Line: 124; upvalues: u14 (ref)
                local AbsoluteSize = u14.viewport.AbsoluteSize

                if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                    return AbsoluteSize.X / AbsoluteSize.Y
                end

                return 1
            end,
            warmUp = function() -- Line: 128; upvalues: u26 (upval), u44 (val), u14 (ref)
                if u26 == u44 then
                    u14.viewport.ImageTransparency = 0.99
                    u14.frame.Visible = true
                end
            end,
            show = function() -- Line: 134; upvalues: u26 (upval), u44 (val), u27 (upval), u14 (ref)
                if u26 == u44 then
                    if u27 then
                        u27:Cancel()

                        u27 = nil
                    end

                    u14.viewport.ImageTransparency = 0
                    u14.frame.Visible = true
                end
            end,
            fadeIn = function(a1, a2)
                -- Line: 141
                -- upvalues: u26 (upval), u44 (val), u27 (upval), u14 (ref), TweenService (upval)
                -- types: a1: userdata, a2: function
                if not (u26 == u44) then
                    return
                end

                if u27 then
                    u27:Cancel()

                    u27 = nil
                end

                u14.frame.Visible = true
                local v1 = TweenService:Create(
                    u14.viewport,
                    a1,
                    {ImageTransparency = 0}
                )
                u27 = v1

                v1.Completed:Connect(function(a1) -- Line: 149; upvalues: u26 (upval), u44 (upval), a2 (val)
                    if a1 == Enum.PlaybackState.Completed and u26 == u44 then
                        a2()
                    end
                end)

                v1:Play()
            end,
            isCurrent = function() -- Line: 117; upvalues: u26 (upval), u44 (val)
                return u26 == u44
            end,
            release = function() -- Line: 157; upvalues: u26 (upval), u44 (val), u14 (ref), u27 (upval)
                if not (u26 == u44) then
                    return
                end

                u26 = nil
                local v1 = u14

                if u27 then
                    u27:Cancel()

                    u27 = nil
                end

                v1.worldModel:ClearAllChildren()

                v1.frame.Visible = false
                v1.viewport.ImageTransparency = 0

                pcall(function() -- Line: 163; upvalues: u14 (upval)
                    u14.frame.Parent = nil
                end)
            end,
        }
    end,
    getFrame = function() -- Line: 171; upvalues: u25 (ref), createStage (val)
        if u25 == nil then
            u25 = createStage()
        end

        return u25.frame
    end,
}