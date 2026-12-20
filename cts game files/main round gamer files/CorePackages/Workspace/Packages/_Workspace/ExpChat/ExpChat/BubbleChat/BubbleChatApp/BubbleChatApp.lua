-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.BubbleChatApp.BubbleChatApp
-- Decompile time: 16.34 ms

local Players = game:GetService("Players")
local VoiceChatService = game:GetService("VoiceChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local IXPServiceWrapper = require(ExpChat.IXPServiceWrapper)
local ExpChatShared = require(Parent.ExpChatShared)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local SharedFlags = require(Parent.SharedFlags)
local u49 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)
local BubbleChat = script:FindFirstAncestor("BubbleChat")
local withSignalsData = require(script.Parent.withSignalsData)
local Permissions = require(ExpChat.Config).Permissions
local GlobalFlags = require(ExpChat.GlobalFlags)
local getFFlagUseCharacterStore = ExpChatShared.Flags.getFFlagUseCharacterStore
local u74 = game:DefineFastFlag("ExpChatRemoveBubbleChatAppUserMessagesState", false)
local v1 = game:DefineFastFlag("MemoizeBubbleChatApp", false)
local GetFFlagExpChatUseVoiceParticipantsStore = SharedFlags.GetFFlagExpChatUseVoiceParticipantsStore
local u87 = game:DefineFastFlag("ExpChatBubbleChatRerenderOnAncestryChange", false)
local v2 = Roact.PureComponent:extend("BubbleChatApp")
local GetFStringVoicePerformanceIXPLayerName = require(ExpChat.Flags.GetFStringVoicePerformanceIXPLayerName)
local u102 = game:DefineFastString("BillboardUpdateFrequencyIXPLayerValue", "BillboardUpdateFrequency")
local BillboardGui = require(BubbleChat.BillboardGui)

if not u74 then
    function v2.getDerivedStateFromProps(a1, a2) -- Line: 41; upvalues: Dictionary (val)
        return {
            userMessages = Dictionary.join(
                a2.userMessages or {},
                a1.userMessages
            ),
        }
    end
end

function v2.init(a1)
    -- Line: 51
    -- upvalues: u49 (val), u74 (val), Dictionary (val), None (val), u87 (val), IXPServiceWrapper (val)
    -- upvalues: GetFStringVoicePerformanceIXPLayerName (val), u102 (val)
    u49:debug("Initializing")

    a1:setState({
        localPlayerVoiceEnabled = false,
        billboardUpdateFrequency = -1,
        userMessages = if not u74 then {} else nil,
    })

    function a1.onBillboardFadeOut(a1_2)
        -- Line: 59
        -- upvalues: u74 (upval), a1 (val), Dictionary (upval), None (upval)
        if not u74 then
            a1:setState({
                userMessages = Dictionary.join(
                    a1.state.userMessages,
                    {[a1_2] = None}
                ),
            })
        end
    end

    function a1.setCameraPermissionStateFromControl(a1_2) -- Line: 67; upvalues: a1 (val); types: a1_2: boolean
        a1:setState({hasCameraPermissions = a1_2})
    end

    if u87 then
        a1.isMounted = false
        a1.ancestryConnections = {}

        function a1.onTrackedAncestryChanged() -- Line: 76; upvalues: a1 (val)
            if a1.isMounted then
                a1:setState(function(a1) -- Line: 80
                    return {ancestryRerenderToken = (a1.ancestryRerenderToken or 0) + 1}
                end)
            end
        end
    end

    local success, err = pcall(function()
        -- Line: 87
        -- upvalues: IXPServiceWrapper (upval), GetFStringVoicePerformanceIXPLayerName (upval)
        return IXPServiceWrapper:GetLayerData((GetFStringVoicePerformanceIXPLayerName()))
    end)

    if success and err and err[u102] then
        a1:setState({billboardUpdateFrequency = err[u102]})
    end
end

function v2.getPermissions(a1) -- Line: 101
    if a1.props.getPermissions then
        a1.props.getPermissions(function(a1_2, a2) -- Line: 102; upvalues: a1 (val)
            a1:setState({hasCameraPermissions = a1_2, hasMicPermissions = a2})
        end)
    end
