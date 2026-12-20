-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.BubbleChatBillboard
-- Decompile time: 23.85 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local StarterGui = game:GetService("StarterGui")
local VRService = game:GetService("VRService")
local u42 = require(script.Parent.Parent.Logger)(script.Name)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Otter = require(CorePackages.Packages.Otter)
local BubbleChatList = require(script.Parent.BubbleChatList)
local ChatBubbleDistant = require(script.Parent.ChatBubbleDistant)
local VoiceBubble = require(script.Parent.VoiceBubble)
local VoiceIndicator = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicator)
local Types = require(script.Parent.Parent.Types)
local Constants = require(script.Parent.Parent.Constants)
local getSettingsForMessage = require(script.Parent.Parent.Helpers.getSettingsForMessage)
local selfViewVisibilityUpdatedSignal = require(RobloxGui.Modules.SelfView.selfViewVisibilityUpdatedSignal)
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local GetFFlagMicConnectingToast = require(RobloxGui.Modules.Flags.GetFFlagMicConnectingToast)
local GetFFlagBubbleChatInexistantAdorneeFix = require(RobloxGui.Modules.Flags.GetFFlagBubbleChatInexistantAdorneeFix)
local publicApi = require(RobloxGui.Modules.SelfView.publicApi)
local u141 = game:DefineFastInt("BubbleVoiceTimeoutMillis", 1000)
local u147 = game:DefineFastFlag("DebugAllowControlButtonsNoVoiceChat", false)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local u159 = game:DefineFastFlag("EasierUnmuting3", false)
local u165 = game:DefineFastFlag("EasierUnmutingBasedOnCamera", false)
local u171 = game:DefineFastFlag("EasierUnmutingHideIfMuted", false)
local u177 = game:DefineFastInt("EasierUnmutingDisplayDistance", 20)
local u183 = game:DefineFastString("EasierUnmutingIXPLayerName", "Voice.UserAgency")
local u189 = game:DefineFastString("EasierUnmutingIXPLayerValue", "VoiceUserAgencyEnabled")
local v1 = Roact.PureComponent:extend("BubbleChatBillboard")
local u195 = {dampingRatio = 1, frequency = 4}
v1.validateProps = t.strictInterface({
    userId = t.string,
    onFadeOut = t.optional(t.callback),
    voiceEnabled = t.optional(t.boolean),
    bubbleChatEnabled = t.optional(t.boolean),
    chatSettings = Types.IChatSettings,
    messageIds = t.optional(t.array(t.string)),
    lastMessage = t.optional(Types.IMessage),
    voiceState = t.optional(t.string),
})

function getEasierUnmutingDistance(a1) -- Line: 72; upvalues: Players (val), u165 (val)
    if not a1 then
        return nil
    end

    local LocalPlayer = Players.LocalPlayer
        and Players.LocalPlayer.Character
            and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local CFrame = LocalPlayer and LocalPlayer.CFrame and LocalPlayer.CFrame.Position
    local CurrentCamera = workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position

    if not u165 and CFrame then
        return (a1 - CFrame).Magnitude
    end

    if not CurrentCamera then
        return nil
    end

    return (a1 - CurrentCamera).Magnitude
end

