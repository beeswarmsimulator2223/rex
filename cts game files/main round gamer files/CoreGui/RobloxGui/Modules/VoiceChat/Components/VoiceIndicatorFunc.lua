-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.VoiceIndicatorFunc
-- Decompile time: 9.48 ms

local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local ReactIs = require(CorePackages.Packages.ReactIs)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local useVoiceState = require(RobloxGui.Modules.VoiceChat.Hooks.useVoiceState)
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u73 = game:DefineFastInt("MicTalkingUpdateFrequency", 3)
local u77 = UDim2.fromOffset(28, 28)

local function useJoinBinding(a1, a2) -- Line: 30; upvalues: React (val), Roact (val)
    return React.useMemo(
        function() -- Line: 31; upvalues: Roact (upval), a1 (val), a2 (val)
            return Roact.joinBindings({a1, a2})
        end,
        {a1, a2}
    )
end

local function mapLevelToIcon(a1, a2) -- Line: 36; upvalues: Constants (val), default (val)
    return function(a1_2) -- Line: 38; upvalues: Constants (upval), default (upval), a1 (val), a2 (val)
        local v1 = a1_2[1]
        local v2 = a1_2[2]

        if v1 ~= Constants.VOICE_STATE.MUTED and v1 ~= Constants.VOICE_STATE.LOCAL_MUTED then
            if v1 ~= Constants.VOICE_STATE.CONNECTING
                and v1 ~= Constants.VOICE_STATE.HIDDEN then
                if v1 == Constants.VOICE_STATE.INACTIVE then
                    return default:GetIcon("Unmuted0", a1)
                end

                if v1 ~= Constants.VOICE_STATE.TALKING then
                    return default:GetIcon("Error", a1)
                end

                local v3 = math.floor(0.5 + 5 * v2) * 20

                return default:GetIcon("Unmuted" .. tostring(v3), a1)
            end

            if a2 and a1 == "MicLight" then
                return default:GetIcon("Connecting", "MicDark")
            end

            return default:GetIcon("Connecting", a1)
        end

        return default:GetIcon("Muted", a1)
    end
end

local u80 = {[Constants.VOICE_STATE.ERROR] = true, [Constants.VOICE_STATE.HIDDEN] = true}

local function GenerateGUID() -- Line: 65; upvalues: HttpService (val)
    return HttpService:GenerateGUID()
end

local function createTweenShimmeringEffect(a1) -- Line: 81; upvalues: TweenService (val)
    local v1 = TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, -1)
    local v2 = {Offset = Vector2.new(1, 0)}

    return (TweenService:Create(a1:getValue(), v1, v2))
end

