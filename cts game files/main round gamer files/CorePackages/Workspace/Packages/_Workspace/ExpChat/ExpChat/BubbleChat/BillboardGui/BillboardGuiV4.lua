-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.BillboardGui.BillboardGuiV4
-- Decompile time: 110.54 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local List = require(Parent.llama).List
local Otter = require(Parent.Otter)
local tutils = require(Parent.tutils)
local SharedFlags = require(Parent.SharedFlags)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local createEffect = require(Parent.Signals).createEffect
local u68 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)
local BubbleChat = script:FindFirstAncestor("BubbleChat")
local VoiceIndicator = require(BubbleChat.VoiceIndicator)
local BlankBubble = require(BubbleChat.BlankBubble)
local BubbleChatList = require(BubbleChat.BubbleChatList)
local ChatBubbleDistant = require(BubbleChat.ChatBubbleDistant)
local GlobalFlags = require(ExpChat.GlobalFlags)
local Helpers = BubbleChat.Helpers
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local getSettingsForMessage = require(Helpers.getSettingsForMessage)
local getDisplayedBubbleMessages = require(Helpers.getDisplayedBubbleMessages)
local getBubbleChatStartTimeMillis = require(Helpers.getBubbleChatStartTimeMillis)
local getServerTimeNowMillis = require(Helpers.getServerTimeNowMillis)
local getBubbleDurationInMillis = require(Helpers.getBubbleDurationInMillis)
local getBorderlessBubbleChatRenderDistance = require(Helpers.getBorderlessBubbleChatRenderDistance)
local isBorderlessBubbleChatMessage = require(Helpers.isBorderlessBubbleChatMessage)
local u124 = game:DefineFastFlag("SelfViewNoApi", false)
local PlayerButtons = require(BubbleChat.PlayerButtons)
local FFlagEasierUnmuting = require(ExpChat.Flags.FFlagEasierUnmuting)
local v1 = game:DefineFastFlag("ExpChatMemoBillboardGui", false)
local v2 = game:DefineFastFlag("StopBubbleChatReactWarning", false)
local u149 = game:DefineFastInt("ExperienceChatHeartbeatIncrement", 5)
local FFlagExpChatUseAdorneeStore = SharedFlags.FFlagExpChatUseAdorneeStore
local FFlagExpChatUseProximityStore = SharedFlags.FFlagExpChatUseProximityStore
local u157 = game:DefineFastInt("ExpChatProximityStoreExtraRendersBeforeUnmount", 10)
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local isBorderlessBubbleChatEnabled = require(ExpChat.isBorderlessBubbleChatEnabled)
local u165 = Vector2.new(28, 28)

local function getRecentMessages(a1, a2, a3) -- Line: 61; upvalues: List (val)
    local u7 = workspace:GetServerTimeNow() * 1000
    return List.filter(
        a1 or {},
        function(a1_2, a2_2) -- Line: 65; upvalues: a1 (val), a3 (val), u7 (val), a2 (val)
            if not a1_2.isVisibleInBubbleChat then
                return false
            end

            local v1 = false

            if #a1 - a3 < a2_2 then
                v1 = u7 - a1_2.timestamp.UnixTimestampMillis < a2
            end

            return v1
        end
    )
end

local v3 = (if not v2 then Roact.PureComponent else Roact.Component):extend("BubbleChatBillboard")
local u174 = {dampingRatio = 1, frequency = 4}
local CurrentCamera = workspace.CurrentCamera

;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function() -- Line: 86; upvalues: CurrentCamera (ref)
    CurrentCamera = workspace.CurrentCamera
end)

function v3.init(a1)
    -- Line: 90
    -- upvalues: GlobalFlags (val), u124 (val), StarterGui (val), FFlagExpChatUseProximityStore (val)
    -- upvalues: ExpChatShared (val), Roact (val), Otter (val), isBorderlessBubbleChatEnabled (val)
    -- upvalues: getBorderlessBubbleChatRenderDistance (val), Players (val), VoiceIndicator (val)
    -- upvalues: GetMessagesStore (val), FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
    local v1, v2
    local v3 = nil
    local v4 = nil

    if GlobalFlags.AvatarChatEnabled then
        v3 = a1.props.selfViewListenerChanged.getSelfViewVisibility()
        v4 = u124
            or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All)
                or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView)
    end

    if FFlagExpChatUseProximityStore then
        local v5
        local context = ExpChatShared.context
        a1.ProximityStore = context and context.proximityStore
        v2, v5 = Roact.createBinding(100)
        a1.invisibleCount = v2
        a1.setInvisibleCount = v5
        v2, v5 = Roact.createBinding(false)
        a1.renderDistanceBinding = v2
        a1.updateRenderDistanceBinding = v5
        v2, v5 = Roact.createBinding(false)
        a1.maximizeDistanceBinding = v2
        a1.updateMaximizeDistanceBinding = v5
    end

    a1:setState({
        isInsideRenderDistance = false,
        isInsideMaximizeDistance = false,
        voiceTimedOut = false,
        voiceStateCounter = 0,
        savedChatSettings = a1.props.chatSettings,
        selfViewOpen = v3,
        selfViewEnabled = v4,
        filteredMessages = {},
    })

    a1.isMounted = false
    v1, v2 = Roact.createBinding((Vector3.new()))
    a1.offset = v1
    a1.updateOffset = v2
    a1.offsetMotor = Otter.createSingleMotor(0)

    a1.offsetMotor:onStep(function(a1_2) -- Line: 125; upvalues: a1 (val)
        a1.updateOffset((Vector3.new(0, a1_2, 0)))
    end)

    a1.offsetGoal = 0

    if isBorderlessBubbleChatEnabled() then
        v1, v2 = Roact.createBinding(0)
        a1.borderlessDistanceTransparency = v1
        a1.updateBorderlessDistanceTransparency = v2
        v1, v2 = Roact.createBinding(getBorderlessBubbleChatRenderDistance(a1.props.chatSettings))
        a1.borderlessBillboardMaxDistance = v1
        a1.updateBorderlessBillboardMaxDistance = v2
        a1.isInsideBorderlessRenderDistance = nil
        a1.borderlessDistanceFadeConnection = nil
    end

    v1, v2 = Roact.createBinding(nil)
    a1.adorneeBinding = v1
    a1.updateAdorneeBinding = v2
    v1, v2 = Roact.createBinding(nil)
    a1.localAdorneeBinding = v1
    a1.updateLocalAdorneeBinding = v2

    if FFlagExpChatUseProximityStore then
        v1, v2 = Roact.createBinding(false)
        a1.voiceTimedOutBinding = v1
        a1.setVoiceTimedOutBinding = v2
    end

    a1.heartbeatCount = 0
    a1.lastDistanceUpdate = 0

    function a1.onLastBubbleFadeOut() -- Line: 150; upvalues: isBorderlessBubbleChatEnabled (upval), a1 (val)
        if isBorderlessBubbleChatEnabled()
            and a1.isMounted
            and a1.state.isShowingBorderlessBubbleChat then
            a1:setState({isShowingBorderlessBubbleChat = false})
        end

        if a1.props.onFadeOut and not a1.isFadingOut then
            a1.isFadingOut = true
            a1.props.onFadeOut(a1.props.userId)
        end
    end

    function a1.wrappedOnClickVoiceIndicator(a1_2, a2) -- Line: 164; upvalues: a1 (val)
        return a1.props.onClickedVoiceIndicator(a1_2, a2, "bubblechat")
    end

    local LocalPlayer = Players.LocalPlayer
    local u128 = if not LocalPlayer then
        "SpeakerDark"
    else
        if a1.props.userId == tostring(LocalPlayer.UserId) then "MicDark" else "SpeakerDark"

    function a1.renderInsert() -- Line: 172; upvalues: Roact (upval), VoiceIndicator (upval), a1 (val), u128 (val)
        return Roact.createElement(
            VoiceIndicator,
            {
                userId = a1.props.userId,
                getIcon = a1.props.getIconVoiceIndicator,
                onClicked = a1.wrappedOnClickVoiceIndicator,
                iconStyle = u128,
            }
        )
    end

    if GlobalFlags.AvatarChatEnabled then
        local selfViewVisibilityUpdatedSignal = a1.props.selfViewListenerChanged.selfViewVisibilityUpdatedSignal
        local getSelfViewVisibility = a1.props.selfViewListenerChanged.getSelfViewVisibility
        a1.selfViewConnection = selfViewVisibilityUpdatedSignal:connect(function()
            -- Line: 185
            -- upvalues: a1 (val), getSelfViewVisibility (val)
            a1:setState({selfViewOpen = getSelfViewVisibility()})
        end)
    end

    a1.MessagesStore = GetMessagesStore(false)

    if FFlagExpChatUseChatConfigStore then
        a1.ChatConfigurationStore = GetChatConfigurationStore(false)
    end
