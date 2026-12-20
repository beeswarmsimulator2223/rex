-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.VoiceIndicator
-- Decompile time: 8.16 ms

local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UIBlox = require(CorePackages.Packages.UIBlox)
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local u41 = require(RobloxGui.Modules.VoiceChat.Logger)(script.Name)
local Roact = require(CorePackages.Packages.Roact)
local ReactIs = require(CorePackages.Packages.ReactIs)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local v1 = Roact.PureComponent:extend("VoiceIndicator")
v1.validateProps = t.strictInterface({
    onClicked = t.optional(t.callback),
    userId = t.string,
    hideOnError = t.optional(t.boolean),
    size = t.optional(t.UDim2),
    iconStyle = t.optional(t.union(t.literal("MicDark"), t.literal("MicLight"), t.literal("SpeakerDark"), t.literal("SpeakerLight"))),
    iconTransparency = t.optional(t.union(t.number, t.table)),
    voiceState = t.string,
})
v1.defaultProps = {}

function v1.getIcon(a1, a2) -- Line: 47
    return "rbxasset://textures/ui/VoiceChat/" .. a2 .. ".png"
end

function v1.init(a1)
    -- Line: 51
    -- upvalues: Roact (val), HttpService (val), RunService (val), Constants (val), default (val)
    local v1, v2 = Roact.createBinding(0)
    a1.level = v1
    a1.updateLevel = v2
    v1, v2 = Roact.createBinding(a1.props.voiceState)
    a1.voiceState = v1
    a1.updateVoiceState = v2
    a1.renderStepName = HttpService:GenerateGUID()

    RunService:BindToRenderStep(
        a1.renderStepName,
        1,
        function() -- Line: 58; upvalues: a1 (val)
            a1.updateLevel(math.random())
        end
    )

    a1.levelIcon = (Roact.joinBindings({a1.voiceState, a1.level})):map(function(a1_2)
        -- Line: 62
        -- upvalues: Constants (upval), default (upval), a1 (val)
        local v1 = a1_2[1]
        local v2 = a1_2[2]

        if v1 ~= Constants.VOICE_STATE.MUTED and v1 ~= Constants.VOICE_STATE.LOCAL_MUTED then
            if v1 == Constants.VOICE_STATE.CONNECTING then
                return default:GetIcon("Connecting", a1.props.iconStyle)
            end

            if v1 == Constants.VOICE_STATE.INACTIVE then
                return default:GetIcon("Unmuted0", a1.props.iconStyle)
            end

            if v1 ~= Constants.VOICE_STATE.TALKING then
                return default:GetIcon("Error", a1.props.iconStyle)
            end

            local v3 = math.floor(v2 * 5 + 0.5) * 20

            return default:GetIcon("Unmuted" .. tostring(v3), a1.props.iconStyle)
        end

        return default:GetIcon("Muted", a1.props.iconStyle)
    end)
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 82
    -- upvalues: Constants (val), ReactIs (val), Roact (val), CursorKind (val)
    local createElement, size, u34, v1, v2
    local v3 = true

    if self.props.voiceState ~= Constants.VOICE_STATE.ERROR then
        v3 = self.props.voiceState == Constants.VOICE_STATE.HIDDEN
    end

    if not self.props.hideOnError then
        v1 = if self.props.voiceState ~= Constants.VOICE_STATE.LOCAL_MUTED then 0 else 0.5

        if self.props.iconTransparency then
            u34 = v1
            v1 = if not ReactIs.isBinding(self.props.iconTransparency) then
                1 - (1 - self.props.iconTransparency) * (1 - u34)
            else
                self.props.iconTransparency:map(function(a1) -- Line: 94; upvalues: u34 (val)
                    return 1 - (1 - a1) * (1 - u34)
                end)
        end

        createElement = Roact.createElement
        v2 = {}
        size = self.props.size or UDim2.fromOffset(28, 28)
        v2.Size = size
        v2.BackgroundTransparency = 1
        v2.BorderSizePixel = 0
        v2.Image = self.levelIcon
        v2.ImageTransparency = v1
        v2.SelectionImageObject = a2(CursorKind.RoundedRectNoInset)
        v2[Roact.Event.Activated] = self.props.onClicked

        return createElement("ImageButton", v2)
    end

    if self.props.voiceState and not v3 then
        v1 = if self.props.voiceState ~= Constants.VOICE_STATE.LOCAL_MUTED then 0 else 0.5

        if self.props.iconTransparency then
            u34 = v1
            v1 = if not ReactIs.isBinding(self.props.iconTransparency) then
                1 - (1 - self.props.iconTransparency) * (1 - u34)
            else
                self.props.iconTransparency:map(function(a1) -- Line: 94; upvalues: u34 (val)
                    return 1 - (1 - a1) * (1 - u34)
                end)
        end

        createElement = Roact.createElement
        v2 = {}
        size = self.props.size or UDim2.fromOffset(28, 28)
        v2.Size = size
        v2.BackgroundTransparency = 1
        v2.BorderSizePixel = 0
        v2.Image = self.levelIcon
        v2.ImageTransparency = v1
        v2.SelectionImageObject = a2(CursorKind.RoundedRectNoInset)
        v2[Roact.Event.Activated] = self.props.onClicked

        return createElement("ImageButton", v2)
    end

    return nil
end

function v1.render(a1) -- Line: 113; upvalues: withSelectionCursorProvider (val)
    return withSelectionCursorProvider(function(a1_2) -- Line: 114; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 119; upvalues: u41 (val)
    u41:trace("Voice state updated to {} for ...{}", a1.props.voiceState, (string.sub(tostring(a1.props.userId), -4)))

    if a2.voiceState ~= a1.props.voiceState then
        a1.updateVoiceState(a1.props.voiceState)
    end
end

function v1.willUnmount(a1) -- Line: 126; upvalues: RunService (val)
    pcall(function() -- Line: 127; upvalues: RunService (upval), a1 (val)
        RunService:UnbindFromRenderStep(a1.renderStepName)
    end)
end

return RoactRodux.connect(function(a1, a2) -- Line: 132
    return {voiceState = a1.voiceState[a2.userId]}
end)(v1)