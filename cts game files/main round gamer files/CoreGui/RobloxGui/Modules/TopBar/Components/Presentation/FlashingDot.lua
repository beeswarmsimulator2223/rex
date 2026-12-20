-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.FlashingDot
-- Decompile time: 4.55 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local VideoCaptureService = game:GetService("VideoCaptureService")
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local Roact = require(CorePackages.Packages.Roact)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local t = require(CorePackages.Packages.t)
local EventConnection = ReactUtils.EventConnection
local Modules = CoreGui.RobloxGui.Modules
local default = require(Modules.VoiceChat.VoiceChatServiceManager).default
local getCamMicPermissions = require(Modules.Settings.getCamMicPermissions)
local v1 = Roact.PureComponent:extend("FlashingDot")

local function lerpNum(a1, a2, a3) -- Line: 26; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

v1.validateProps = t.strictInterface({})

function v1.init(a1)
    -- Line: 32
    -- upvalues: Roact (val), default (val), FaceAnimatorService (val), VideoCaptureService (val)
    a1:setState({Visible = false, isUsingMic = false, hasMicPermissions = false, hasCameraPermissions = false})

    a1.prevTime = 1.5707963267948966
    a1.prevSinTime = 1
    local v1, v2 = Roact.createBinding(0)
    a1.transparencyBinding = v1
    a1.updateTransparencyBinding = v2

    function a1.checkNewVisibility()
        -- Line: 44
        -- upvalues: a1 (val), default (upval), FaceAnimatorService (upval), VideoCaptureService (upval)
        local hasMicPermissions = a1.state.hasMicPermissions

        if hasMicPermissions then
            hasMicPermissions = false

            if default.localMuted ~= nil then
                hasMicPermissions = not default.localMuted
            end
        end

        local hasCameraPermissions = a1.state.hasCameraPermissions
            and FaceAnimatorService.VideoAnimationEnabled and VideoCaptureService.Active
        local v1 = hasMicPermissions or hasCameraPermissions

        if a1.state.Visible ~= v1 then
            a1:setState({Visible = v1, isUsingMic = hasMicPermissions})
        end
    end

    function a1.animationConnection(a1_2) -- Line: 66; upvalues: a1 (val)
        local v1 = a1.prevTime + a1_2
        local v2 = math.sin(v1 * 3)

        a1.updateTransparencyBinding((math.abs(a1.prevSinTime)) * -0.5 + 0.5)

        a1.prevTime = v1
        a1.prevSinTime = v2
    end
end

function v1.didMount(a1) -- Line: 77; upvalues: getCamMicPermissions (val)
    a1.isMounted = true
    getCamMicPermissions(
        function(a1_2) -- Line: 79; upvalues: a1 (val)
            if not a1.isMounted then
                return
            end

            a1:setState({
                hasCameraPermissions = a1_2.hasCameraPermissions,
                hasMicPermissions = a1_2.hasMicPermissions,
            })
        end,
        nil,
        nil,
        "FlashingDot.didMount"
    )

    a1.checkNewVisibility()
end

function v1.didUpdate(a1, a2, a3) -- Line: 93
    if a1.state.hasMicPermissions ~= a2.hasMicPermissions
        or a1.state.hasCameraPermissions ~= a2.hasCameraPermissions then
        a1.checkNewVisibility()
    end
end

function v1.render(a1)
    -- Line: 102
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

function v1.willUnmount(a1) -- Line: 138
    a1.isMounted = false
end

return v1