function v1.init(a1)
    -- Line: 98
    -- upvalues: publicApi (val), StarterGui (val), u159 (val), u171 (val), Roact (val), Otter (val), Players (val)
    -- upvalues: Constants (val), default (val), GetFFlagMicConnectingToast (val), Constants_2 (val)
    -- upvalues: VoiceIndicator (val), selfViewVisibilityUpdatedSignal (val), IXPServiceWrapper (val), u183 (val)
    -- upvalues: u189 (val)
    local v1 = {
        isInsideRenderDistance = false,
        isInsideMaximizeDistance = false,
        voiceTimedOut = false,
        voiceStateCounter = 0,
        savedChatSettings = a1.props.chatSettings,
        selfViewOpen = publicApi.getSelfViewIsOpenAndVisible(),
        selfViewEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView),
    }
    v1.isInsideEasierUnmutingDistance = if not u159 then nil else false
    v1.isMuted = if not u159 then nil else if not u171 then nil else false
    v1.isInEasierUnmutingTreatment = if not u159 then nil else false
    v1.haveLoggedUserExposure = if not u159 then nil else false

    a1:setState(v1)

    a1.isMounted = false
    local v2, v3 = Roact.createBinding((Vector3.new()))
    a1.offset = v2
    a1.updateOffset = v3
    a1.offsetMotor = Otter.createSingleMotor(0)

    a1.offsetMotor:onStep(function(a1_2) -- Line: 121; upvalues: a1 (val)
        a1.updateOffset((Vector3.new(0, a1_2, 0)))
    end)

    a1.offsetGoal = 0

    function a1.onSelfViewVisibilityUpdated() -- Line: 126; upvalues: a1 (val), publicApi (upval)
        a1:setState({selfViewOpen = publicApi.getSelfViewIsOpenAndVisible()})
    end

    function a1.onLastBubbleFadeOut() -- Line: 132; upvalues: a1 (val)
        if a1.props.onFadeOut and not a1.isFadingOut then
            a1.isFadingOut = true
            a1.props.onFadeOut(a1.props.userId)
        end

        if a1.state.hasMessage and a1.isMounted then
            a1:setState({hasMessage = false})
        end
    end

    if a1.props.voiceEnabled then
        local u72 = if a1.props.userId ~= tostring(Players.LocalPlayer.UserId) then
            function() -- Line: 158; upvalues: default (upval), a1 (val), Constants_2 (upval)
                default:ToggleMutePlayer(tonumber(a1.props.userId), if not a1:isShowingDueToEasierUnmuting() then Constants_2.VOICE_CONTEXT_TYPE.BUBBLE_CHAT else Constants_2.VOICE_CONTEXT_TYPE.EASIER_UNMUTING)
            end
        else
            function()
                -- Line: 148
                -- upvalues: a1 (val), Constants (upval), default (upval), GetFFlagMicConnectingToast (upval)
                if a1.props.voiceState == Constants.VOICE_STATE.ERROR then
                    default:RejoinPreviousChannel()
                    return
                end

                if GetFFlagMicConnectingToast()
                    and a1.props.voiceState == Constants.VOICE_STATE.CONNECTING then
                    default:ShowVoiceChatLoadingMessage()
                    return
                end

                default:ToggleMic("LegacyBubbleChat")
            end
        local userId = a1.props.userId
        local u82 = if userId == tostring(Players.LocalPlayer.UserId) then
            "MicDark"
        else
            "SpeakerDark"

        function a1.renderInsert()
            -- Line: 172
            -- upvalues: Roact (upval), VoiceIndicator (upval), u72 (ref), userId (val), u82 (val)
            return Roact.createElement(
                VoiceIndicator,
                {onClicked = u72, userId = userId, iconStyle = u82}
            )
        end

        a1.insertSize = Vector2.new(28, 28)
    end

    function a1.onCoreGuiChanged() -- Line: 183; upvalues: StarterGui (upval), a1 (val)
        local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView)

        if a1.state.selfViewOpen ~= CoreGuiEnabled then
            a1:setState({selfViewOpen = CoreGuiEnabled})
        end
    end

    a1.selfViewVisibilityUpdatedSignal = selfViewVisibilityUpdatedSignal:connect(function()
        -- Line: 192
        -- upvalues: a1 (val), publicApi (upval)
        a1:setState({selfViewOpen = publicApi.getSelfViewIsOpenAndVisible()})
    end)

    if u159 then
        local success, err = pcall(function() -- Line: 199; upvalues: IXPServiceWrapper (upval), u183 (upval)
            return IXPServiceWrapper:GetLayerData(u183)
        end)

        if success and err and err[u189] then
            a1:setState({isInEasierUnmutingTreatment = true})
        end
    end

    if u159 and a1.state.isInEasierUnmutingTreatment and u171 then
        a1.participantsUpdateConnection = default.participantsUpdate.Event:Connect(function(a1_2)
            -- Line: 216
            -- upvalues: a1 (val)
            local v1 = a1_2[a1.props.userId]

            if not v1 then
                return
            end

            if v1.isMuted ~= a1.state.isMuted then
                a1:setState({isMuted = v1.isMuted})
            end
        end)
    end