return function(a1)
    -- Line: 89
    -- upvalues: useVoiceState (val), React (val), Roact (val), GenerateGUID (val), Constants (val)
    -- upvalues: createTweenShimmeringEffect (val), RunService (val), u73 (val), u80 (val), ReactIs (val), default (val)
    -- upvalues: useSelectionCursor (val), CursorKind (val), u77 (val)
    -- types: a1: table
    local v1 = useVoiceState(a1.userId, a1.disable or false)
    local u9, u10 = React.useBinding(0)
    local selectable = if a1.selectable == nil then true else a1.selectable
    local u18, v2 = React.useBinding(v1)
    local v3 = {u18, u9}
    local u27 = React.useMemo(
        function() -- Line: 31; upvalues: Roact (upval), u18 (val), u9 (val)
            return Roact.joinBindings({u18, u9})
        end,
        v3
    )
    local u34 = React.useRef(GenerateGUID()).current or ""

    v2(v1)

    local u42 = v1 == Constants.VOICE_STATE.CONNECTING
    local u47 = a1.showConnectingShimmer == true
    local u51 = React.useRef(nil)
    local v4 = {u42, u47}

    React.useEffect(
        function() -- Line: 102; upvalues: u47 (val), u42 (val), u51 (val), createTweenShimmeringEffect (upval)
            if u47 and u42 and u51.current then
                local u6 = createTweenShimmeringEffect(u51)
                u6:Play()

                return function() -- Line: 107; upvalues: u6 (val)
                    u6:Cancel()
                end
            end

            return function() -- Line: 111
            end
        end,
        v4
    )

    local u65 = React.useRef(false)
    u65.current = v1 == Constants.VOICE_STATE.TALKING
    local v5 = {u34}

    React.useEffect(
        function() -- Line: 117; upvalues: RunService (upval), u34 (val), u65 (val), u73 (upval), u10 (val)
            local u0 = 0
            RunService:BindToRenderStep(
                u34,
                1,
                function() -- Line: 120; upvalues: u65 (upval), u0 (ref), u73 (upval), u10 (upval)
                    if not u65.current then
                        return
                    end

                    u0 = u0 + 1

                    if u73 <= u0 then
                        u0 = 0
                        u10(math.random())
                    end
                end
            )

            return function() -- Line: 132; upvalues: RunService (upval), u34 (upval)
                RunService:UnbindFromRenderStep(u34)
            end
        end,
        v5
    )

    local hideOnError = a1.hideOnError and (not v1 or u80[v1])
    v4 = if v1 ~= Constants.VOICE_STATE.LOCAL_MUTED then 0 else 0.5

    if a1.iconTransparency then
        local u107 = v4
        v4 = if not ReactIs.isBinding(a1.iconTransparency) then
            1 - (1 - a1.iconTransparency) * (1 - u107)
        else
            a1.iconTransparency:map(function(a1) -- Line: 143; upvalues: u107 (val)
                return 1 - (1 - a1) * (1 - u107)
            end)
    end

    local useMemo_2 = React.useMemo
    local v6 = {a1.iconStyle, u47}
    v5 = useMemo_2(
        function() -- Line: 151; upvalues: u27 (val), a1 (val), u47 (val), Constants (upval), default (upval)
            local iconStyle = a1.iconStyle
            local u3 = u47

            return u27:map(function(a1)
                -- Line: 38
                -- upvalues: Constants (upval), default (upval), iconStyle (val), u3 (val)
                local v1 = a1[1]
                local v2 = a1[2]

                if v1 ~= Constants.VOICE_STATE.MUTED
                    and v1 ~= Constants.VOICE_STATE.LOCAL_MUTED then
                    if v1 ~= Constants.VOICE_STATE.CONNECTING
                        and v1 ~= Constants.VOICE_STATE.HIDDEN then
                        if v1 == Constants.VOICE_STATE.INACTIVE then
                            return default:GetIcon("Unmuted0", iconStyle)
                        end

                        if v1 ~= Constants.VOICE_STATE.TALKING then
                            return default:GetIcon("Error", iconStyle)
                        end

                        local v3 = math.floor(0.5 + 5 * v2) * 20

                        return default:GetIcon("Unmuted" .. tostring(v3), iconStyle)
                    end

                    if u3 and iconStyle == "MicLight" then
                        return default:GetIcon("Connecting", "MicDark")
                    end

                    return default:GetIcon("Connecting", iconStyle)
                end

                return default:GetIcon("Muted", iconStyle)
            end)
        end,
        v6
    )
    local v7 = useSelectionCursor(CursorKind.RoundedRectNoInset)
    local createElement = Roact.createElement
    local v8 = {}
    local size = a1.size or u77
    v8.Size = size
    v8.BackgroundTransparency = 1
    v8.BorderSizePixel = 0
    v8.Image = v5
    v8.ImageTransparency = v4
    v8.Selectable = selectable
    v8.SelectionImageObject = v7
    v8.Visible = not hideOnError
    v8[Roact.Event.Activated] = a1.onClicked

    return createElement(
        "ImageButton",
        v8,
        {
            ShimmerGradient = if not u47 then
                nil
            else
                Roact.createElement(
                    "UIGradient",
                    {
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(0.6, 0.6, 0.6)),
                            ColorSequenceKeypoint.new(0.5, Color3.new(0.8, 0.8, 0.8)),
                            (ColorSequenceKeypoint.new(1, Color3.new(0.6, 0.6, 0.6))),
                        }),
                        Enabled = u42,
                        Rotation = -45,
                        Offset = Vector2.new(-1, 0),
                        [Roact.Ref] = u51,
                    }
                ),
        }
    )
end