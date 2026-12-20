-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.VoiceIndicator.VoiceIndicator
-- Decompile time: 7.92 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local u16 = (require(Parent.ExpChatShared)).Logger:new("ExpChat/" .. script.Name)
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UIBlox = require(Parent.UIBlox)
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local BubbleChat = script:FindFirstAncestor("BubbleChat")
local getVoiceIndicatorIcon = require(BubbleChat.Helpers.getVoiceIndicatorIcon)
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local GetFFlagExpChatUseVoiceParticipantsStore = (require(Parent.SharedFlags)).GetFFlagExpChatUseVoiceParticipantsStore
local v1 = Roact.PureComponent:extend("VoiceIndicator")
v1.defaultProps = {}

function v1.init(a1)
    -- Line: 48
    -- upvalues: Roact (val), HttpService (val), RunService (val), getVoiceIndicatorIcon (val)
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
        function() -- Line: 55; upvalues: a1 (val)
            a1.updateLevel(math.random())
        end
    )

    a1.levelIcon = (Roact.joinBindings({a1.voiceState, a1.level})):map(function(a1_2)
        -- Line: 59
        -- upvalues: getVoiceIndicatorIcon (upval), a1 (val)
        -- types: a1_2: table
        return getVoiceIndicatorIcon(a1.props.getIcon, a1_2[1], a1_2[2], a1.props.iconStyle)
    end)

    function a1.onClicked() -- Line: 66; upvalues: a1 (val)
        if a1.props.onClicked and a1.props.userId then
            a1.props.onClicked(a1.props.userId)
        end
    end
end

function v1:renderWithSelectionCursor(a2) -- Line: 73; upvalues: Roact (val), CursorKind (val)
    local createElement, size, u25, v1, v2
    local v3 = true

    if self.props.voiceState ~= "Error" then
        v3 = self.props.voiceState == "Hidden"
    end

    if not self.props.hideOnError then
        v1 = if self.props.voiceState ~= "LOCAL_MUTED" then 0 else 0.5

        if self.props.iconTransparency then
            u25 = v1
            v1 = if type(self.props.iconTransparency) == "number" then
                1 - (1 - self.props.iconTransparency) * (1 - u25)
            else
                self.props.iconTransparency:map(function(a1) -- Line: 84; upvalues: u25 (val)
                    return 1 - (1 - a1) * (1 - u25)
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
        v2[Roact.Event.Activated] = self.onClicked

        return createElement("ImageButton", v2)
    end

    if self.props.voiceState and not v3 then
        v1 = if self.props.voiceState ~= "LOCAL_MUTED" then 0 else 0.5

        if self.props.iconTransparency then
            u25 = v1
            v1 = if type(self.props.iconTransparency) == "number" then
                1 - (1 - self.props.iconTransparency) * (1 - u25)
            else
                self.props.iconTransparency:map(function(a1) -- Line: 84; upvalues: u25 (val)
                    return 1 - (1 - a1) * (1 - u25)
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
        v2[Roact.Event.Activated] = self.onClicked

        return createElement("ImageButton", v2)
    end

    return nil
end

function v1.render(a1) -- Line: 103; upvalues: withSelectionCursorProvider (val)
    return withSelectionCursorProvider(function(a1_2) -- Line: 104; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 109; upvalues: u16 (val)
    u16:trace("Voice state updated to {} for ...{}", a1.props.voiceState, (string.sub(tostring(a1.props.userId), -4)))

    if a2.voiceState ~= a1.props.voiceState then
        a1.updateVoiceState(a1.props.voiceState)
    end
end

function v1.willUnmount(a1) -- Line: 121; upvalues: RunService (val)
    pcall(function() -- Line: 122; upvalues: RunService (upval), a1 (val)
        RunService:UnbindFromRenderStep(a1.renderStepName)
    end)
end

if GetFFlagExpChatUseVoiceParticipantsStore() then
    return v1
end

return RoactRodux.connect(function(a1, a2) -- Line: 127
    return {voiceState = a1.Voice.participants[a2.userId]}
end)(v1)