end

function v1:isShowingDueToEasierUnmuting() -- Line: 233; upvalues: u159 (val), Constants (val), u171 (val)
    local isInEasierUnmutingTreatment = u159

    if isInEasierUnmutingTreatment then
        isInEasierUnmutingTreatment = self.state.isInEasierUnmutingTreatment

        if isInEasierUnmutingTreatment then
            isInEasierUnmutingTreatment = false

            if self.props.voiceState == Constants.VOICE_STATE.LOCAL_MUTED then
                isInEasierUnmutingTreatment = self.state.isInsideEasierUnmutingDistance
                    and not (u171 and self.state.isMuted)
            end
        end
    end

    return isInEasierUnmutingTreatment
end

function v1:checkCounterForTimeout(a2) -- Line: 241; upvalues: Players (val), Constants (val), u141 (val)
    if self.props.userId ~= tostring(Players.LocalPlayer.UserId)
        and self.state.lastVoiceState ~= Constants.VOICE_STATE.TALKING
        and self.state.voiceStateCounter ~= a2 then
        local voiceStateCounter = self.state.voiceStateCounter
        delay(
            u141 / 1000,
            function() -- Line: 250; upvalues: self (val), voiceStateCounter (val)
                if self.state.voiceStateCounter == voiceStateCounter and self.isMounted then
                    self:setState({voiceTimedOut = true})
                end
            end
        )
    end
end

function v1:checkCounterForTimeoutWithEasierUnmuting(a2)
    -- Line: 261
    -- upvalues: u159 (val), Players (val), Constants (val), u141 (val)
    local voiceStateCounter_2 = if not a2 then nil else a2.voiceStateCounter

    if u159 and self.state.isInEasierUnmutingTreatment then
        local v1 = self.props.userId ~= tostring(Players.LocalPlayer.UserId)
        local v2 = self.state.voiceStateCounter ~= voiceStateCounter_2
        local v3 = false

        if self.state.lastVoiceState ~= Constants.VOICE_STATE.TALKING then
            v3 = self.state.lastVoiceState ~= Constants.VOICE_STATE.LOCAL_MUTED
        end

        if v1 and v2 and v3 then
            local voiceStateCounter = self.state.voiceStateCounter
            delay(
                u141 / 1000,
                function() -- Line: 279; upvalues: self (val), voiceStateCounter (val)
                    if self.state.voiceStateCounter == voiceStateCounter and self.isMounted then
                        self:setState({voiceTimedOut = true})
                    end
                end
            )
        end

        return
    end

    return self:checkCounterForTimeout(voiceStateCounter_2)
end