end

function v3:checkCounterForTimeout(a2) -- Line: 200; upvalues: Players (val), FFlagExpChatUseProximityStore (val)
    if Players.LocalPlayer
        and self.props.userId ~= tostring(Players.LocalPlayer.UserId)
        and self.state.lastVoiceState ~= "Talking"
        and self.state.voiceStateCounter ~= a2 then
        local voiceStateCounter = self.state.voiceStateCounter
        delay(
            1,
            function()
                -- Line: 210
                -- upvalues: self (val), voiceStateCounter (val), FFlagExpChatUseProximityStore (upval)
                if self.state.voiceStateCounter == voiceStateCounter and self.isMounted then
                    if FFlagExpChatUseProximityStore then
                        self.setVoiceTimedOutBinding(true)
                        return
                    end

                    self:setState({voiceTimedOut = true})
                end
            end
        )
    end
end

function v3:getVerticalOffset() -- Line: 225
    local v1 = self:getEffectiveAdornee(false)

    if v1 and v1:IsA("Model") then
        local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
        local v2 = getAdorneeInstance(v1, self.state.savedChatSettings.AdorneeName)

        if not v2 then
            return BoundingBox_2.Y / 2
        end

        if not v2:IsA("BasePart") then
            return 0
        end

        local v3 = BoundingBox:PointToObjectSpace(v2.Position)

        return BoundingBox_2.Y / 2 - v3.Y
    end

    if v1 and v1:IsA("BasePart") then
        return v1.Size.Y / 2
    end

    return 0
end

function getAdorneeInstance(self, a2) -- Line: 249; types: self: userdata?, a2: string
    if not self then
        return nil
    end

    if not self:IsA("Model") then
        if not self:IsA("BasePart") and not self:IsA("Attachment") then
            return nil
        end

        return self
    end

    local PrimaryPart = self:FindFirstChild(a2, true) or self.PrimaryPart

    if PrimaryPart and not PrimaryPart:IsA("BasePart") and not PrimaryPart:IsA("Attachment") then
        return nil
    end

    return PrimaryPart
end

function v3:getEffectiveAdornee(a2)
    -- Line: 265
    -- upvalues: FFlagExpChatUseAdorneeStore (val), ExpChatShared (val)
    -- types: self: table, a2: boolean?
    if not FFlagExpChatUseAdorneeStore then
        return self.props.adornee
    end

    local context = ExpChatShared.context
    local adorneeStore = context and context.adorneeStore

    if adorneeStore and self.props.userId then
        local v1 = adorneeStore.getAdornee(self.props.userId)

        if v1 then
            local v2 = v1(a2 or false)

            if v2 then
                return v2
            end
        end
    end

    return self.props.partOrModel
end

function v3:shouldRenderCaret() -- Line: 286; upvalues: FFlagExpChatUseChatConfigStore (val)
    local savedChatSettings = if not FFlagExpChatUseChatConfigStore then
        self.state.savedChatSettings
    else
        self.ChatConfigurationStore.getBubbleChatSettings(false)
    return savedChatSettings.TailVisible and not self:shouldRenderPlayerButtons()
end

function v3:shouldRenderCaretNew(a2) -- Line: 294
    return self.state.savedChatSettings.TailVisible
        and not self:shouldRenderPlayerButtonsNew(a2)
end

function v3:shouldRenderPlayerButtons()
    -- Line: 300
    -- upvalues: Players (val), FFlagExpChatUseProximityStore (val), VRService (val), GlobalFlags (val)
    if self.props.voiceEnabled and self.props.isVoiceUIVisible then
        local v1 = if not Players.LocalPlayer then
            false
        else
            self.props.userId == tostring(Players.LocalPlayer.UserId)

        if not FFlagExpChatUseProximityStore then
            if v1 then
                if not VRService.VREnabled and not GlobalFlags.ChromeEnabled then
                    if not self.state.selfViewOpen then
                        return true
                    end

                    return false
                end

                return false
            end

            return self.props.voiceEnabled and not self.state.voiceTimedOut
        end

        if v1 and not self.props.testMode then
            if not VRService.VREnabled and not GlobalFlags.ChromeEnabled then
                if not self.state.selfViewOpen then
                    return true
                end

                return false
            end

            return false
        end

        return self.props.voiceEnabled and not self.state.voiceTimedOut
    end

    return false
end

function v3:shouldRenderPlayerButtonsNew(a2) -- Line: 344; upvalues: Players (val), VRService (val), GlobalFlags (val)
    if self.props.voiceEnabled and self.props.isVoiceUIVisible then
        if not (if not Players.LocalPlayer then
            false
        else
            self.props.userId == tostring(Players.LocalPlayer.UserId)) then
            if a2 == nil then
                return self.props.voiceEnabled and not self.state.voiceTimedOut
            end

            return self.props.voiceEnabled and not a2
        end

        if not VRService.VREnabled and not GlobalFlags.ChromeEnabled then
            if not self.state.selfViewOpen then
                return true
            end

            return false
        end

        return false
    end

    return false
end

local function messagesHaveChanged(a1, a2) -- Line: 375
    local v1 = #a1
    local v2 = #a2

    if v1 == 0 and v2 == 0 then
        return false
    end

    if v1 ~= v2 then
        return true
    end

    for i, j in a1 do
        if j.messageId ~= a2[i].messageId or j.text ~= a2[i].text then
            return true
        end
    end

    return false
end

local u212 = {filteredMessages = true}

function v3.shouldComponentUpdate(a1, a2, a3)
    -- Line: 396
    -- upvalues: FFlagExpChatUseProximityStore (val), messagesHaveChanged (val), tutils (val), u212 (val)
    if not FFlagExpChatUseProximityStore
        and a1.state.isInsideRenderDistance ~= a3.isInsideRenderDistance
        and not a3.isInsideRenderDistance then
        return false
    end

    if messagesHaveChanged(a1.state.filteredMessages, a3.filteredMessages) then
        return true
    end

    return not tutils.shallowEqual(a2, a1.props, u212)
        or not tutils.shallowEqual(a3, a1.state, u212)
end

function v3:cancelBorderlessDistanceFade() -- Line: 415
    if self.borderlessDistanceFadeConnection then
        self.borderlessDistanceFadeConnection:Disconnect()

        self.borderlessDistanceFadeConnection = nil
    end
