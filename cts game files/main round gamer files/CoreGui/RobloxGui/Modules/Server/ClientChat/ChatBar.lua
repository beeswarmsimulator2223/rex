-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatBar
-- Decompile time: 20.99 ms

local v1 = {}
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.PlayerAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local Chat = game:GetService("Chat")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local CurveUtil = require(Parent:WaitForChild("CurveUtil"))
local CommandModules = ClientChatModules:WaitForChild("CommandModules")
local Whisper = require(CommandModules:WaitForChild("Whisper"))

require(Parent:WaitForChild("MessageSender"))

local u72 = nil
pcall(function() -- Line: 35; upvalues: u72 (ref)
    u72 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u72 == nil then
    u72 = {}

    function u72.Get(a1, a2, a3) -- Line: 36
        return a3
    end
end

local u74 = {}
u74.__index = u74

function u74:CreateGuiObjects(a2) -- Line: 43; upvalues: ChatSettings (val)
    self.ChatBarParentFrame = a2
    local Frame = Instance.new("Frame")
    Frame.Selectable = false
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 0.6
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = ChatSettings.ChatBarBackGroundColor
    Frame.Parent = a2
    local Frame_2 = Instance.new("Frame")
    Frame_2.Selectable = false
    Frame_2.Name = "BoxFrame"
    Frame_2.BackgroundTransparency = 0.6
    Frame_2.BorderSizePixel = 0
    Frame_2.BackgroundColor3 = ChatSettings.ChatBarBoxColor
    Frame_2.Size = UDim2.new(1, -14, 1, -14)
    Frame_2.Position = UDim2.new(0, 7, 0, 7)
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.BackgroundTransparency = 1
    Frame_3.Size = UDim2.new(1, -10, 1, -10)
    Frame_3.Position = UDim2.new(0, 5, 0, 5)
    Frame_3.Parent = Frame_2
    local TextBox = Instance.new("TextBox")
    TextBox.Selectable = ChatSettings.GamepadNavigationEnabled
    TextBox.Name = "ChatBar"
    TextBox.BackgroundTransparency = 1
    TextBox.Size = UDim2.new(1, 0, 1, 0)
    TextBox.Position = UDim2.new(0, 0, 0, 0)
    TextBox.TextSize = ChatSettings.ChatBarTextSize
    TextBox.Font = ChatSettings.ChatBarFont
    TextBox.TextColor3 = ChatSettings.ChatBarTextColor
    TextBox.TextTransparency = 0.4
    TextBox.TextStrokeTransparency = 1
    TextBox.ClearTextOnFocus = false
    TextBox.TextXAlignment = Enum.TextXAlignment.Left
    TextBox.TextYAlignment = Enum.TextYAlignment.Top
    TextBox.TextWrapped = true
    TextBox.Text = ""
    TextBox.Parent = Frame_3
    local TextButton = Instance.new("TextButton")
    TextButton.Selectable = false
    TextButton.Name = "MessageMode"
    TextButton.BackgroundTransparency = 1
    TextButton.Position = UDim2.new(0, 0, 0, 0)
    TextButton.TextSize = ChatSettings.ChatBarTextSize
    TextButton.Font = ChatSettings.ChatBarFont
    TextButton.TextXAlignment = Enum.TextXAlignment.Left
    TextButton.TextWrapped = true
    TextButton.Text = ""
    TextButton.Size = UDim2.new(0, 0, 0, 0)
    TextButton.TextYAlignment = Enum.TextYAlignment.Center
    TextButton.TextColor3 = self:GetDefaultChannelNameColor()
    TextButton.Visible = true
    TextButton.Parent = Frame_3
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Selectable = false
    TextLabel.TextWrapped = true
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = TextBox.Size
    TextLabel.Position = TextBox.Position
    TextLabel.TextSize = TextBox.TextSize
    TextLabel.Font = TextBox.Font
    TextLabel.TextColor3 = TextBox.TextColor3
    TextLabel.TextTransparency = TextBox.TextTransparency
    TextLabel.TextStrokeTransparency = TextBox.TextStrokeTransparency
    TextLabel.TextXAlignment = TextBox.TextXAlignment
    TextLabel.TextYAlignment = TextBox.TextYAlignment
    TextLabel.Text = "..."
    TextLabel.Parent = Frame_3
    self.GuiObject = Frame
    self.TextBox = TextBox
    self.TextLabel = TextLabel
    self.GuiObjects.BaseFrame = Frame
    self.GuiObjects.TextBoxFrame = Frame_2
    self.GuiObjects.TextBox = TextBox
    self.GuiObjects.TextLabel = TextLabel
    self.GuiObjects.MessageModeTextButton = TextButton

    self:AnimGuiObjects()
    self:SetUpTextBoxEvents(TextBox, TextLabel, TextButton)

    if self.UserHasChatOff then
        self:DoLockChatBar()
    end

    self.eGuiObjectsChanged:Fire()
end

function u74:DoLockChatBar() -- Line: 142; upvalues: LocalPlayer (ref), u72 (ref)
    if self.TextLabel then
        if not (0 < LocalPlayer.UserId) then
            self.TextLabel.Text = u72:Get("GameChat_SwallowGuestChat_Message", "Sign up to chat in game.")
        else
            self.TextLabel.Text = u72:Get("GameChat_ChatMessageValidator_SettingsError", "To chat in game, turn on chat in your Privacy Settings.")
        end

        self:CalculateSize()
    end

    if self.TextBox then
        self.TextBox.Active = false
        self.TextBox.Focused:connect(function() -- Line: 159; upvalues: self (val)
            self.TextBox:ReleaseFocus()
        end)
    end
end

function u74:SetUpTextBoxEvents(a2, a3, a4) -- Line: 165; upvalues: UserInputService (val), ChatSettings (val)
    for k, v in pairs(self.TextBoxConnections) do
        v:disconnect()

        self.TextBoxConnections[k] = nil
    end

    self.TextBoxConnections.UserInputBegan = UserInputService.InputBegan:connect(function(a1, a2_2)
        -- Line: 173
        -- upvalues: self (val), a2 (val), ChatSettings (upval)
        if a1.KeyCode == Enum.KeyCode.Backspace
            and self:IsFocused()
            and a2.Text == "" then
            self:SetChannelTarget(ChatSettings.GeneralChannelName)
        end
    end)
    self.TextBoxConnections.TextBoxChanged = a2.Changed:connect(function(a1)
        -- Line: 181
        -- upvalues: self (val), a2 (val), ChatSettings (upval)
        if a1 == "AbsoluteSize" then
            self:CalculateSize()
            return
        end

        if a1 ~= "Text" then
            return
        end

        self:CalculateSize()

        local v1 = utf8.len(utf8.nfcnormalize(a2.Text))

        if not (ChatSettings.MaximumMessageLength < v1) then
            self.PreviousText = a2.Text
        else
            a2.Text = self.PreviousText
        end

        if self.InCustomState then
            self.CustomState:TextUpdated()
            return
        end

        v1 = self.CommandProcessor:ProcessInProgressChatMessage(a2.Text, self.ChatWindow, self)

        if not v1 then
            return
        end

        self.InCustomState = true
        self.CustomState = v1
    end)

    local function UpdateOnFocusStatusChanged(a1) -- Line: 210; upvalues: a2 (val), a3 (val)
        if not a1 and a2.Text == "" then
            a3.Visible = true
            return
        end

        a3.Visible = false
    end

    self.TextBoxConnections.MessageModeClick = a4.MouseButton1Click:connect(function()
        -- Line: 218
        -- upvalues: a4 (val), self (val), ChatSettings (upval)
        if a4.Text ~= "" then
            self:SetChannelTarget(ChatSettings.GeneralChannelName)
        end
    end)
    self.TextBoxConnections.TextBoxFocused = a2.Focused:connect(function()
        -- Line: 224
        -- upvalues: self (val), a3 (val)
        if not self.UserHasChatOff then
            self:CalculateSize()

            a3.Visible = false
        end
    end)
    self.TextBoxConnections.TextBoxFocusLost = a2.FocusLost:connect(function(a1, a2_2)
        -- Line: 231
        -- upvalues: self (val), a2 (val), a3 (val)
        self:CalculateSize()

        if a2_2 and a2_2.KeyCode == Enum.KeyCode.Escape then
            a2.Text = ""
        end

        if a2.Text ~= "" then
            a3.Visible = false
            return
        end

        a3.Visible = true
    end)
end

function u74:GetTextBox() -- Line: 240
    return self.TextBox
end

function u74:GetMessageModeTextButton() -- Line: 244
    return self.GuiObjects.MessageModeTextButton
end

function u74.GetMessageModeTextLabel(a1) -- Line: 250
    return a1:GetMessageModeTextButton()
end

function u74:IsFocused() -- Line: 254
    if self.UserHasChatOff then
        return false
    end

    return self:GetTextBox():IsFocused()
end

function u74.GetVisible(a1) -- Line: 262
    return a1.GuiObject.Visible
end

function u74:CaptureFocus() -- Line: 266
    if not self.UserHasChatOff then
        self:GetTextBox():CaptureFocus()
    end
end

function u74:ReleaseFocus(a2) -- Line: 272
    self:GetTextBox():ReleaseFocus(a2)
end

function u74.ResetText(a1) -- Line: 276
    local TextBox = a1:GetTextBox()
    TextBox.Text = ""
end

function u74:SetText(a2) -- Line: 280
    self:GetTextBox().Text = a2
end

function u74.GetEnabled(a1) -- Line: 284
    return a1.GuiObject.Visible
end

function u74.SetEnabled(a1, a2) -- Line: 288
    if a1.UserHasChatOff then
        a1.GuiObject.Visible = true
        return
    end

    a1.GuiObject.Visible = a2
end

function u74:SetTextLabelText(a2) -- Line: 298
    if not self.UserHasChatOff then
        self.TextLabel.Text = a2
    end
end

function u74.SetTextBoxText(a1, a2) -- Line: 304
    a1.TextBox.Text = a2
end

function u74.GetTextBoxText(a1) -- Line: 308
    return a1.TextBox.Text
end

function u74.ResetSize(a1) -- Line: 312
    a1.TargetYSize = 0
    a1:TweenToTargetYSize()
end

local function measureSize(a1) -- Line: 317; upvalues: TextService (val)
    return TextService:GetTextSize(a1.Text, a1.TextSize, a1.Font, (Vector2.new(a1.AbsoluteSize.X, 10000)))
end

function u74:CalculateSize() -- Line: 326; upvalues: TextService (val)
    local TextBox, TextSize, Y

    if self.CalculatingSizeLock then
        return
    end

    self.CalculatingSizeLock = true

    if self:IsFocused() then
        TextSize = self.TextBox.TextSize
        TextBox = self.TextBox
        Y = TextService:GetTextSize(TextBox.Text, TextBox.TextSize, TextBox.Font, (Vector2.new(TextBox.AbsoluteSize.X, 10000))).Y
    elseif self.TextBox.Text == "" then
        TextSize = self.TextLabel.TextSize
        local TextLabel = self.TextLabel
        Y = TextService:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, (Vector2.new(TextLabel.AbsoluteSize.X, 10000))).Y
    else
        TextSize = self.TextBox.TextSize
        TextBox = self.TextBox
        Y = TextService:GetTextSize(TextBox.Text, TextBox.TextSize, TextBox.Font, (Vector2.new(TextBox.AbsoluteSize.X, 10000))).Y
    end

    local v1 = Y - TextSize

    if self.TargetYSize ~= v1 then
        self.TargetYSize = v1
        self:TweenToTargetYSize()
    end

    self.CalculatingSizeLock = false
