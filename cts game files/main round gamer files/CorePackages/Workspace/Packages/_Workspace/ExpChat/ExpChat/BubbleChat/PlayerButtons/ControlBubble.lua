-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.PlayerButtons.ControlBubble
-- Decompile time: 15.19 ms

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local SharedFlags = require(Parent.SharedFlags)
local withSignalsData = require(script.Parent.withSignalsData)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = require(Parent.Foundation).Image
local u71 = 0.6
local u48 = Vector2.new(-1, 0)
local u54 = game:DefineFastFlag("EnableChatMicPerfBinding", false)
local FFlagExpChatMicBubbleSingleImage = require(ExpChat.Flags.FFlagExpChatMicBubbleSingleImage)
local v1 = game:DefineFastFlag("EnableDarkerShimmerTransparency", false)
local u70 = game:DefineFastInt("ExpChatMicActivityHeartbeatIncrement", 3)

if v1 then
    u71 = 0.4
end

local GetFFlagExpChatEnableVoiceReverseNudge = require(ExpChat.Flags.GetFFlagExpChatEnableVoiceReverseNudge)
local GetFFlagExpChatUseVoiceParticipantsStore = SharedFlags.GetFFlagExpChatUseVoiceParticipantsStore
local Helpers = ExpChat.BubbleChat.Helpers
local getVoiceIndicatorAssetName = require(Helpers.getVoiceIndicatorAssetName)

local function createTweenShimmeringEffect(a1) -- Line: 53; upvalues: TweenService (val)
    local v1 = TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, -1)
    local v2 = {Offset = Vector2.new(1, 0)}

    return (TweenService:Create(a1:getValue(), v1, v2))
end