end

function v3:setBorderlessDistanceVisible(a2)
    -- Line: 422
    -- upvalues: UserGameSettings (val), RunService (val)
    -- types: self: table, a2: boolean
    if self.isInsideBorderlessRenderDistance == a2 then
        return
    end

    self.isInsideBorderlessRenderDistance = a2
    self:cancelBorderlessDistanceFade()

    local u7 = if not a2 then 1 else 0

    if self.borderlessBillboardMaxDistance:getValue() ~= (1 / 0) then
        self.updateBorderlessDistanceTransparency(u7)
        self.updateBorderlessBillboardMaxDistance((1 / 0))

        return
    end

    local u23 = self.borderlessDistanceTransparency:getValue()

    if u23 == u7 then
        return
    end

    if self.state.isShowingBorderlessBubbleChat and not UserGameSettings.ReducedMotion then
        local u28 = 0
        self.borderlessDistanceFadeConnection = RunService.RenderStepped:Connect(function(a1)
            -- Line: 448
            -- upvalues: u28 (ref), self (val), u23 (val), u7 (val)
            u28 = u28 + a1
            local v1 = math.min(u28 / 0.25, 1)

            self.updateBorderlessDistanceTransparency(u23 + (u7 - u23) * v1)

            if v1 == 1 then
                self:cancelBorderlessDistanceFade()
            end
        end)

        return
    end

    self.updateBorderlessDistanceTransparency(u7)
end

