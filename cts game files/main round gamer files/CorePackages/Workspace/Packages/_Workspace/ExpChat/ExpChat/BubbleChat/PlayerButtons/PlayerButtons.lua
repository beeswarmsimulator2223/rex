-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.PlayerButtons.PlayerButtons
-- Decompile time: 17.39 ms

local FaceAnimatorService = game:GetService("FaceAnimatorService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local ReactUtils = require(Parent.ReactUtils)
local Dictionary = require(Parent.llama).Dictionary
local SharedFlags = require(Parent.SharedFlags)
local EventConnection = ReactUtils.EventConnection
local Config = require(ExpChat.Config)
local AvatarChatUISettings = Config.AvatarChatUISettings
local Permissions = Config.Permissions
local GlobalFlags = require(ExpChat.GlobalFlags)
local FFlagExpChatUseProximityStore = SharedFlags.FFlagExpChatUseProximityStore
local ReactIs = if not FFlagExpChatUseProximityStore then nil else require(Parent.ReactIs)
local ControlBubble = require(script.Parent.ControlBubble)
local GetFFlagExpChatEnableVoiceReverseNudge = require(ExpChat.Flags.GetFFlagExpChatEnableVoiceReverseNudge)
local GetFFlagExpChatUseVoiceParticipantsStore = SharedFlags.GetFFlagExpChatUseVoiceParticipantsStore
local u58 = game:DefineFastFlag("PreventMicToggleIfGameConsumedEvent", false)
local v1 = Roact.PureComponent:extend("PlayerButtons")
v1.defaultProps = {LayoutOrder = 1}

function v1.init(a1)
    -- Line: 41
    -- upvalues: FaceAnimatorService (val), u58 (val), GetFFlagExpChatUseVoiceParticipantsStore (val), Permissions (val)
    a1:setState({
        cameraEnabled = if not FaceAnimatorService then
            false
        else
            FaceAnimatorService:IsStarted() and FaceAnimatorService.VideoAnimationEnabled,
    })

    function a1.toggleMic(a1_2, a2)
        -- Line: 49
        -- upvalues: u58 (upval), a1 (val), GetFFlagExpChatUseVoiceParticipantsStore (upval)
        if u58 and a1_2 then
            return
        end

        a1.props.onClickedVoiceIndicator(a1.props.userId, if not GetFFlagExpChatUseVoiceParticipantsStore() then a1.props.voiceState else a2)
    end

    function a1.onVideoButtonPressed() -- Line: 61; upvalues: a1 (val), Permissions (upval)
        if a1.props.hasCameraPermissions then
            a1:toggleVideo()
            return
        end

        if not a1.props.getPermissions then
            return
        end

        a1.props.getPermissions(
            function(a1_2, a2) -- Line: 64; upvalues: a1 (upval)
                if not a1_2 then
                    if a1.props.displayCameraDeniedToast then
                        a1.props.displayCameraDeniedToast()
                    end

                    return
                end

                a1:toggleVideo()

                if not a1.props.setCameraPermissionStateFromControl then
                    return
                end

                a1.props.setCameraPermissionStateFromControl(a1_2)
            end,
            Permissions.CAMERA_ACCESS
        )
    end

    function a1.toggleVideo() -- Line: 86; upvalues: a1 (val)
        a1.props.onClickedCameraIndicator()
    end

    function a1.updateVideo() -- Line: 90; upvalues: a1 (val), FaceAnimatorService (upval)
        a1:setState({cameraEnabled = FaceAnimatorService.VideoAnimationEnabled})
    end
end

function v1:shouldShowCameraIndicator() -- Line: 97
    return self.props.isLocalPlayer and self:getCameraButtonVisibleAtMount()
end

function v1:shouldShowMicOffIndicator() -- Line: 101; upvalues: GlobalFlags (val)
    if not self.props.isLocalPlayer then
        return false
    end

    local v1 = true

    if self.props.voiceState ~= "Muted" then
        v1 = self.props.voiceState == "LOCAL_MUTED"
    end

    if GlobalFlags.JoinWithoutMicPermissions then
        return v1
    end

    return v1 or not self.props.hasMicPermissions
end

function v1:getCameraButtonVisibleAtMount() -- Line: 114
    if self.props.isCameraOnlyUser and self.props.isCameraOnlyUser() then
        return false
    end

    if self.props.isCamEnabledForUserAndPlace then
        return self.props.isCamEnabledForUserAndPlace()
    end

    return false
end

function v1.render(a1)
    -- Line: 130
    -- upvalues: GlobalFlags (val), GetFFlagExpChatUseVoiceParticipantsStore (val), AvatarChatUISettings (val)
    -- upvalues: Roact (val), FFlagExpChatUseProximityStore (val), ReactIs (val), Dictionary (val), ControlBubble (val)
    -- upvalues: FaceAnimatorService (val), EventConnection (val)
    local hasMicPermissions = a1.props.hasMicPermissions

    if not hasMicPermissions then
        hasMicPermissions = a1.props.voiceEnabled
    end

    if GlobalFlags.JoinWithoutMicPermissions then
        hasMicPermissions = a1.props.voiceEnabled
    end

    local u13 = a1:shouldShowCameraIndicator()
    local v1 = if not GetFFlagExpChatUseVoiceParticipantsStore() then
        a1:shouldShowMicOffIndicator()
    else
        false
    local v2 = u13 and hasMicPermissions
    local chatSettings = a1.props.chatSettings
    local DoubleIconCornerRadiusOffset = v2 and AvatarChatUISettings.DoubleIconCornerRadiusOffset
        or AvatarChatUISettings.SingleIconCornerRadiusOffset
    local DoubleIconButtonSize = v2 and AvatarChatUISettings.DoubleIconButtonSize
        or AvatarChatUISettings.SingleIconButtonSize
    local v3 = if not a1.props.isLocalPlayer then "speaker" else "microphone"
    local v4 = if not a1.state.cameraEnabled then
        "icons/controls/voice/video_off_light"
    else
        if not a1:getCameraButtonVisibleAtMount() then
            "icons/controls/voice/video_off_light"
        else
            "icons/controls/voice/video_on_light"
    local createElement = Roact.createElement
    local v5 = {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -8),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, AvatarChatUISettings.FrameHeight),
        LayoutOrder = a1.props.LayoutOrder,
        BackgroundTransparency = chatSettings.BackgroundTransparency,
        BackgroundColor3 = chatSettings.BackgroundColor3,
    }
    v5.Visible = if not FFlagExpChatUseProximityStore
        or not ReactIs.isBinding(a1.props.Visible) then
        hasMicPermissions or u13
    else
        a1.props.Visible:map(function(a1) -- Line: 163; upvalues: hasMicPermissions (ref), u13 (val)
            return a1 and hasMicPermissions or u13
        end)
    local v6 = {
        Scale = Roact.createElement(
            "UIScale",
            {Scale = if a1.props.isInsideMaximizeDistance then 1 else 0.75}
        ),
        UICorner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, DoubleIconCornerRadiusOffset)}
        ),
    }
    local createElement_4 = Roact.createElement
    local v7 = Dictionary.join(
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
        chatSettings.ImageLabel
    )
    local v8 = {
        UICorner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, DoubleIconCornerRadiusOffset)}
        ),
    }
    local createElement_6 = Roact.createElement
    local v9 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    v8.UIListLayout = createElement_6("UIListLayout", v9)
    local v10 = hasMicPermissions
        and Roact.createElement(
            ControlBubble,
            {
                LayoutOrder = 1,
                onActivated = a1.toggleMic,
                chatSettings = chatSettings,
                controlBubbleSize = DoubleIconButtonSize,
                cornerRadiusOffset = DoubleIconCornerRadiusOffset,
                iconAssetName = if not v1 then nil else "icons/controls/voice/microphone_off_light",
                iconSize = AvatarChatUISettings.IconSize,
                iconTransparency = AvatarChatUISettings.IconTransparency,
                voiceState = if not GetFFlagExpChatUseVoiceParticipantsStore() then a1.props.voiceState else nil,
                iconStyle = v3,
                isUserToxic = if not GetFFlagExpChatUseVoiceParticipantsStore() then a1.props.isUserToxic else nil,
                userId = if not GetFFlagExpChatUseVoiceParticipantsStore() then nil else a1.props.userId,
            }
        )
    v8.MicrophoneBubble = v10
    v10 = hasMicPermissions
        and u13
            and Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    ZIndex = 1,
                    Size = AvatarChatUISettings.DividerSize,
                    AnchorPoint = Vector2.new(0.5, 1),
                    BackgroundColor3 = AvatarChatUISettings.DividerColor,
                }
            )
    v8.Divider = v10
    v10 = u13

    if v10 then
        local createElement_9 = Roact.createElement
        v9 = {LayoutOrder = 3}
        local onVideoButtonPressed = a1.onVideoButtonPressed or a1.toggleVideo
        v9.onActivated = onVideoButtonPressed
        v9.chatSettings = chatSettings
        v9.cornerRadiusOffset = DoubleIconCornerRadiusOffset
        v9.controlBubbleSize = DoubleIconButtonSize
        v9.iconAssetName = v4
        v9.iconSize = AvatarChatUISettings.IconSize
        v9.iconTransparency = AvatarChatUISettings.IconTransparency
        v9.iconStyle = v3
        v9.isUserToxic = if not GetFFlagExpChatUseVoiceParticipantsStore() then
            a1.props.isUserToxic
        else
            nil
        v10 = createElement_9(ControlBubble, v9)
    end

    v8.CameraBubble = v10
    v6.Container = createElement_4("ImageLabel", v7, v8)
    local TailVisible = chatSettings.TailVisible

    if TailVisible then
        local createElement_10 = Roact.createElement
        v7 = {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/InGameChat/Caret.png",
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 1, -1),
            Size = UDim2.fromOffset(12, 8),
            ImageColor3 = chatSettings.BackgroundColor3,
            ImageTransparency = chatSettings.BackgroundTransparency,
        }
        v8 = {}
        local UIGradient = chatSettings.UIGradient
            and Roact.createElement("UIGradient", chatSettings.UIGradient)
        v8.CaratGradient = UIGradient
        TailVisible = createElement_10("ImageLabel", v7, v8)
    end

    v6.Carat = TailVisible
    local UIGradient_2 = chatSettings.UIGradient
        and Roact.createElement("UIGradient", chatSettings.UIGradient)
    v6.BubbleGradient = UIGradient_2
    local v11 = FaceAnimatorService
        and Roact.createElement(
            EventConnection,
            {
                event = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"),
                callback = a1.updateVideo,
            }
        )
        or nil
    v6.VideoEnabledChanged = v11

    return (createElement("Frame", v5, v6))
end

if GetFFlagExpChatUseVoiceParticipantsStore() then
    return v1
end

return RoactRodux.connect(function(a1, a2) -- Line: 246; upvalues: GetFFlagExpChatEnableVoiceReverseNudge (val)
    local v1 = false

    if GetFFlagExpChatEnableVoiceReverseNudge() and a1.ReverseNudgeToxicUsers then
        v1 = a1.ReverseNudgeToxicUsers[a2.userId]

        if v1 == nil then
            v1 = false
        end
    end

    return {voiceState = a1.Voice.participants[a2.userId], isUserToxic = v1}
end)(v1)