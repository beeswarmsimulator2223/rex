-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.FlashingDotV2
-- Decompile time: 4.20 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")

game:GetService("VideoCaptureService")

local FaceAnimatorService = game:GetService("FaceAnimatorService")
local Roact = require(CorePackages.Packages.Roact)

require(CorePackages.Packages.UIBlox)

local ReactUtils = require(CorePackages.Packages.ReactUtils)
local t = require(CorePackages.Packages.t)
local EventConnection = ReactUtils.EventConnection
local Modules = CoreGui.RobloxGui.Modules
local default = require(Modules.VoiceChat.VoiceChatServiceManager).default
local cameraDevicePermissionGrantedSignal = require(CoreGui.RobloxGui.Modules.Settings.cameraDevicePermissionGrantedSignal)
local v1 = Roact.PureComponent:extend("FlashingDot")

local function lerpNum(a1, a2, a3) -- Line: 29; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

v1.validateProps = t.strictInterface({})

function v1.init(a1)
    -- Line: 35
    -- upvalues: Roact (val), default (val), FaceAnimatorService (val), cameraDevicePermissionGrantedSignal (val)
    a1:setState({Visible = false, isUsingMic = false})

    a1.prevTime = 1.5707963267948966
    a1.prevSinTime = 1
    local v1, v2 = Roact.createBinding(0)
    a1.transparencyBinding = v1
    a1.updateTransparencyBinding = v2

    function a1.checkNewVisibility() -- Line: 45; upvalues: default (upval), FaceAnimatorService (upval), a1 (val)
        local v1 = false

        if default.localMuted ~= nil then
            v1 = not default.localMuted
        end

        local VideoAnimationEnabled = FaceAnimatorService:IsStarted()
            and FaceAnimatorService.VideoAnimationEnabled
        local v2 = v1 or VideoAnimationEnabled

        if a1.state.Visible ~= v2 then
            a1:setState({Visible = v2, isUsingMic = v1})
        end
    end

    function a1.animationConnection(a1_2) -- Line: 61; upvalues: a1 (val)
        local v1 = a1.prevTime + a1_2
        local v2 = math.sin(v1 * 3)

        a1.updateTransparencyBinding((math.abs(a1.prevSinTime)) * -0.5 + 0.5)

        a1.prevTime = v1
        a1.prevSinTime = v2
    end

    function a1.teardownCameraPermissionGrantedListener() -- Line: 71; upvalues: a1 (val)
        if a1.cameraPermissionGrantedListener then
            a1.cameraPermissionGrantedListener:disconnect()

            a1.cameraPermissionGrantedListener = nil
        end
    end

    a1.cameraPermissionGrantedListener = cameraDevicePermissionGrantedSignal:connect(function()
        -- Line: 79
        -- upvalues: a1 (val)
        a1.checkNewVisibility()
    end)
end

function v1.didMount(a1) -- Line: 84
    a1.checkNewVisibility()
end

function v1.willUnmount(a1) -- Line: 88
    if a1.teardownCameraPermissionGrantedListener then
        a1.teardownCameraPermissionGrantedListener()
    end
end

function v1.render(a1)
    -- Line: 94
    -- upvalues: Roact (val), EventConnection (val), default (val), FaceAnimatorService (val), RunService (val)
    return Roact.createElement(
        "Frame",
        {
            ZIndex = 2,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -4, 0, 3),
            Size = UDim2.fromOffset(4, 4),
            Visible = a1.state.Visible,
        },
        {
            FlashingDot = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Image = "rbxasset://textures/AnimationEditor/FaceCaptureUI/FlashingDot.png",
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(4, 4),
                    ImageTransparency = a1.transparencyBinding,
                }
            ),
            MuteChangedEvent = Roact.createElement(
                EventConnection,
                {event = default.muteChanged.Event, callback = a1.checkNewVisibility}
            ),
            CameraChangedEvent = Roact.createElement(
                EventConnection,
                {
                    event = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"),
                    callback = a1.checkNewVisibility,
                }
            ),
            AnimationConnection = if not a1.state.Visible then
                nil
            else
                Roact.createElement(
                    EventConnection,
                    {event = RunService.RenderStepped, callback = a1.animationConnection}
                ),
        }
    )
end

return v1