end

function v2:getMicPermission() -- Line: 117; upvalues: Permissions (val)
    if self.props.getPermissions then
        self.props.getPermissions(
            function(a1, a2) -- Line: 118; upvalues: self (val)
                self:setState({hasMicPermissions = a2})
            end,
            Permissions.MICROPHONE_ACCESS
        )
    end
end

function v2:getCameraPermissionWithoutRequest() -- Line: 132; upvalues: Permissions (val)
    if self.props.getPermissions then
        self.props.getPermissions(
            function(a1, a2) -- Line: 133; upvalues: self (val)
                self:setState({hasCameraPermissions = a1})
            end,
            Permissions.CAMERA_ACCESS,
            true
        )
    end
end

function v2:updateTrackedAncestryConnections() -- Line: 147
    local v1 = {}

    if self.props.characters then
        for k, v in pairs(self.props.characters) do
            if v then
                v1[v] = true
            end
        end
    end

    if self.props.mockUserIdToPartOrModel then
        for k2, i in pairs(self.props.mockUserIdToPartOrModel) do
            if i then
                v1[i] = true
            end
        end
    end

    for k3 in pairs(v1) do
        if not self.ancestryConnections[k3] then
            self.ancestryConnections[k3] = (k3.AncestryChanged:Connect(self.onTrackedAncestryChanged))
        end
    end

    for k4, j in pairs(self.ancestryConnections) do
        if not v1[k4] then
            j:Disconnect()

            self.ancestryConnections[k4] = nil
        end
    end
end

function v2.didMount(a1)
    -- Line: 178
    -- upvalues: u87 (val), GlobalFlags (val), u49 (val), Players (val), VoiceChatService (val), IXPServiceWrapper (val)
    -- upvalues: GetFStringVoicePerformanceIXPLayerName (val)
    if u87 then
        a1.isMounted = true
        a1:updateTrackedAncestryConnections()
    end

    if GlobalFlags.AvatarChatEnabled or GlobalFlags.ChromeEnabled then
        if not a1.props.isVoiceServiceInitialized then
            a1:getMicPermission()
        else
            ((a1.props.isVoiceServiceInitialized()):andThen(function() -- Line: 190; upvalues: a1 (val)
                a1:getMicPermission()
            end)):catch(function() -- Line: 193; upvalues: u49 (upval)
                u49:debug("VoiceChatServiceManager failed to initialize inside TextChatService bubblechat")
            end)
        end

        a1:getCameraPermissionWithoutRequest()
    end

    task.spawn(function()
        -- Line: 202
        -- upvalues: Players (upval), VoiceChatService (upval), u49 (upval), a1 (val), IXPServiceWrapper (upval)
        -- upvalues: GetFStringVoicePerformanceIXPLayerName (upval)
        local success, err = pcall(function() -- Line: 203; upvalues: Players (upval), VoiceChatService (upval)
            if Players.LocalPlayer then
                return VoiceChatService:IsVoiceEnabledForUserIdAsync(Players.LocalPlayer.UserId)
            end

            return false
        end)

        if not success then
            u49:debug("Unable to get voice enabled status: ", err)
            return
        end

        if err then
            a1:setState({localPlayerVoiceEnabled = true})
            IXPServiceWrapper:LogUserLayerExposure((GetFStringVoicePerformanceIXPLayerName()))
        end
    end)
end

function v2.didUpdate(a1) -- Line: 224; upvalues: u87 (val)
    if u87 then
        a1:updateTrackedAncestryConnections()
    end
end

function v2.willUnmount(a1) -- Line: 230; upvalues: u87 (val)
    if u87 then
        a1.isMounted = false

        for k, v in pairs(a1.ancestryConnections) do
            v:Disconnect()

            a1.ancestryConnections[k] = nil
        end
    end
end