function v3.render(a1)
    -- Line: 460
    -- upvalues: FFlagExpChatUseChatConfigStore (val), FFlagExpChatUseAdorneeStore (val), Players (val), u68 (val)
    -- upvalues: isBorderlessBubbleChatEnabled (val), FFlagExpChatUseProximityStore (val), u157 (val), Roact (val)
    -- upvalues: GlobalFlags (val), u165 (val), PlayerButtons (val), BlankBubble (val), BubbleChatList (val)
    -- upvalues: ChatBubbleDistant (val)
    local LocalPlayerStudsOffset, adorneeBinding, borderlessBillboardMaxDistance, borderlessDistanceTransparency,
        borderlessDistanceTransparency_2, clientSettings, createElement_10, createElement_11, createElement_12,
        createElement_13, createElement_14, createElement_7, createElement_8, createElement_9, filteredMessages,
        renderInsert, savedChatSettings, u40, u61, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15,
        v16, voiceEnabled
    local dispatch = 0

    while true do
        if dispatch < 71 then
            if dispatch < 35 then
                if dispatch < 17 then
                    if dispatch < 8 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    dispatch = if not FFlagExpChatUseChatConfigStore then 2 else 1
                                else
                                    savedChatSettings = a1.ChatConfigurationStore.getBubbleChatSettings(false)
                                    dispatch = 3
                                end
                            elseif dispatch < 3 then
                                savedChatSettings = a1.state.savedChatSettings
                                dispatch = 3
                            else
                                dispatch = if not FFlagExpChatUseAdorneeStore then 5 else 4
                            end
                        elseif dispatch < 6 then
                            if dispatch < 5 then
                                adorneeBinding = a1.adorneeBinding
                                dispatch = 7
                            else
                                adorneeBinding = a1.props.adornee
                                dispatch = if adorneeBinding then 7 else 6
                            end
                        elseif dispatch < 7 then
                            adorneeBinding = a1.props.partOrModel
                            dispatch = 7
                        else
                            dispatch = if not FFlagExpChatUseAdorneeStore then 9 else 8
                        end
                    elseif dispatch < 12 then
                        if dispatch < 10 then
                            v13 = if dispatch < 9 then
                                a1.adorneeBinding:map(function(a1_2) -- Line: 470; upvalues: a1 (val)
                                    return getAdorneeInstance(a1_2, a1.state.savedChatSettings.AdorneeName)
                                end)
                            else
                                getAdorneeInstance(adorneeBinding, a1.state.savedChatSettings.AdorneeName)
                            dispatch = 10
                        else
                            dispatch = if dispatch < 11 then
                                if not Players.LocalPlayer then 15 else 11
                            else
                                if a1.props.userId
                                    == tostring(Players.LocalPlayer.UserId) then
                                    13
                                else
                                    12
                        end
                    elseif dispatch < 14 then
                        u40 = not (dispatch < 13)
                        dispatch = 14
                    elseif dispatch < 15 then
                        dispatch = 16
                    elseif dispatch < 16 then
                        u40 = false
                        dispatch = 16
                    else
                        dispatch = if FFlagExpChatUseAdorneeStore then 19 else 17
                    end
                elseif dispatch < 26 then
                    if dispatch < 21 then
                        if dispatch < 19 then
                            if not (dispatch < 18) then
                                u68:trace("No adornee for {}", a1.state.shortId)
                                return
                            end

                            dispatch = if v13 then 19 else 18
                        elseif dispatch < 20 then
                            u61 = isBorderlessBubbleChatEnabled()
                            dispatch = if not u61 then 23 else 20
                        else
                            dispatch = if a1.state.isShowingBorderlessBubbleChat == true then 22 else 21
                        end
                    elseif dispatch < 23 then
                        u61 = not (dispatch < 22)
                        dispatch = 23
                    elseif dispatch < 24 then
                        v14 = u61
                        dispatch = if not v14 then 27 else 24
                    elseif dispatch < 25 then
                        dispatch = if (a1.borderlessDistanceTransparency:getValue()) < 1 then 26 else 25
                    else
                        v14 = false
                        dispatch = 27
                    end
                elseif dispatch < 30 then
                    if not (dispatch < 28) then
                        dispatch = if dispatch < 29 then
                            if a1.renderDistanceBinding:getValue() then 31 else 29
                        else
                            if a1.props.testMode then 31 else 30
                    elseif dispatch < 27 then
                        v14 = true
                        dispatch = 27
                    else
                        dispatch = if not FFlagExpChatUseProximityStore then 35 else 28
                    end
                elseif dispatch < 32 then
                    if dispatch < 31 then
                        dispatch = if not v14 then 32 else 31
                    else
                        a1.setInvisibleCount(0)

                        dispatch = 38
                    end
                elseif dispatch < 33 then
                    dispatch = if not (u157 < (a1.invisibleCount:getValue())) then 34 else 33
                elseif dispatch < 34 then
                    return
                else
                    a1.setInvisibleCount(a1.invisibleCount:getValue() + 1)

                    dispatch = 38
                end
            elseif dispatch < 53 then
                if dispatch < 44 then
                    if dispatch < 39 then
                        if dispatch < 37 then
                            dispatch = if dispatch < 36 then
                                if a1.state.isInsideRenderDistance then 38 else 36
                            else
                                if v14 then 38 else 37
                        elseif dispatch < 38 then
                            return
                        else
                            v15 = nil
                            dispatch = if not FFlagExpChatUseProximityStore then 40 else 39
                        end
                    elseif dispatch < 41 then
                        if dispatch < 40 then
                            v15 = Roact.joinBindings({
                                renderDistance = a1.renderDistanceBinding,
                                maximizeDistance = a1.maximizeDistanceBinding,
                            }):map(function(a1) -- Line: 523
                                return {
                                    isInsideMaximizeDistance = a1.maximizeDistance,
                                    isDistant = not a1.maximizeDistance,
                                }
                            end)
                            dispatch = 40
                        else
                            v16 = {}
                            filteredMessages = a1.state.filteredMessages
                            dispatch = if not filteredMessages then 44 else 41
                        end
                    elseif dispatch < 42 then
                        dispatch = if #a1.state.filteredMessages > 0 then 43 else 42
                    else
                        filteredMessages = not (dispatch < 43)
                        dispatch = 44
                    end
                elseif dispatch < 48 then
                    if not (dispatch < 46) then
                        dispatch = if dispatch < 47 then
                            if not GlobalFlags.AvatarChatEnabled then 51 else 47
                        else
                            if not u40 then 51 else 48
                    elseif dispatch < 45 then
                        voiceEnabled = a1.props.voiceEnabled
                        dispatch = if not voiceEnabled then 46 else 45
                    else
                        voiceEnabled = not a1.state.voiceTimedOut
                        dispatch = 46
                    end
                elseif dispatch < 50 then
                    if dispatch < 49 then
                        v1 = voiceEnabled
                        dispatch = if not v1 then 50 else 49
                    else
                        v1 = not a1.state.selfViewOpen
                        dispatch = 50
                    end
                elseif dispatch < 51 then
                    voiceEnabled = v1
                    dispatch = 51
                else
                    dispatch = if dispatch < 52 then
                        if not GlobalFlags.ChromeEnabled then 54 else 52
                    else
                        if not u40 then 54 else 53
                end
            elseif dispatch < 62 then
                if dispatch < 57 then
                    if dispatch < 55 then
                        if dispatch < 54 then
                            voiceEnabled = false
                            dispatch = 54
                        else
                            v1 = voiceEnabled
                            dispatch = if not v1 then 57 else 55
                        end
                    elseif dispatch < 56 then
                        v1 = not GlobalFlags.AvatarChatEnabled
                        dispatch = if not v1 then 57 else 56
                    else
                        v1 = not GlobalFlags.ChromeEnabled
                        dispatch = 57
                    end
                elseif dispatch < 59 then
                    if dispatch < 58 then
                        dispatch = if not voiceEnabled then 59 else 58
                    else
                        renderInsert = a1.renderInsert
                        dispatch = 60
                    end
                elseif dispatch < 60 then
                    renderInsert = nil
                    dispatch = 60
                elseif dispatch < 61 then
                    v2 = u165
                    v3 = nil
                    dispatch = if not FFlagExpChatUseProximityStore then 62 else 61
                else
                    v3 = a1.voiceTimedOutBinding:map(function(a1_2)
                        -- Line: 554
                        -- upvalues: a1 (val), GlobalFlags (upval), u40 (val)
                        local voiceEnabled = a1.props.voiceEnabled and not a1_2

                        if GlobalFlags.AvatarChatEnabled and u40 then
                            voiceEnabled = voiceEnabled and not a1.state.selfViewOpen
                        end

                        if GlobalFlags.ChromeEnabled and u40 then
                            voiceEnabled = false
                        end

                        return voiceEnabled
                    end)
                    dispatch = 62
                end
            elseif dispatch < 66 then
                if not (dispatch < 64) then
                    dispatch = if dispatch < 65 then
                        if GlobalFlags.AvatarChatEnabled then 66 else 65
                    else
                        if not GlobalFlags.ChromeEnabled then 71 else 66
                elseif dispatch < 63 then
                    clientSettings = a1.props.clientSettings
                    dispatch = if not FFlagExpChatUseProximityStore then 74 else 63
                else
                    dispatch = if a1.props.testMode then 66 else 64
                end
            elseif dispatch < 68 then
                if dispatch < 67 then
                    v4 = {LayoutOrder = 2}
                    dispatch = if not FFlagExpChatUseProximityStore then 69 else 67
                else
                    dispatch = if a1.props.testMode then 69 else 68
                end
            elseif dispatch < 69 then
                v5 = a1.voiceTimedOutBinding:map(function(a1_2) -- Line: 572; upvalues: a1 (val)
                    return a1:shouldRenderPlayerButtonsNew(a1_2)
                end)
                dispatch = 70
            elseif dispatch < 70 then
                v5 = a1:shouldRenderPlayerButtons()
                dispatch = 70
            else
                v4.Visible = v5
                v4.chatSettings = a1.props.chatSettings
                v4.isInsideMaximizeDistance = v15:map(function(a1) -- Line: 577
                    return a1.isInsideMaximizeDistance
                end)
                v4.isLocalPlayer = u40
                v4.userId = a1.props.userId
                v4.getIcon = a1.props.getIconVoiceIndicator
                v4.hasCameraPermissions = a1.props.hasCameraPermissions
                v4.hasMicPermissions = a1.props.hasMicPermissions
                v4.onClickedVoiceIndicator = a1.wrappedOnClickVoiceIndicator
                v4.onClickedCameraIndicator = a1.props.onClickedCameraIndicator
                v4.voiceEnabled = a1.props.voiceEnabled
                v4.displayCameraDeniedToast = a1.props.displayCameraDeniedToast
                v4.isCamEnabledForUserAndPlace = a1.props.isCamEnabledForUserAndPlace
                v4.setCameraPermissionStateFromControl = a1.props.setCameraPermissionStateFromControl
                v4.getPermissions = a1.props.getPermissions
                v4.isCameraOnlyUser = a1.props.isCameraOnlyUser
                v4.isVoiceServiceInitialized = a1.props.isVoiceServiceInitialized
                v16.PlayerButtons = Roact.createElement(PlayerButtons, v4)
                v16.listLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Bottom,
                        Padding = UDim.new(0, 8),
                    }
                )
                v16.padding = Roact.createElement(
                    "UIPadding",
                    {PaddingBottom = UDim.new(0, 8)}
                )
                dispatch = 81
            end
        elseif dispatch < 106 then
            if dispatch < 88 then
                if dispatch < 79 then
                    if dispatch < 75 then
                        if dispatch < 73 then
                            dispatch = if dispatch < 72 then
                                if not voiceEnabled then 81 else 72
                            else
                                if filteredMessages ~= false then 81 else 73
                        elseif dispatch < 74 then
                            v16.VoiceBubble = Roact.createElement(
                                BlankBubble,
                                {
                                    chatSettings = savedChatSettings,
                                    userId = a1.props.userId,
                                    renderInsert = renderInsert,
                                    insertSize = v2,
                                    isDistant = not a1.state.isInsideMaximizeDistance,
                                    clientSettings = clientSettings,
                                }
                            )
                            dispatch = 81
                        else
                            dispatch = if GlobalFlags.AvatarChatEnabled then 76 else 75
                        end
                    elseif dispatch < 77 then
                        dispatch = if dispatch < 76 then
                            if not GlobalFlags.ChromeEnabled then 78 else 76
                        else
                            if not a1:shouldRenderPlayerButtons() then 81 else 77
                    elseif dispatch < 78 then
                        v16.PlayerButtons = Roact.createElement(
                            PlayerButtons,
                            {
                                LayoutOrder = 2,
                                chatSettings = a1.props.chatSettings,
                                isInsideMaximizeDistance = a1.state.isInsideMaximizeDistance,
                                isLocalPlayer = u40,
                                userId = a1.props.userId,
                                getIcon = a1.props.getIconVoiceIndicator,
                                hasCameraPermissions = a1.props.hasCameraPermissions,
                                hasMicPermissions = a1.props.hasMicPermissions,
                                onClickedVoiceIndicator = a1.wrappedOnClickVoiceIndicator,
                                onClickedCameraIndicator = a1.props.onClickedCameraIndicator,
                                voiceEnabled = a1.props.voiceEnabled,
                                displayCameraDeniedToast = a1.props.displayCameraDeniedToast,
                                isCamEnabledForUserAndPlace = a1.props.isCamEnabledForUserAndPlace,
                                setCameraPermissionStateFromControl = a1.props.setCameraPermissionStateFromControl,
                                getPermissions = a1.props.getPermissions,
                                isCameraOnlyUser = a1.props.isCameraOnlyUser,
                                isVoiceServiceInitialized = a1.props.isVoiceServiceInitialized,
                            }
                        )
                        v16.listLayout = Roact.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                                Padding = UDim.new(0, 8),
                            }
                        )
                        v16.padding = Roact.createElement(
                            "UIPadding",
                            {PaddingBottom = UDim.new(0, 8)}
                        )
                        dispatch = 81
                    else
                        dispatch = if not voiceEnabled then 81 else 79
                    end
                elseif dispatch < 83 then
                    if dispatch < 81 then
                        if dispatch < 80 then
                            dispatch = if filteredMessages ~= false then 81 else 80
                        else
                            v16.VoiceBubble = Roact.createElement(
                                BlankBubble,
                                {
                                    chatSettings = savedChatSettings,
                                    userId = a1.props.userId,
                                    renderInsert = renderInsert,
                                    insertSize = v2,
                                    isDistant = not a1.state.isInsideMaximizeDistance,
                                    clientSettings = clientSettings,
                                }
                            )
                            dispatch = 81
                        end
                    elseif dispatch < 82 then
                        dispatch = if not u61 then 83 else 82
                    else
                        v16.PlayerButtons = nil
                        dispatch = 83
                    end
                elseif dispatch < 85 then
                    if dispatch < 84 then
                        v4 = a1:shouldRenderCaret()
                        dispatch = if not FFlagExpChatUseProximityStore then 103 else 84
                    else
                        createElement_7 = Roact.createElement
                        v7 = {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 1),
                            Visible = v15:map(function(a1) -- Line: 685; upvalues: u61 (val)
                                return a1.isInsideMaximizeDistance or u61
                            end),
                        }
                        v8 = {}
                        createElement_8 = Roact.createElement
                        v10 = BubbleChatList
                        v11 = {
                            userId = a1.props.userId,
                            isVisible = v15:map(function(a1) -- Line: 691; upvalues: u61 (val)
                                return a1.isInsideMaximizeDistance or u61
                            end),
                            onLastBubbleFadeOut = a1.onLastBubbleFadeOut,
                            chatSettings = savedChatSettings,
                        }
                        dispatch = if not v1 then 86 else 85
                    end
                elseif dispatch < 86 then
                    v12 = renderInsert
                    dispatch = 87
                elseif dispatch < 87 then
                    v12 = nil
                    dispatch = 87
                else
                    v11.renderFirstInsert = v12
                    v11.insertSize = v2
                    v11.messages = a1.state.filteredMessages
                    v11.clientSettings = clientSettings
                    v11.isTextChatServiceOn = a1.props.isTextChatServiceOn
                    v11.showCaret = a1.voiceTimedOutBinding:map(function(a1_2) -- Line: 701; upvalues: a1 (val)
                        return a1:shouldRenderCaretNew(a1_2)
                    end)
                    dispatch = if not isBorderlessBubbleChatEnabled() then 89 else 88
                end
            elseif dispatch < 97 then
                if dispatch < 92 then
                    if dispatch < 90 then
                        v12 = if dispatch < 89 then
                            v15:map(function(a1) -- Line: 705
                                return a1.isDistant
                            end)
                        else
                            nil
                        dispatch = 90
                    elseif dispatch < 91 then
                        v11.isDistant = v12
                        dispatch = if not isBorderlessBubbleChatEnabled() then 92 else 91
                    else
                        borderlessDistanceTransparency = a1.borderlessDistanceTransparency
                        dispatch = 93
                    end
                elseif dispatch < 94 then
                    if dispatch < 93 then
                        borderlessDistanceTransparency = nil
                        dispatch = 93
                    else
                        v11.borderlessDistanceTransparency = borderlessDistanceTransparency
                        v8.BubbleChatList = createElement_8(v10, v11)
                        v16.BubbleChatListContainer = createElement_7("Frame", v7, v8)
                        dispatch = if not filteredMessages then 124 else 94
                    end
                elseif dispatch < 95 then
                    dispatch = if u61 then 124 else 95
                elseif dispatch < 96 then
                    createElement_9 = Roact.createElement
                    v7 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        Visible = v15:map(function(a1) -- Line: 719
                            return not a1.isInsideMaximizeDistance
                        end),
                    }
                    v8 = {}
                    createElement_10 = Roact.createElement
                    v10 = ChatBubbleDistant
                    v11 = {}
                    v12 = not a1.state.filteredMessages
                    dispatch = if v12 then 99 else 96
                else
                    dispatch = if #a1.state.filteredMessages == 0 then 98 else 97
                end
            elseif dispatch < 101 then
                if dispatch < 99 then
                    v12 = not (dispatch < 98)
                    dispatch = 99
                elseif dispatch < 100 then
                    v11.fadingOut = v12
                    v11.onFadeOut = a1.onLastBubbleFadeOut
                    v11.chatSettings = savedChatSettings
                    dispatch = if not v1 then 101 else 100
                else
                    v12 = renderInsert
                    dispatch = 102
                end
            elseif dispatch < 103 then
                if dispatch < 102 then
                    v12 = nil
                    dispatch = 102
                else
                    v11.renderInsert = v12
                    v11.insertSize = v2
                    v11.clientSettings = clientSettings
                    v11.showCaret = a1.voiceTimedOutBinding:map(function(a1_2) -- Line: 730; upvalues: a1 (val)
                        return a1:shouldRenderCaretNew(a1_2)
                    end)
                    v8.DistantBubble = createElement_10(v10, v11)
                    v16.DistantBubbleContainer = createElement_9("Frame", v7, v8)
                    dispatch = 124
                end
            elseif dispatch < 104 then
                dispatch = if a1.state.isInsideMaximizeDistance then 105 else 104
            elseif dispatch < 105 then
                dispatch = if not u61 then 115 else 105
            else
                createElement_12 = Roact.createElement
                v6 = BubbleChatList
                v7 = {
                    userId = a1.props.userId,
                    isVisible = a1.state.isInsideMaximizeDistance or u61,
                    onLastBubbleFadeOut = a1.onLastBubbleFadeOut,
                    chatSettings = savedChatSettings,
                }
                dispatch = if not v1 then 107 else 106
            end
        elseif dispatch < 124 then
            if dispatch < 115 then
                if dispatch < 110 then
                    if dispatch < 108 then
                        v8 = if dispatch < 107 then renderInsert else nil
                        dispatch = 108
                    elseif dispatch < 109 then
                        v7.renderFirstInsert = v8
                        v7.insertSize = v2
                        v7.messages = a1.state.filteredMessages
                        v7.clientSettings = clientSettings
                        v7.isTextChatServiceOn = a1.props.isTextChatServiceOn
                        v7.showCaret = v4
                        dispatch = if not isBorderlessBubbleChatEnabled() then 110 else 109
                    else
                        v8 = not a1.state.isInsideMaximizeDistance
                        dispatch = 111
                    end
                elseif dispatch < 112 then
                    if dispatch < 111 then
                        v8 = nil
                        dispatch = 111
                    else
                        v7.isDistant = v8
                        dispatch = if not isBorderlessBubbleChatEnabled() then 113 else 112
                    end
                elseif dispatch < 113 then
                    borderlessDistanceTransparency_2 = a1.borderlessDistanceTransparency
                    dispatch = 114
                elseif dispatch < 114 then
                    borderlessDistanceTransparency_2 = nil
                    dispatch = 114
                else
                    v7.borderlessDistanceTransparency = borderlessDistanceTransparency_2
                    v16.BubbleChatList = createElement_12(v6, v7)
                    dispatch = 124
                end
            elseif dispatch < 119 then
                if dispatch < 117 then
                    if dispatch < 116 then
                        dispatch = if not filteredMessages then 124 else 116
                    else
                        createElement_11 = Roact.createElement
                        v6 = ChatBubbleDistant
                        v7 = {}
                        v8 = not a1.state.filteredMessages
                        dispatch = if v8 then 120 else 117
                    end
                elseif dispatch < 118 then
                    dispatch = if #a1.state.filteredMessages == 0 then 119 else 118
                else
                    v8 = false
                    dispatch = 120
                end
            elseif dispatch < 121 then
                if dispatch < 120 then
                    v8 = true
                    dispatch = 120
                else
                    v7.fadingOut = v8
                    v7.onFadeOut = a1.onLastBubbleFadeOut
                    v7.chatSettings = savedChatSettings
                    dispatch = if not v1 then 122 else 121
                end
            elseif dispatch < 122 then
                v8 = renderInsert
                dispatch = 123
            elseif dispatch < 123 then
                v8 = nil
                dispatch = 123
            else
                v7.renderInsert = v8
                v7.insertSize = v2
                v7.clientSettings = clientSettings
                v7.showCaret = v4
                v16.DistantBubble = createElement_11(v6, v7)
                dispatch = 124
            end
        elseif dispatch < 133 then
            if dispatch < 128 then
                if dispatch < 126 then
                    if dispatch < 125 then
                        dispatch = if not u40 then 126 else 125
                    else
                        LocalPlayerStudsOffset = savedChatSettings.LocalPlayerStudsOffset
                        dispatch = if LocalPlayerStudsOffset then 127 else 126
                    end
                elseif dispatch < 127 then
                    LocalPlayerStudsOffset = Vector3.new(0, 1, 0.10000000149011612)
                    dispatch = 127
                else
                    dispatch = if not FFlagExpChatUseProximityStore then 135 else 128
                end
            elseif dispatch < 130 then
                if dispatch < 129 then
                    createElement_13 = Roact.createElement
                    v8 = {ResetOnSpawn = false, Adornee = v13}
                    dispatch = if not GlobalFlags.AvatarChatEnabled then 130 else 129
                else
                    v9 = a1.voiceTimedOutBinding:map(function(a1_2) -- Line: 777; upvalues: a1 (val)
                        return a1:shouldRenderPlayerButtonsNew(a1_2)
                    end)
                    dispatch = 131
                end
            elseif dispatch < 131 then
                v9 = v3:map(function(a1) -- Line: 780
                    return a1
                end)
                dispatch = 131
            elseif dispatch < 132 then
                v8.Active = v9
                v8.Size = UDim2.fromOffset(500, 200)
                v8.SizeOffset = Vector2.new(0, 0.5)
                v8.StudsOffset = LocalPlayerStudsOffset
                    + Vector3.new(0, savedChatSettings.VerticalStudsOffset, 0)
                v8.StudsOffsetWorldSpace = a1.offset
                dispatch = if not u61 then 133 else 132
            else
                v9 = Roact.joinBindings({
                    renderDistance = a1.renderDistanceBinding,
                    borderlessDistanceTransparency = a1.borderlessDistanceTransparency,
                    borderlessBillboardMaxDistance = a1.borderlessBillboardMaxDistance,
                }):map(function(a1) -- Line: 793
                    if not a1.renderDistance and not (a1.borderlessDistanceTransparency < 1) then
                        return 0
                    end

                    return a1.borderlessBillboardMaxDistance
                end)
                dispatch = 134
            end
        elseif dispatch < 137 then
            if dispatch < 135 then
                if not (dispatch < 134) then
                    v8.MaxDistance = v9
                    return createElement_13("BillboardGui", v8, v16)
                end

                v9 = a1.renderDistanceBinding:map(function(a1) -- Line: 798
                    if a1 then
                        return (1 / 0)
                    end

                    return 0
                end)
                dispatch = 134
            elseif dispatch < 136 then
                createElement_14 = Roact.createElement
                v8 = {ResetOnSpawn = false, Adornee = v13}
                dispatch = if not GlobalFlags.AvatarChatEnabled then 137 else 136
            else
                v9 = a1:shouldRenderPlayerButtons()
                dispatch = 138
            end
        elseif dispatch < 139 then
            if dispatch < 138 then
                v9 = voiceEnabled
                dispatch = 138
            else
                v8.Active = v9
                v8.Size = UDim2.fromOffset(500, 200)
                v8.SizeOffset = Vector2.new(0, 0.5)
                v8.StudsOffset = LocalPlayerStudsOffset
                    + Vector3.new(0, savedChatSettings.VerticalStudsOffset, 0)
                v8.StudsOffsetWorldSpace = a1.offset
                dispatch = if not u61 then 140 else 139
            end
        else
            if dispatch < 140 then
                borderlessBillboardMaxDistance = a1.borderlessBillboardMaxDistance
            else
                if not (dispatch < 141) then
                    v8.MaxDistance = borderlessBillboardMaxDistance
                    return createElement_14("BillboardGui", v8, v16)
                end

                borderlessBillboardMaxDistance = nil
            end

            dispatch = 141
        end
    end