local function ControlBubble(a1)
    -- Line: 61
    -- upvalues: FFlagExpChatMicBubbleSingleImage (val), React (val), getVoiceIndicatorAssetName (val), Image (val)
    -- upvalues: u54 (val), ImageSetLabel (val), RunService (val), u70 (val), createTweenShimmeringEffect (val)
    -- upvalues: u48 (val), GetFFlagExpChatUseVoiceParticipantsStore (val), GetFFlagExpChatEnableVoiceReverseNudge (val)
    -- upvalues: Images (val), isTenFootInterface (val), u71 (ref)
    -- types: a1: table
    local u43, v1, v2, v3, v4, v5
    local v6 = nil

    if FFlagExpChatMicBubbleSingleImage then
        v4, v5 = React.useBinding(0)
        v1 = v4
        u43 = v5
        v6 = a1.iconAssetName
            or getVoiceIndicatorAssetName(a1.voiceState, 1, a1.iconStyle, false)
        v3 = Image
    elseif not u54 then
        v4, v5 = React.useState(0)
        v1 = v4
        u43 = v5
        v3 = ImageSetLabel
    else
        v4, v5 = React.useBinding(0)
        u43 = v5
        v6 = v4:map(function(a1_2) -- Line: 70; upvalues: a1 (val), getVoiceIndicatorAssetName (upval)
            return a1.iconAssetName
                or getVoiceIndicatorAssetName(a1.voiceState, a1_2, a1.iconStyle, false)
        end)
        v3 = Image
    end

    local u48_2 = React.useRef(0)
    React.useRef(nil)
    React.useRef(nil)

    local u61 = React.useRef(nil)
    local u66 = React.useRef(nil)
    local v7 = {u61}

    React.useEffect(
        function() -- Line: 88; upvalues: u61 (ref), u66 (ref)
            if u61.current then
                local UIGradient = u61.current:FindFirstChildWhichIsA("UIGradient", true)

                if UIGradient then
                    u66.current = UIGradient
                end
            end
        end,
        v7
    )

    local useEffect_2 = React.useEffect
    v7 = {a1.voiceState}

    useEffect_2(
        function()
            -- Line: 97
            -- upvalues: a1 (val), RunService (upval), u48_2 (val), u70 (upval), u43 (ref), u66 (ref)
            -- upvalues: createTweenShimmeringEffect (upval), u48 (upval)
            local u0 = nil

            if a1.voiceState and a1.voiceState == "Talking" then
                local u11 = RunService.PostSimulation:Connect(function()
                    -- Line: 100
                    -- upvalues: u48_2 (upval), u70 (upval), u43 (upval)
                    u48_2.current = ((u48_2.current or 0) + 1) % u70

                    if u48_2.current == 0 then
                        u43(math.random())
                    end
                end)
                return function() -- Line: 109; upvalues: u11 (ref)
                    if u11 then
                        u11:Disconnect()

                        u11 = nil
                    end
                end
            end

            if a1.voiceState and a1.voiceState == "Connecting" and u66 then
                local u20 = createTweenShimmeringEffect(u66)
                u20:Play()

                return function() -- Line: 119; upvalues: u20 (val), u66 (upval), u48 (upval)
                    u20:Cancel()

                    if u66 and u66.current then
                        u66.current.Offset = u48
                    end
                end
            end

            return function() -- Line: 128; upvalues: u0 (ref)
                if u0 then
                    u0:Disconnect()

                    u0 = nil
                end
            end
        end,
        v7
    )

    local v8 = nil

    if GetFFlagExpChatUseVoiceParticipantsStore() then
        local u91 = React.useRef(a1.voiceState)
        local useEffect_3 = React.useEffect
        v2 = {a1.voiceState}

        useEffect_3(
            function() -- Line: 141; upvalues: u91 (ref), a1 (val)
                u91.current = a1.voiceState
            end,
            v2
        )

        local useCallback = React.useCallback
        v2 = {a1.onActivated}
        v8 = useCallback(
            function(a1_2) -- Line: 145; upvalues: a1 (val), u91 (ref)
                if a1.onActivated then
                    a1.onActivated(a1_2, u91.current)
                end
            end,
            v2
        )
    end

    if not u54 and not FFlagExpChatMicBubbleSingleImage then
        local iconAssetName_2 = a1.iconAssetName
            or getVoiceIndicatorAssetName(a1.voiceState, v1, a1.iconStyle, false)

        if GetFFlagExpChatEnableVoiceReverseNudge() then
            iconAssetName_2 = a1.iconAssetName
                or getVoiceIndicatorAssetName(a1.voiceState, v1, a1.iconStyle, a1.isUserToxic)
        end

        v6 = Images[iconAssetName_2]
    end

    local createElement = React.createElement
    v2 = {}
    v2.AnchorPoint = Vector2.new(0.5, 1)
    v2.Interactable = if not isTenFootInterface() then nil else false
    v2.Selectable = if not isTenFootInterface() then nil else false
    v2.Size = a1.controlBubbleSize
    v2.LayoutOrder = a1.LayoutOrder
    v2.BorderSizePixel = 0
    v2.Transparency = 1
    v2.ZIndex = 2
    local Activated = React.Event.Activated
    v2[Activated] = if not GetFFlagExpChatUseVoiceParticipantsStore() then a1.onActivated else v8
    v2.BackgroundTransparency = 1
    v2.ref = u61
    local v9 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, a1.cornerRadiusOffset)}
        ),
    }
    local createElement_3 = React.createElement
    local v10 = {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v11 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, a1.cornerRadiusOffset)}
        ),
    }
    local createElement_5 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = a1.iconSize,
        ImageTransparency = a1.iconTransparency,
        Image = v6,
    }
    local v13 = {
        ShimmerGradient = React.createElement(
            "UIGradient",
            {
                Rotation = -45,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(u71, u71, u71)),
                    ColorSequenceKeypoint.new(0.5, Color3.new(0.8, 0.8, 0.8)),
                    (ColorSequenceKeypoint.new(1, Color3.new(u71, u71, u71))),
                }),
                Enabled = a1.voiceState == "Connecting",
                Offset = u48,
            }
        ),
    }
    v13.ActivityGradient = FFlagExpChatMicBubbleSingleImage
        and React.createElement(
            "UIGradient",
            {
                Rotation = 0,
                Color = v1:map(function(a1) -- Line: 213
                    return ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                        ColorSequenceKeypoint.new(a1 * 0.5, Color3.new(1, 1, 1)),
                        ColorSequenceKeypoint.new(a1 * 0.5 + 1e-06, Color3.new(0, 0, 0)),
                        (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
                    })
                end),
                Transparency = NumberSequence.new(0),
                Enabled = a1.voiceState ~= "Connecting",
            }
        )
    v11.Icon = createElement_5(v3, v12, v13)
    v9.Contents = createElement_3("Frame", v10, v11)

    return (createElement("ImageButton", v2, v9))
end

if GetFFlagExpChatUseVoiceParticipantsStore() then
    return (React.memo((withSignalsData(ControlBubble))))
end

return (React.memo(ControlBubble))