function v2.render(a1)
    -- Line: 240
    -- upvalues: GlobalFlags (val), Players (val), Roact (val), Dictionary (val), BillboardGui (val)
    local v1 = {}

    if a1.props.characters then
        local _workspace

        for k, v in pairs(a1.props.characters) do
            if v then
                _workspace = workspace

                if v:IsDescendantOf(_workspace) then
                    v1[k] = false
                end
            end
        end
    end

    if a1.props.mockUserIdToPartOrModel then
        local _workspace_2

        for k2, i in pairs(a1.props.mockUserIdToPartOrModel) do
            if i then
                _workspace_2 = workspace

                if i:IsDescendantOf(_workspace_2) then
                    v1[k2] = false
                end
            end
        end
    end

    if a1.props.voiceParticipants then
        for k3, j in pairs(a1.props.voiceParticipants) do
            if j ~= "Hidden" then
                v1[k3] = true
            end
        end
    end

    if GlobalFlags.AvatarChatEnabled
        and a1.state.hasCameraPermissions
        and Players.LocalPlayer then
        v1[(tostring(Players.LocalPlayer.UserId))] = true
    end

    return Roact.createElement(
        "ScreenGui",
        {ResetOnSpawn = false},
        Dictionary.map(
            v1,
            function(a1_2, a2) -- Line: 285; upvalues: Roact (upval), BillboardGui (upval), a1 (val)
                return (Roact.createElement(
                    BillboardGui,
                    {
                        userId = a2,
                        onFadeOut = a1.onBillboardFadeOut,
                        voiceEnabled = a1.props.voiceEnabled and a1_2,
                        getIconVoiceIndicator = a1.props.getIconVoiceIndicator,
                        onClickedVoiceIndicator = a1.props.onClickedVoiceIndicator,
                        onClickedCameraIndicator = a1.props.onClickedCameraIndicator,
                        selfViewListenerChanged = a1.props.selfViewListenerChanged,
                        hasCameraPermissions = a1.state.hasCameraPermissions,
                        hasMicPermissions = a1.state.hasMicPermissions,
                        displayCameraDeniedToast = a1.props.displayCameraDeniedToast,
                        isCamEnabledForUserAndPlace = a1.props.isCamEnabledForUserAndPlace,
                        isCameraOnlyUser = a1.props.isCameraOnlyUser,
                        setCameraPermissionStateFromControl = a1.setCameraPermissionStateFromControl,
                        getPermissions = a1.props.getPermissions,
                        voiceState = a1.props.voiceParticipants[a2],
                        partOrModel = a1.props.mockUserIdToPartOrModel[a2],
                        isTextChatServiceOn = a1.props.isTextChatServiceOn,
                        billboardUpdateFrequency = a1.state.billboardUpdateFrequency,
                    }
                )), "BubbleChat_" .. a2
            end
        )
    )
end

local function mapStateToProps(a1, a2)
    -- Line: 311
    -- upvalues: ExpChatShared (val), u74 (val), getFFlagUseCharacterStore (val)
    -- upvalues: GetFFlagExpChatUseVoiceParticipantsStore (val)
    local mockUserIdToPartOrModel = a1.Messages.mockUserIdToPartOrModel

    if not a2.mockUserIdToPartOrModel then
        local context = ExpChatShared.context
        local messagesStore = context and context.messagesStore

        if messagesStore then
            mockUserIdToPartOrModel = messagesStore.getMockUserIdToPartOrModel(false)
        end
    else
        mockUserIdToPartOrModel = a2.mockUserIdToPartOrModel
    end

    return {
        userMessages = if not u74 then a1.Messages.messagesBySenderId else nil,
        voiceEnabled = a1.Voice.isEnabled,
        characters = if not getFFlagUseCharacterStore() then a1.Players.charactersByUserId else nil,
        voiceParticipants = if not GetFFlagExpChatUseVoiceParticipantsStore() then a1.Voice.participants else nil,
        mockUserIdToPartOrModel = mockUserIdToPartOrModel,
    }
end

if not getFFlagUseCharacterStore() and not GetFFlagExpChatUseVoiceParticipantsStore() then
    if v1 then
        return (React.memo(RoactRodux.connect(mapStateToProps)(v2)))
    end

    return (RoactRodux.connect(mapStateToProps)(v2))
end

local v3 = RoactRodux.connect(mapStateToProps)(v2)

if v1 then
    return (React.memo(withSignalsData(v3)))
end

return (withSignalsData(v3))