end

function v3.didUpdate(a1, a2, a3) -- Line: 816; upvalues: FFlagExpChatUseProximityStore (val)
    if not FFlagExpChatUseProximityStore then
        if not a1.state.filteredMessages then
            if not a1.state.isInsideRenderDistance then
                a1.onLastBubbleFadeOut()
            end
        elseif #a1.state.filteredMessages == 0 and not a1.state.isInsideRenderDistance then
            a1.onLastBubbleFadeOut()
        end
    elseif not a1.state.filteredMessages then
        if not a1.renderDistanceBinding:getValue() then
            a1.onLastBubbleFadeOut()
        end
    elseif #a1.state.filteredMessages == 0 and not a1.renderDistanceBinding:getValue() then
        a1.onLastBubbleFadeOut()
    end

    if a1.state.filteredMessages and #a1.state.filteredMessages > 0 then
        a1.isFadingOut = false
    end

    if FFlagExpChatUseProximityStore and a1.state.voiceStateCounter ~= a3.voiceStateCounter then
        a1.setVoiceTimedOutBinding(false)
    end

    a1:checkCounterForTimeout(a3.voiceStateCounter)
end

function v3.didMount(a1)
    -- Line: 847
    -- upvalues: createEffect (val), FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
    -- upvalues: isBorderlessBubbleChatEnabled (val), getDisplayedBubbleMessages (val), getServerTimeNowMillis (val)
    -- upvalues: getRecentMessages (val), Otter (val), FFlagExpChatUseAdorneeStore (val), ExpChatShared (val)
    -- upvalues: Players (val), FFlagEasierUnmuting (val), FFlagExpChatUseProximityStore (val), RunService (val)
    -- upvalues: u149 (val), CurrentCamera (ref), getBorderlessBubbleChatRenderDistance (val), u174 (val)
    -- upvalues: getBubbleDurationInMillis (val), getBubbleChatStartTimeMillis (val)
    a1.isMounted = true

    if a1.MessagesStore then
        a1.messagesEffect = createEffect(function(a1_2)
            -- Line: 852
            -- upvalues: a1 (val), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStore (upval)
            -- upvalues: isBorderlessBubbleChatEnabled (upval), getDisplayedBubbleMessages (upval)
            -- upvalues: getServerTimeNowMillis (upval), getRecentMessages (upval)
            local userId = a1.props.userId

            if not userId and a1.props.partOrModel then
                userId = (a1.MessagesStore.getPartOrModelToMockUserId(a1_2))[a1.props.partOrModel]
            end

            if not userId then
                a1:setState({filteredMessages = {}})
                return
            end

            local v1 = a1.MessagesStore.getUserBubbleMessages(userId)(a1_2)
            local chatSettings = if not FFlagExpChatUseChatConfigStore then
                a1.props.chatSettings
            else
                GetChatConfigurationStore(false).getBubbleChatSettings(a1_2)
            local MaxBubbles = chatSettings.MaxBubbles
            local v2 = chatSettings.BubbleDuration * 1000

            a1:setState({
                filteredMessages = if not isBorderlessBubbleChatEnabled() then
                    getRecentMessages(v1, v2, MaxBubbles)
                else
                    getDisplayedBubbleMessages(v1, v2, MaxBubbles, getServerTimeNowMillis()),
            })
        end)
    end

    if FFlagExpChatUseChatConfigStore then
        a1.chatConfigEffect = createEffect(function(a1_2)
            -- Line: 891
            -- upvalues: GetChatConfigurationStore (upval), a1 (val)
            a1:setState({
                savedChatSettings = GetChatConfigurationStore(false).getBubbleChatSettings(a1_2),
            })
        end)
    end

    local v1 = a1:getVerticalOffset()
    a1.offsetGoal = v1

    a1.offsetMotor:setGoal((Otter.instant(v1)))

    if FFlagExpChatUseAdorneeStore then
        local context = ExpChatShared.context
        local adorneeStore = context and context.adorneeStore
        local UserId = if not Players.LocalPlayer then -1 else Players.LocalPlayer.UserId

        if adorneeStore and a1.props.userId and createEffect then
            a1.adorneeEffect = createEffect(function(a1_2) -- Line: 908; upvalues: a1 (val)
                a1.updateAdorneeBinding((a1:getEffectiveAdornee(a1_2)))
            end)

            if FFlagEasierUnmuting then
                local u48 = adorneeStore.getAdornee(UserId)

                if u48 then
                    a1.localAdorneeEffect = createEffect(function(a1_2) -- Line: 916; upvalues: u48 (val), a1 (val)
                        a1.updateLocalAdorneeBinding((u48(a1_2)))
                    end)
                end
            end
        end
    end

    if FFlagExpChatUseProximityStore and a1.ProximityStore and a1.props.userId then
        a1.proximityEffect = createEffect(function(a1_2) -- Line: 928; upvalues: a1 (val)
            local v1 = a1.ProximityStore.getUserProximityState(a1.props.userId)(a1_2)
            a1.updateRenderDistanceBinding(v1.isInsideRenderDistance)
            a1.updateMaximizeDistanceBinding(v1.isInsideMaximizeDistance)
        end)
    end

    a1.heartbeatConn = RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 939
        -- upvalues: a1 (val), u149 (upval), FFlagExpChatUseAdorneeStore (upval), CurrentCamera (upval)
        -- upvalues: FFlagExpChatUseProximityStore (upval), isBorderlessBubbleChatEnabled (upval)
        -- upvalues: getBorderlessBubbleChatRenderDistance (upval), Otter (upval), u174 (upval)
        -- upvalues: getServerTimeNowMillis (upval), getBubbleDurationInMillis (upval)
        -- upvalues: getBubbleChatStartTimeMillis (upval)
        local Magnitude, UnixTimestampMillis, WorldPosition, u175, u218, v1, v2, v3, v4, v5, v6, v7

        if 0 < a1.props.billboardUpdateFrequency then
            a1.lastDistanceUpdate = a1.lastDistanceUpdate + a1_2

            if a1.lastDistanceUpdate < a1.props.billboardUpdateFrequency then
                return
            end

            a1.lastDistanceUpdate = 0
            v2 = if not FFlagExpChatUseAdorneeStore then
                getAdorneeInstance(a1.props.adornee or a1.props.partOrModel, a1.state.savedChatSettings.AdorneeName)
            else
                getAdorneeInstance(a1.adorneeBinding:getValue(), a1.state.savedChatSettings.AdorneeName)

            if CurrentCamera and v2 then
                WorldPosition = if not v2:IsA("Attachment") then v2.Position else v2.WorldPosition
                Magnitude = (CurrentCamera.CFrame.Position - WorldPosition).Magnitude
                v4 = Magnitude < a1.state.savedChatSettings.MaxDistance
                v5 = Magnitude < a1.state.savedChatSettings.MinimizeDistance

                if not FFlagExpChatUseProximityStore or not a1.ProximityStore then
                    if v5 ~= a1.state.isInsideMaximizeDistance
                        or v4 ~= a1.state.isInsideRenderDistance then
                        a1:setState({isInsideRenderDistance = v4, isInsideMaximizeDistance = v5})
                    end
                elseif not a1._lastProximityState
                    or a1._lastProximityState.isInsideRenderDistance ~= v4
                    or a1._lastProximityState.isInsideMaximizeDistance ~= v5 then
                    a1.ProximityStore.updateProximity(a1.props.userId, v4, v5)

                    a1._lastProximityState = {isInsideRenderDistance = v4, isInsideMaximizeDistance = v5}
                end

                if isBorderlessBubbleChatEnabled() then
                    a1:setBorderlessDistanceVisible(Magnitude < getBorderlessBubbleChatRenderDistance(a1.state.savedChatSettings))
                end
            end

            v3 = a1:getVerticalOffset()

            if 0.5 < (math.abs(v3 - a1.offsetGoal)) then
                a1.offsetGoal = v3
                v7 = u174

                a1.offsetMotor:setGoal((Otter.spring(v3, v7)))
            end

            u175 = if not isBorderlessBubbleChatEnabled() then
                workspace:GetServerTimeNow() * 1000
            else
                getServerTimeNowMillis()
            u218 = a1.state.savedChatSettings.BubbleDuration * 1000
            v6 = nil
            v7 = nil

            for k, n in a1.state.filteredMessages, v6, v7 do
                v1 = if not isBorderlessBubbleChatEnabled() then
                    u218
                else
                    getBubbleDurationInMillis(n, u218)
                UnixTimestampMillis = if not isBorderlessBubbleChatEnabled() then
                    n.timestamp.UnixTimestampMillis
                else
                    getBubbleChatStartTimeMillis(n)

                if v1 <= u175 - UnixTimestampMillis then
                    a1:setState(function(a1)
                        -- Line: 1034
                        -- upvalues: isBorderlessBubbleChatEnabled (upval), getBubbleDurationInMillis (upval)
                        -- upvalues: u218 (val), getBubbleChatStartTimeMillis (upval), u175 (val)
                        local UnixTimestampMillis, v1
                        local v2 = {}

                        for i, v in ipairs(a1.filteredMessages) do
                            v1 = if not isBorderlessBubbleChatEnabled() then
                                u218
                            else
                                getBubbleDurationInMillis(v, u218)
                            UnixTimestampMillis = if not isBorderlessBubbleChatEnabled() then
                                v.timestamp.UnixTimestampMillis
                            else
                                getBubbleChatStartTimeMillis(v)

                            if u175 - UnixTimestampMillis < v1 then
                                table.insert(v2, v)
                            end
                        end

                        return {filteredMessages = v2}
                    end)
                    return
                end
            end

            return
        end

        if not a1.props.tests_skipHeartbeatCheck then
            if a1.heartbeatCount < u149 then
                a1.heartbeatCount = a1.heartbeatCount + 1
                return
            end

            a1.heartbeatCount = 0
        end

        v2 = if not FFlagExpChatUseAdorneeStore then
            getAdorneeInstance(a1.props.adornee or a1.props.partOrModel, a1.state.savedChatSettings.AdorneeName)
        else
            getAdorneeInstance(a1.adorneeBinding:getValue(), a1.state.savedChatSettings.AdorneeName)

        if CurrentCamera and v2 then
            WorldPosition = if not v2:IsA("Attachment") then v2.Position else v2.WorldPosition
            Magnitude = (CurrentCamera.CFrame.Position - WorldPosition).Magnitude
            v4 = Magnitude < a1.state.savedChatSettings.MaxDistance
            v5 = Magnitude < a1.state.savedChatSettings.MinimizeDistance

            if not FFlagExpChatUseProximityStore or not a1.ProximityStore then
                if v5 ~= a1.state.isInsideMaximizeDistance
                    or v4 ~= a1.state.isInsideRenderDistance then
                    a1:setState({isInsideRenderDistance = v4, isInsideMaximizeDistance = v5})
                end
            elseif not a1._lastProximityState
                or a1._lastProximityState.isInsideRenderDistance ~= v4
                or a1._lastProximityState.isInsideMaximizeDistance ~= v5 then
                a1.ProximityStore.updateProximity(a1.props.userId, v4, v5)

                a1._lastProximityState = {isInsideRenderDistance = v4, isInsideMaximizeDistance = v5}
            end

            if isBorderlessBubbleChatEnabled() then
                a1:setBorderlessDistanceVisible(Magnitude < getBorderlessBubbleChatRenderDistance(a1.state.savedChatSettings))
            end
        end

        v3 = a1:getVerticalOffset()

        if 0.5 < (math.abs(v3 - a1.offsetGoal)) then
            a1.offsetGoal = v3
            v7 = u174

            a1.offsetMotor:setGoal((Otter.spring(v3, v7)))
        end

        u175 = if not isBorderlessBubbleChatEnabled() then
            workspace:GetServerTimeNow() * 1000
        else
            getServerTimeNowMillis()
        u218 = a1.state.savedChatSettings.BubbleDuration * 1000
        v6 = nil
        v7 = nil

        for i, j in a1.state.filteredMessages, v6, v7 do
            v1 = if not isBorderlessBubbleChatEnabled() then
                u218
            else
                getBubbleDurationInMillis(j, u218)
            UnixTimestampMillis = if not isBorderlessBubbleChatEnabled() then
                j.timestamp.UnixTimestampMillis
            else
                getBubbleChatStartTimeMillis(j)

            if v1 <= u175 - UnixTimestampMillis then
                a1:setState(function(a1)
                    -- Line: 1034
                    -- upvalues: isBorderlessBubbleChatEnabled (upval), getBubbleDurationInMillis (upval), u218 (val)
                    -- upvalues: getBubbleChatStartTimeMillis (upval), u175 (val)
                    local UnixTimestampMillis, v1
                    local v2 = {}

                    for i, v in ipairs(a1.filteredMessages) do
                        v1 = if not isBorderlessBubbleChatEnabled() then
                            u218
                        else
                            getBubbleDurationInMillis(v, u218)
                        UnixTimestampMillis = if not isBorderlessBubbleChatEnabled() then
                            v.timestamp.UnixTimestampMillis
                        else
                            getBubbleChatStartTimeMillis(v)

                        if u175 - UnixTimestampMillis < v1 then
                            table.insert(v2, v)
                        end
                    end

                    return {filteredMessages = v2}
                end)
                return
            end
        end
    end)
    a1:checkCounterForTimeout(nil)