function v1.didMount(a1)
    -- Line: 292
    -- upvalues: Otter (val), Players (val), RunService (val), u159 (val), u177 (val), Constants (val), u195 (val)
    a1.isMounted = true
    local lastMessage = a1.props.lastMessage and a1.props.lastMessage.adornee

    a1:setState({adornee = lastMessage})

    local v1 = a1:getVerticalOffset(lastMessage)
    a1.offsetGoal = v1

    a1.offsetMotor:setGoal((Otter.instant(v1)))

    local u42 = nil

    if lastMessage then
        u42 = Players:GetPlayerFromCharacter(lastMessage)
    elseif tonumber(a1.props.userId) then
        u42 = Players:GetPlayerByUserId(a1.props.userId)
    end

    if u42 then
        if u42.Character then
            coroutine.wrap(function() -- Line: 313; upvalues: a1 (val), u42 (ref)
                a1:onCharacterAdded(u42, u42.Character)
            end)()
        end

        a1.characterConn = u42.CharacterAdded:Connect(function(a1_2) -- Line: 317; upvalues: a1 (val), u42 (ref)
            a1:onCharacterAdded(u42, a1_2)
        end)
    end

    a1.heartbeatConn = RunService.Heartbeat:Connect(function()
        -- Line: 323
        -- upvalues: a1 (val), u159 (upval), u177 (upval), Constants (upval), Otter (upval), u195 (upval)
        local v1
        local v2 = a1:getAdorneeInstance(a1.state.adornee)

        if workspace.CurrentCamera and v2 then
            local WorldPosition = v2:IsA("Attachment") and v2.WorldPosition or v2.Position
            local Magnitude = (workspace.CurrentCamera.CFrame.Position - WorldPosition).Magnitude
            local v3 = Magnitude < a1.state.savedChatSettings.MaxDistance
            local v4 = Magnitude < a1.state.savedChatSettings.MinimizeDistance
            local v5 = false

            if u159 and a1.state.isInEasierUnmutingTreatment then
                v1 = getEasierUnmutingDistance(WorldPosition)

                if v1 ~= nil then
                    v5 = v1 < u177
                end
            end

            if v4 ~= a1.state.isInsideMaximizeDistance
                or v3 ~= a1.state.isInsideRenderDistance
                or u159
                    and a1.state.isInEasierUnmutingTreatment
                        and v5 ~= a1.state.isInsideEasierUnmutingDistance then
                a1:setState({
                    isInsideRenderDistance = v3,
                    isInsideMaximizeDistance = v4,
                    isInsideEasierUnmutingDistance = v5,
                })
            end
        end

        local v6 = a1:getVerticalOffset(a1.state.adornee)
        local v7 = math.abs(v6 - a1.offsetGoal)

        if Constants.BILLBOARD_OFFSET_EPSILON < v7 then
            a1.offsetGoal = v6
            v1 = u195

            a1.offsetMotor:setGoal((Otter.spring(v6, v1)))
        end
    end)

    if not u159 or not a1.state.isInEasierUnmutingTreatment then
        a1:checkCounterForTimeout(nil)
    else
        a1:checkCounterForTimeoutWithEasierUnmuting(nil)
    end
end

function v1.willUnmount(a1) -- Line: 368; upvalues: u42 (val), u159 (val), u171 (val)
    u42:trace("Unmounting billboards for {}", a1.state.shortId)

    a1.isMounted = false

    if a1.characterConn then
        a1.characterConn:Disconnect()

        a1.characterConn = nil
    end

    if a1.heartbeatConn then
        a1.heartbeatConn:Disconnect()

        a1.heartbeatConn = nil
    end

    if a1.humanoidDiedConn then
        a1.humanoidDiedConn:Disconnect()

        a1.humanoidDiedConn = nil
    end

    a1.offsetMotor:destroy()

    if a1.selfViewVisibilityUpdatedSignal then
        a1.selfViewVisibilityUpdatedSignal:disconnect()

        a1.selfViewVisibilityUpdatedSignal = nil
    end

    if u159
        and a1.state.isInEasierUnmutingTreatment
        and u171
        and a1.participantsUpdateConnection then
        a1.participantsUpdateConnection:Disconnect()

        a1.participantsUpdateConnection = nil
    end
end

local function waitForFirst(...) -- Line: 396
    local BindableEvent = Instance.new("BindableEvent")
    local u3 = {}
    u3[1] = ...
    local v1 = #u3

    for i = 1, v1 do
        u3[i] = (u3[i]:Connect(function(...) -- Line: 400; upvalues: u3 (val), BindableEvent (val)
            local v1 = #u3

            for i = 1, v1 do
                u3[i]:Disconnect()
            end

            return BindableEvent:Fire(...)
        end))
    end

    return BindableEvent.Event:Wait()
end

local function findFirstChildByNameAndClass(a1, a2, a3) -- Line: 415
    for i, v in ipairs(a1:GetChildren()) do
        if v.Name == a2 and v:IsA(a3) then
            return v
        end
    end
end

