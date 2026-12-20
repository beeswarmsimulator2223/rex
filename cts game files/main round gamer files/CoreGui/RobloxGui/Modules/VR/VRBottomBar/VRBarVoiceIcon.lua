-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRBottomBar.VRBarVoiceIcon
-- Decompile time: 6.86 ms

local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local useVoiceState = require(RobloxGui.Modules.VoiceChat.Hooks.useVoiceState)
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u52 = UDim2.fromOffset(36, 36)

local function useJoinBinding(a1) -- Line: 16; upvalues: React (val), Roact (val)
    return React.useMemo(
        function() -- Line: 17; upvalues: Roact (upval), a1 (val)
            return Roact.joinBindings(a1)
        end,
        {}
    )
end

local function mapLevelToIcon(a1) -- Line: 22; upvalues: Constants (val), default (val)
    return function(a1_2) -- Line: 24; upvalues: Constants (upval), default (upval), a1 (val)
        local v1 = a1_2[1]
        local v2 = a1_2[2]

        if v1 ~= Constants.VOICE_STATE.MUTED and v1 ~= Constants.VOICE_STATE.LOCAL_MUTED then
            if v1 == Constants.VOICE_STATE.CONNECTING then
                return default:GetIcon("Connecting", a1)
            end

            if v1 == Constants.VOICE_STATE.INACTIVE then
                return default:GetIcon("Unmuted0", a1)
            end

            if v1 ~= Constants.VOICE_STATE.TALKING then
                return default:GetIcon("Error", a1)
            end

            local v3 = math.floor(0.5 + 5 * v2) * 20

            return default:GetIcon("Unmuted" .. tostring(v3), a1)
        end

        return default:GetIcon("Muted", a1)
    end
end

local function GenerateGUID() -- Line: 42; upvalues: HttpService (val)
    return HttpService:GenerateGUID()
end

return function(a1)
    -- Line: 55
    -- upvalues: useVoiceState (val), React (val), Roact (val), GenerateGUID (val), Constants (val), RunService (val)
    -- upvalues: default (val), u52 (val)
    -- types: a1: table
    local v1 = useVoiceState(a1.userId, a1.disable or false)
    local v2, u10 = React.useBinding(0)
    local v3, v4 = React.useBinding(v1)
    local u16 = {v3, v2}
    local u24 = React.useMemo(
        function() -- Line: 17; upvalues: Roact (upval), u16 (val)
            return Roact.joinBindings(u16)
        end,
        {}
    )
    local u31 = React.useRef(GenerateGUID()).current or ""

    v4(v1)

    local u39 = v1 == Constants.VOICE_STATE.TALKING
    local v5 = {u39}

    React.useEffect(
        function() -- Line: 65; upvalues: u39 (val), RunService (upval), u31 (val), u10 (val)
            if u39 then
                RunService:BindToRenderStep(
                    u31,
                    1,
                    function() -- Line: 67; upvalues: u10 (upval)
                        u10(math.random())
                    end
                )
            end

            return function() -- Line: 71; upvalues: u39 (upval), RunService (upval), u31 (upval)
                if u39 then
                    RunService:UnbindFromRenderStep(u31)
                end
            end
        end,
        v5
    )

    local useMemo_2 = React.useMemo
    v5 = {a1.iconStyle}
    local v6 = useMemo_2(
        function() -- Line: 78; upvalues: u24 (val), a1 (val), Constants (upval), default (upval)
            local iconStyle = a1.iconStyle
            return u24:map(function(a1) -- Line: 24; upvalues: Constants (upval), default (upval), iconStyle (val)
                local v1 = a1[1]
                local v2 = a1[2]

                if v1 ~= Constants.VOICE_STATE.MUTED
                    and v1 ~= Constants.VOICE_STATE.LOCAL_MUTED then
                    if v1 == Constants.VOICE_STATE.CONNECTING then
                        return default:GetIcon("Connecting", iconStyle)
                    end

                    if v1 == Constants.VOICE_STATE.INACTIVE then
                        return default:GetIcon("Unmuted0", iconStyle)
                    end

                    if v1 ~= Constants.VOICE_STATE.TALKING then
                        return default:GetIcon("Error", iconStyle)
                    end

                    local v3 = math.floor(0.5 + 5 * v2) * 20

                    return default:GetIcon("Unmuted" .. tostring(v3), iconStyle)
                end

                return default:GetIcon("Muted", iconStyle)
            end)
        end,
        v5
    )
    local createElement = Roact.createElement
    local v7 = {
        BackgroundTransparency = a1.BackgroundTransparency or 1,
        Image = v6,
        ImageColor3 = a1.ImageColor3,
        ImageTransparency = a1.ImageTransparency,
        Position = a1.Position,
    }
    local Size = a1.Size or u52
    v7.Size = Size
    v7[Roact.Children] = a1[Roact.Children]

    return createElement("ImageLabel", v7)
end