end

function v3.willUnmount(a1)
    -- Line: 1059
    -- upvalues: u68 (val), FFlagExpChatUseProximityStore (val), FFlagExpChatUseChatConfigStore (val)
    -- upvalues: isBorderlessBubbleChatEnabled (val)
    u68:trace("Unmounting billboards for {}", a1.state.shortId)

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

    if a1.selfViewConnection then
        a1.selfViewConnection:disconnect()

        a1.selfViewConnection = nil
    end

    if a1.adorneeEffect then
        a1.adorneeEffect()

        a1.adorneeEffect = nil
    end

    if a1.localAdorneeEffect then
        a1.localAdorneeEffect()

        a1.localAdorneeEffect = nil
    end

    if FFlagExpChatUseProximityStore and a1.proximityEffect then
        a1.proximityEffect()

        a1.proximityEffect = nil
    end

    if a1.messagesEffect then
        a1.messagesEffect()

        a1.messagesEffect = nil
    end

    if FFlagExpChatUseChatConfigStore and a1.chatConfigEffect then
        a1.chatConfigEffect()

        a1.chatConfigEffect = nil
    end

    if isBorderlessBubbleChatEnabled() then
        a1:cancelBorderlessDistanceFade()
    end

    a1.offsetMotor:destroy()
end