function v1:onCharacterAdded(a2, a3)
    -- Line: 424
    -- upvalues: waitForFirst (val), u42 (val), GetFFlagBubbleChatInexistantAdorneeFix (val)
    -- upvalues: findFirstChildByNameAndClass (val)
    if not a3.Parent then
        waitForFirst(a3.AncestryChanged, a2.CharacterAdded)
    end

    if a2.Character == a3 and a3.Parent then
        local Humanoid = a3:FindFirstChildOfClass("Humanoid")

        while a3:IsDescendantOf(game) do
            if Humanoid then
                break
            end

            waitForFirst(a3.ChildAdded, a3.AncestryChanged, a2.CharacterAdded)

            Humanoid = a3:FindFirstChildOfClass("Humanoid")
        end

        if a2.Character == a3 and a3:IsDescendantOf(game) then
            local PrimaryPart = if not GetFFlagBubbleChatInexistantAdorneeFix() then
                a3:FindFirstChild("HumanoidRootPart")
            else
                a3.PrimaryPart
            local v1 = a2

            while a3:IsDescendantOf(game) do
                if PrimaryPart then
                    break
                end

                waitForFirst(a3.ChildAdded, a3.AncestryChanged, v1.CharacterAdded)

                PrimaryPart = if not GetFFlagBubbleChatInexistantAdorneeFix() then
                    a3:FindFirstChild("HumanoidRootPart")
                else
                    a3.PrimaryPart
            end

            if PrimaryPart
                and a3:IsDescendantOf(game)
                and v1.Character == a3
                and self.isMounted then
                local v2 = findFirstChildByNameAndClass(a3, "Head", "BasePart")
                self:setState({adornee = not (Humanoid.Health ~= 0) and v2 or a3})

                if self.humanoidDiedConn then
                    self.humanoidDiedConn:Disconnect()

                    self.humanoidDiedConn = nil
                end

                self.humanoidDiedConn = Humanoid.Died:Connect(function()
                    -- Line: 474
                    -- upvalues: self (val), findFirstChildByNameAndClass (upval), a3 (val)
                    local v1 = {}
                    local v2 = findFirstChildByNameAndClass(a3, "Head", "BasePart") or a3
                    v1.adornee = v2

                    self:setState(v1)
                end)
            end

            return
        end

        u42:debug("Mismatched or unparented character in onCharacterAdded for {}", self.state.shortId)

        return
    end

    u42:debug("Mismatched or unparented character in onCharacterAdded for {}", self.state.shortId)
end

function v1:getVerticalOffset(a2) -- Line: 484
    if a2 and a2:IsA("Model") then
        local BoundingBox, BoundingBox_2 = a2:GetBoundingBox()
        local v1 = self:getAdorneeInstance(a2)

        if not v1 then
            return BoundingBox_2.Y / 2
        end

        if not v1:IsA("BasePart") then
            return 0
        end

        local v2 = BoundingBox:PointToObjectSpace(v1.Position)

        return BoundingBox_2.Y / 2 - v2.Y
    end

    if a2 and a2:IsA("BasePart") then
        return a2.Size.Y / 2
    end

    return 0
end

function v1:getAdorneeInstance(a2) -- Line: 506; upvalues: GetFFlagBubbleChatInexistantAdorneeFix (val)
    if not a2 then
        return
    end

    if not a2:IsA("Model") then
        if not a2:IsA("BasePart") and not a2:IsA("Attachment") then
            return
        end

        return a2
    end

    local v1 = a2:FindFirstChild(self.state.savedChatSettings.AdorneeName, true)

    if GetFFlagBubbleChatInexistantAdorneeFix() then
        v1 = v1 or a2.PrimaryPart
    end

    if v1 and not v1:IsA("BasePart") and not v1:IsA("Attachment") then
        return
    end

    return v1
end

function v1:getRenderVoiceAndCameraBubble()
    -- Line: 522
    -- upvalues: u147 (val), Players (val), VRService (val), Enabled (val)
    if not self.props.voiceEnabled and not u147 then
        return false
    end

    if not (self.props.userId == tostring(Players.LocalPlayer.UserId)) then
        return self.props.voiceEnabled and not self.state.voiceTimedOut
    end

    if not VRService.VREnabled and not Enabled() then
        if not self.state.selfViewOpen then
            return true
        end

        return false
    end

    return false
end

function v1:shouldRenderCarat() -- Line: 552
    return self.props.chatSettings.TailVisible and not self:getRenderVoiceAndCameraBubble()
end