end

function u74:TweenToTargetYSize() -- Line: 352
    local u6 = UDim2.new(1, 0, 1, self.TargetYSize)
    local Size = self.GuiObject.Size
    local Y = self.GuiObject.AbsoluteSize.Y
    self.GuiObject.Size = u6
    local Y_2 = self.GuiObject.AbsoluteSize.Y
    self.GuiObject.Size = Size
    local u25 = math.min(1, (math.abs(Y_2 - Y)) * (1 / self.TweenPixelsPerSecond))

    if not pcall(function() -- Line: 364; upvalues: self (val), u6 (val), u25 (val)
        self.GuiObject:TweenSize(u6, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, u25, true)
    end) then
        self.GuiObject.Size = u6
    end
end

function u74:SetTextSize(a2) -- Line: 372
    if not self:IsInCustomState() then
        if self.TextBox then
            self.TextBox.TextSize = a2
        end

        if self.TextLabel then
            self.TextLabel.TextSize = a2
        end
    end
end

function u74.GetDefaultChannelNameColor(a1) -- Line: 383; upvalues: ChatSettings (val)
    if ChatSettings.DefaultChannelNameColor then
        return ChatSettings.DefaultChannelNameColor
    end

    return Color3.fromRGB(35, 76, 142)
end

function u74:SetChannelTarget(a2) -- Line: 390; upvalues: ChatSettings (val), u72 (ref)
    local MessageModeTextButton = self.GuiObjects.MessageModeTextButton
    local TextBox = self.TextBox
    local TextLabel = self.TextLabel
    self.TargetChannel = a2

    if not self:IsInCustomState() then
        if a2 ~= ChatSettings.GeneralChannelName then
            MessageModeTextButton.Size = UDim2.new(0, 1000, 1, 0)
            local v1 = a2

            if u72.tryLocalize then
                v1 = u72:tryLocalize(a2)
            end

            MessageModeTextButton.Text = string.format("[%s] ", v1)
            local ChannelNameColor = self:GetChannelNameColor(a2)

            if not ChannelNameColor then
                MessageModeTextButton.TextColor3 = self:GetDefaultChannelNameColor()
            else
                MessageModeTextButton.TextColor3 = ChannelNameColor
            end

            local X = MessageModeTextButton.TextBounds.X
            MessageModeTextButton.Size = UDim2.new(0, X, 1, 0)
            TextBox.Size = UDim2.new(1, -X, 1, 0)
            TextBox.Position = UDim2.new(0, X, 0, 0)
            TextLabel.Size = UDim2.new(1, -X, 1, 0)
            TextLabel.Position = UDim2.new(0, X, 0, 0)

            return
        end

        MessageModeTextButton.Text = ""
        MessageModeTextButton.Size = UDim2.new(0, 0, 0, 0)
        TextBox.Size = UDim2.new(1, 0, 1, 0)
        TextBox.Position = UDim2.new(0, 0, 0, 0)
        TextLabel.Size = UDim2.new(1, 0, 1, 0)
        TextLabel.Position = UDim2.new(0, 0, 0, 0)
    end