function v3.getDerivedStateFromProps(a1, a2)
    -- Line: 1111
    -- upvalues: isBorderlessBubbleChatEnabled (val), isBorderlessBubbleChatMessage (val)
    local v1 = "..." .. string.sub(tostring(a1.userId), -4)
    local voiceState = nil
    local v2 = nil
    local v3 = nil

    if a2.lastVoiceState ~= a1.voiceState then
        v2 = (a2.voiceStateCounter or 0) + 1
        v3 = false
        voiceState = a1.voiceState
    end

    local filteredMessages = a2.filteredMessages
    local v4 = nil

    if isBorderlessBubbleChatEnabled() then
        local v5 = filteredMessages[#filteredMessages]
        v4 = if not v5 then
            a2.isShowingBorderlessBubbleChat == true
        else
            isBorderlessBubbleChatMessage(v5)
    end

    return {
        savedChatSettings = a1.chatSettings,
        shortId = v1,
        filteredMessages = filteredMessages,
        voiceStateCounter = v2,
        voiceTimedOut = v3,
        lastVoiceState = voiceState,
        isShowingBorderlessBubbleChat = v4,
    }
end

local function mapStateToProps(a1, a2)
    -- Line: 1154
    -- upvalues: Players (val), FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
    -- upvalues: getSettingsForMessage (val), FFlagExpChatUseAdorneeStore (val), FFlagEasierUnmuting (val)
    local v1 = a1.Messages.messagesBySenderId[a2.userId]
    local v2 = if v1 == nil then nil else v1[#v1]
    local v3 = if not Players.LocalPlayer then "" else tostring(Players.LocalPlayer.UserId)

    return {
        chatSettings = if not a2.isTextChatServiceOn then
            getSettingsForMessage(a1.LegacyBubbleChatSettings, v2)
        else
            if not FFlagExpChatUseChatConfigStore then
                a1.BubbleChatSettings
            else
                GetChatConfigurationStore(false).getBubbleChatSettings(false),
        adornee = if not FFlagExpChatUseAdorneeStore then
            a1.Adornees[a2.userId] or a2.partOrModel
        else
            nil,
        localAdornee = if not FFlagExpChatUseAdorneeStore then
            if not FFlagEasierUnmuting then nil else a1.Adornees[v3]
        else
            nil,
        clientSettings = a1.ClientSettings,
        isVoiceUIVisible = a1.Voice.isVoiceUIVisible,
    }
end

if not FFlagExpChatUseAdorneeStore then
    if v1 then
        return (React.memo((RoactRodux.connect(mapStateToProps)(v3))))
    end

    return (RoactRodux.connect(mapStateToProps)(v3))
end

local v4 = RoactRodux.connect(mapStateToProps)(v3)

if v1 then
    return (React.memo(v4))
end

return v4