function v1.render(a1)
    -- Line: 556
    -- upvalues: Players (val), u42 (val), u159 (val), Constants (val), u171 (val), VRService (val), Enabled (val)
    -- upvalues: Roact (val), VoiceBubble (val), BubbleChatList (val), ChatBubbleDistant (val)
    local v1, voiceEnabled
    local v2 = a1:getAdorneeInstance(a1.state.adornee)
    local v3 = a1.props.userId == tostring(Players.LocalPlayer.UserId)
    local savedChatSettings = a1.state.savedChatSettings

    if not v2 then
        u42:trace("No adornee for {}", a1.state.shortId)
        return
    end

    if not a1.state.isInsideRenderDistance then
        u42:trace("Not in range for {}", a1.state.shortId)
        return
    end

    if u159
        and a1.state.isInEasierUnmutingTreatment
        and a1.props.voiceState == Constants.VOICE_STATE.LOCAL_MUTED then
        if not a1.state.isInsideEasierUnmutingDistance then
            u42:trace("Unmute toggle not applicable for {}", a1.state.shortId)
            return
        end

        if u171 and a1.state.isMuted then
            u42:trace("Unmute toggle not applicable for {}", a1.state.shortId)
            return
        end

        v1 = {}
        voiceEnabled = a1.props.voiceEnabled and not a1.state.voiceTimedOut

        if VRService.VREnabled then
            if v3 then
                voiceEnabled = false
            end
        elseif Enabled() and v3 then
            voiceEnabled = false
        end

        if voiceEnabled then
            if not a1.props.bubbleChatEnabled
                or not a1.props.messageIds
                or #a1.props.messageIds == 0 then
                v1.VoiceBubble = Roact.createElement(
                    VoiceBubble,
                    {
                        chatSettings = savedChatSettings,
                        renderInsert = a1.renderInsert,
                        insertSize = a1.insertSize,
                        isDistant = not a1.state.isInsideMaximizeDistance,
                    }
                )
            end
        end

        if a1.state.hasMessage then
            if not a1.state.isInsideMaximizeDistance then
                v1.DistantBubble = Roact.createElement(
                    ChatBubbleDistant,
                    {
                        fadingOut = not a1.props.messageIds or #a1.props.messageIds == 0,
                        onFadeOut = a1.onLastBubbleFadeOut,
                        chatSettings = savedChatSettings,
                        renderInsert = voiceEnabled and a1.renderInsert,
                        insertSize = a1.insertSize,
                    }
                )
            else
                v1.BubbleChatList = Roact.createElement(
                    BubbleChatList,
                    {
                        userId = a1.props.userId,
                        isVisible = a1.state.isInsideMaximizeDistance,
                        onLastBubbleFadeOut = a1.onLastBubbleFadeOut,
                        chatSettings = savedChatSettings,
                        renderFirstInsert = if not voiceEnabled then nil else a1.renderInsert,
                        insertSize = a1.insertSize,
                        showCarat = a1:shouldRenderCarat(),
                    }
                )
            end
        end

        return Roact.createElement(
            "BillboardGui",
            {
                ResetOnSpawn = false,
                Adornee = v2,
                Active = voiceEnabled,
                Size = UDim2.fromOffset(500, 200),
                SizeOffset = Vector2.new(0, 0.5),
                StudsOffset = (v3 and savedChatSettings.LocalPlayerStudsOffset
                    or Vector3.new(0, 1, 0.10000000149011612))
                    + Vector3.new(0, savedChatSettings.VerticalStudsOffset, 0),
                StudsOffsetWorldSpace = a1.offset,
            },
            v1
        )
    end

    v1 = {}
    voiceEnabled = a1.props.voiceEnabled and not a1.state.voiceTimedOut

    if VRService.VREnabled then
        if v3 then
            voiceEnabled = false
        end
    elseif Enabled() and v3 then
        voiceEnabled = false
    end

    if voiceEnabled then
        if not a1.props.bubbleChatEnabled
            or not a1.props.messageIds
            or #a1.props.messageIds == 0 then
            v1.VoiceBubble = Roact.createElement(
                VoiceBubble,
                {
                    chatSettings = savedChatSettings,
                    renderInsert = a1.renderInsert,
                    insertSize = a1.insertSize,
                    isDistant = not a1.state.isInsideMaximizeDistance,
                }
            )
        end
    end

    if a1.state.hasMessage then
        if not a1.state.isInsideMaximizeDistance then
            v1.DistantBubble = Roact.createElement(
                ChatBubbleDistant,
                {
                    fadingOut = not a1.props.messageIds or #a1.props.messageIds == 0,
                    onFadeOut = a1.onLastBubbleFadeOut,
                    chatSettings = savedChatSettings,
                    renderInsert = voiceEnabled and a1.renderInsert,
                    insertSize = a1.insertSize,
                }
            )
        else
            v1.BubbleChatList = Roact.createElement(
                BubbleChatList,
                {
                    userId = a1.props.userId,
                    isVisible = a1.state.isInsideMaximizeDistance,
                    onLastBubbleFadeOut = a1.onLastBubbleFadeOut,
                    chatSettings = savedChatSettings,
                    renderFirstInsert = if not voiceEnabled then nil else a1.renderInsert,
                    insertSize = a1.insertSize,
                    showCarat = a1:shouldRenderCarat(),
                }
            )
        end
    end

    return Roact.createElement(
        "BillboardGui",
        {
            ResetOnSpawn = false,
            Adornee = v2,
            Active = voiceEnabled,
            Size = UDim2.fromOffset(500, 200),
            SizeOffset = Vector2.new(0, 0.5),
            StudsOffset = (v3 and savedChatSettings.LocalPlayerStudsOffset
                or Vector3.new(0, 1, 0.10000000149011612))
                + Vector3.new(0, savedChatSettings.VerticalStudsOffset, 0),
            StudsOffsetWorldSpace = a1.offset,
        },
        v1
    )
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 652
    -- upvalues: u159 (val), Players (val), Constants (val), IXPServiceWrapper (val), u183 (val)
    if not a1.props.messageIds then
        if not a1.state.isInsideRenderDistance then
            a1.onLastBubbleFadeOut()
        end
    elseif #a1.props.messageIds == 0 and not a1.state.isInsideRenderDistance then
        a1.onLastBubbleFadeOut()
    end

    if a1.props.messageIds and #a1.props.messageIds > 0 then
        a1.isFadingOut = false
    end

    if not u159 or not a1.state.isInEasierUnmutingTreatment then
        a1:checkCounterForTimeout(a3.voiceStateCounter)
    else
        a1:checkCounterForTimeoutWithEasierUnmuting(a3)
    end

    local v1 = a1.props.userId == tostring(Players.LocalPlayer.UserId)

    if u159 and v1 and not a1.state.haveLoggedUserExposure then
        if a1.props.voiceState == Constants.VOICE_STATE.INACTIVE
            or a1.props.voiceState == Constants.VOICE_STATE.TALKING
            or a1.props.voiceState == Constants.VOICE_STATE.MUTED then
            IXPServiceWrapper:LogUserLayerExposure(u183)
            a1:setState({haveLoggedUserExposure = true})
        end
    end