end

function u74:IsInCustomState() -- Line: 430
    return self.InCustomState
end

function u74:ResetCustomState() -- Line: 434; upvalues: u72 (ref)
    if self.InCustomState then
        self.CustomState:Destroy()

        self.CustomState = nil
        self.InCustomState = false

        self.ChatBarParentFrame:ClearAllChildren()
        self:CreateGuiObjects(self.ChatBarParentFrame)
        self:SetTextLabelText((u72:Get("GameChat_ChatMain_ChatBarText", "To chat click here or press \"/\" key")))
    end
end

function u74.EnterWhisperState(a1, a2) -- Line: 451; upvalues: Whisper (val), ChatSettings (val)
    a1:ResetCustomState()

    if not Whisper.CustomStateCreator then
        a1:SetText("/w " .. (if not ChatSettings.PlayerDisplayNamesEnabled then a2.Name else a2.DisplayName))
    else
        a1.CustomState = Whisper.CustomStateCreator(a2, a1.ChatWindow, a1, ChatSettings)
        a1.InCustomState = true
    end

    a1:CaptureFocus()
end

function u74.GetCustomMessage(a1) -- Line: 475
    if a1.InCustomState then
        return a1.CustomState:GetMessage()
    end

    return nil
end

function u74.CustomStateProcessCompletedMessage(a1, a2) -- Line: 482
    if a1.InCustomState then
        return a1.CustomState:ProcessCompletedMessage()
    end

    return false