end

function v1.getDerivedStateFromProps(a1, a2) -- Line: 689
    local v1 = "..." .. string.sub(tostring(a1.userId), -4)
    local messageIds = not a2.hasMessage and a1.messageIds and #a1.messageIds > 0
    local voiceState = nil
    local v2 = nil
    local v3 = nil

    if a2.lastVoiceState ~= a1.voiceState then
        v2 = (a2.voiceStateCounter or 0) + 1
        v3 = false
        voiceState = a1.voiceState
    end

    local v4 = {hasMessage = messageIds or nil}
    local lastMessage = a1.lastMessage and a1.chatSettings
    v4.savedChatSettings = lastMessage
    v4.shortId = v1
    v4.voiceStateCounter = v2
    v4.voiceTimedOut = v3
    v4.lastVoiceState = voiceState

    return v4
end

return RoactRodux.connect(function(a1, a2) -- Line: 719; upvalues: getSettingsForMessage (val)
    local v1 = a1.userMessages[a2.userId]
    local v2 = v1

    if v2 then
        v2 = false

        if #v1 >= 1 then
            v2 = v1[#v1]
        end
    end

    local v3 = v2 and a1.messages[v2]
    local v4 = a1.voiceState[a2.userId]

    return {
        chatSettings = getSettingsForMessage(a1.chatSettings, v3),
        messageIds = v1,
        lastMessage = v3,
        voiceState = v4,
    }
end)(v1)