end

function u74.FadeOutBackground(a1, a2) -- Line: 489; upvalues: CurveUtil (val)
    a1.AnimParams.Background_TargetTransparency = 1
    a1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)

    a1:FadeOutText(a2)
end

function u74.FadeInBackground(a1, a2) -- Line: 495; upvalues: CurveUtil (val)
    a1.AnimParams.Background_TargetTransparency = 0.6
    a1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)

    a1:FadeInText(a2)
end

function u74:FadeOutText(a2) -- Line: 501; upvalues: CurveUtil (val)
    self.AnimParams.Text_TargetTransparency = 1
    self.AnimParams.Text_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u74:FadeInText(a2) -- Line: 506; upvalues: CurveUtil (val)
    self.AnimParams.Text_TargetTransparency = 0.4
    self.AnimParams.Text_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u74:AnimGuiObjects() -- Line: 511
    self.GuiObject.BackgroundTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.TextBoxFrame.BackgroundTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.TextLabel.TextTransparency = self.AnimParams.Text_CurrentTransparency
    self.GuiObjects.TextBox.TextTransparency = self.AnimParams.Text_CurrentTransparency
    self.GuiObjects.MessageModeTextButton.TextTransparency = self.AnimParams.Text_CurrentTransparency
end

function u74:InitializeAnimParams() -- Line: 520
    self.AnimParams.Text_TargetTransparency = 0.4
    self.AnimParams.Text_CurrentTransparency = 0.4
    self.AnimParams.Text_NormalizedExptValue = 1
    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_CurrentTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = 1
end

function u74.Update(a1, a2) -- Line: 530; upvalues: CurveUtil (val)
    a1.AnimParams.Text_CurrentTransparency = CurveUtil:Expt(a1.AnimParams.Text_CurrentTransparency, a1.AnimParams.Text_TargetTransparency, a1.AnimParams.Text_NormalizedExptValue, a2)
    a1.AnimParams.Background_CurrentTransparency = CurveUtil:Expt(a1.AnimParams.Background_CurrentTransparency, a1.AnimParams.Background_TargetTransparency, a1.AnimParams.Background_NormalizedExptValue, a2)

    a1:AnimGuiObjects()
end

function u74.SetChannelNameColor(a1, a2, a3) -- Line: 547
    a1.ChannelNameColors[a2] = a3

    if a1.GuiObjects.MessageModeTextButton.Text == a2 then
        a1.GuiObjects.MessageModeTextButton.TextColor3 = a3
    end
end

function u74:GetChannelNameColor(a2) -- Line: 554
    return self.ChannelNameColors[a2]
end

function v1.new(a1, a2)
    -- Line: 561
    -- upvalues: u74 (val), ChatSettings (val), Chat (val), LocalPlayer (ref), RunService (val)
    local u5 = setmetatable(
        {},
        u74
    )
    u5.GuiObject = nil
    u5.ChatBarParentFrame = nil
    u5.TextBox = nil
    u5.TextLabel = nil
    u5.GuiObjects = {}
    u5.eGuiObjectsChanged = Instance.new("BindableEvent")
    u5.GuiObjectsChanged = u5.eGuiObjectsChanged.Event
    u5.TextBoxConnections = {}
    u5.PreviousText = ""
    u5.InCustomState = false
    u5.CustomState = nil
    u5.TargetChannel = nil
    u5.CommandProcessor = a1
    u5.ChatWindow = a2
    u5.TweenPixelsPerSecond = 500
    u5.TargetYSize = 0
    u5.AnimParams = {}
    u5.CalculatingSizeLock = false
    u5.ChannelNameColors = {}
    u5.UserHasChatOff = false

    u5:InitializeAnimParams()

    ChatSettings.SettingsChanged:connect(function(a1, a2) -- Line: 593; upvalues: u5 (val)
        if a1 == "ChatBarTextSize" then
            u5:SetTextSize(a2)
        end
    end)

    coroutine.wrap(function() -- Line: 599; upvalues: Chat (upval), LocalPlayer (upval), RunService (upval), u5 (val)
        local success, err = pcall(function() -- Line: 600; upvalues: Chat (upval), LocalPlayer (upval)
            return Chat:CanUserChatAsync(LocalPlayer.UserId)
        end)

        if (success and (RunService:IsStudio() or err)) == false then
            u5.UserHasChatOff = true
            u5:DoLockChatBar()
        end
    end)()

    return u5
end

return v1