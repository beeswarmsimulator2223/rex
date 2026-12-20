-- Script path: game:GetService("Chat").ChatScript.ChatMain.ChatWindow
-- Decompile time: 47.20 ms

local u5 = false
local success, err = pcall(function() -- Line: 2
    return UserSettings():IsUserFeatureEnabled("UserFixMouseCapture")
end)

if success then
    u5 = err
end

local v1 = {}
local Players = game:GetService("Players")

game:GetService("Chat")

local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local u27 = game:GetService("Chat")
local ClientChatModules = u27:WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChatChannel = require(Parent:WaitForChild("ChatChannel"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u52 = require(Parent:WaitForChild("CurveUtil"))
local u53 = {}
u53.__index = u53

function getClassicChatEnabled() -- Line: 34; upvalues: ChatSettings (val), Players (val)
    if ChatSettings.ClassicChatEnabled ~= nil then
        return ChatSettings.ClassicChatEnabled
    end

    return Players.ClassicChat
end

function getBubbleChatEnabled() -- Line: 41; upvalues: ChatSettings (val), Players (val)
    if ChatSettings.BubbleChatEnabled ~= nil then
        return ChatSettings.BubbleChatEnabled
    end

    return Players.BubbleChat
end

function bubbleChatOnly() -- Line: 48
    return not getClassicChatEnabled() and getBubbleChatEnabled()
end

function mergeProps(a1, a2) -- Line: 52
    if a1 and a2 then
        for k, v in pairs(a1) do
            if a2[k] ~= nil then
                a2[k] = v
            end
        end
    end
end

function u53:CreateGuiObjects(a2) -- Line: 61; upvalues: u27 (val), ChatSettings (val), PlayerGui (val), u5 (ref)
    local u2 = nil
    pcall(function() -- Line: 63; upvalues: u2 (ref), u27 (upval)
        u2 = u27:InvokeChatCallback(Enum.ChatCallbackType.OnCreatingChatWindow, nil)
    end)

    mergeProps(u2, ChatSettings)

    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Active = ChatSettings.WindowDraggable
    Frame.Parent = a2
    Frame.AutoLocalize = false
    local Frame_2 = Instance.new("Frame")
    Frame_2.Selectable = false
    Frame_2.Name = "ChatBarParentFrame"
    Frame_2.BackgroundTransparency = 1
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.Selectable = false
    Frame_3.Name = "ChannelsBarParentFrame"
    Frame_3.BackgroundTransparency = 1
    Frame_3.Position = UDim2.new(0, 0, 0, 0)
    Frame_3.Parent = Frame
    local Frame_4 = Instance.new("Frame")
    Frame_4.Selectable = false
    Frame_4.Name = "ChatChannelParentFrame"
    Frame_4.BackgroundTransparency = 1
    Frame_4.BackgroundColor3 = ChatSettings.BackGroundColor
    Frame_4.BackgroundTransparency = 0.6
    Frame_4.BorderSizePixel = 0
    Frame_4.Parent = Frame
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Selectable = false
    ImageButton.Image = ""
    ImageButton.BackgroundTransparency = 0.6
    ImageButton.BorderSizePixel = 0
    ImageButton.Visible = false
    ImageButton.BackgroundColor3 = ChatSettings.BackGroundColor
    ImageButton.Active = true

    if not bubbleChatOnly() then
        ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 1, -ImageButton.AbsoluteSize.Y)
    else
        ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 0, 0)
    end

    ImageButton.Parent = Frame
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Selectable = false
    ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
    ImageLabel.Position = UDim2.new(0.2, 0, 0.2, 0)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://261880743"
    ImageLabel.Parent = ImageButton

    local function GetScreenGuiParent() -- Line: 120; upvalues: Frame (val)
        local Parent = Frame

        while Parent do
            if Parent:IsA("ScreenGui") then
                break
            end

            Parent = Parent.Parent
        end

        return Parent
    end

    local u113 = 3
    local Parent = Frame

    while Parent do
        if Parent:IsA("ScreenGui") then
            break
        end

        Parent = Parent.Parent
    end

    if Parent.AbsoluteSize.X <= 640 then
        u113 = 1
    elseif Parent.AbsoluteSize.X <= 1024 then
        u113 = 2
    end

    local u114 = false

    local function doCheckSizeBounds()
        -- Line: 142
        -- upvalues: u114 (ref), Frame (val), PlayerGui (upval), ChatSettings (upval), Frame_3 (val), Frame_2 (val)
        -- upvalues: u5 (upval)
        if u114 then
            return
        end

        u114 = true

        if not Frame:IsDescendantOf(PlayerGui) then
            return
        end

        local Parent = Frame

        while Parent do
            if Parent:IsA("ScreenGui") then
                break
            end

            Parent = Parent.Parent
        end

        local MinimumWindowSize = ChatSettings.MinimumWindowSize
        local MaximumWindowSize = ChatSettings.MaximumWindowSize
        local v1 = Frame_3.AbsoluteSize.Y + Frame_2.AbsoluteSize.Y
        local v2 = MinimumWindowSize.X.Scale * Parent.AbsoluteSize.X
            + MinimumWindowSize.X.Offset
        local v3 = math.max(MinimumWindowSize.Y.Scale * Parent.AbsoluteSize.Y + MinimumWindowSize.Y.Offset, v1)
        v1 = MaximumWindowSize.X.Scale * Parent.AbsoluteSize.X
            + MaximumWindowSize.X.Offset
        local v4 = MaximumWindowSize.Y.Scale * Parent.AbsoluteSize.Y
            + MaximumWindowSize.Y.Offset
        local X = Frame.AbsoluteSize.X
        local Y = Frame.AbsoluteSize.Y

        if X < v2 then
            Frame.Size = Frame.Size + (UDim2.new(0, v2 - X, 0, 0))
        elseif v1 < X then
            Frame.Size = Frame.Size + (UDim2.new(0, v1 - X, 0, 0))
        end

        if Y < v3 then
            Frame.Size = Frame.Size + (UDim2.new(0, 0, 0, v3 - Y))
        elseif v4 < Y then
            Frame.Size = Frame.Size + (UDim2.new(0, 0, 0, v4 - Y))
        end

        local v5 = Frame.AbsoluteSize.X / Parent.AbsoluteSize.X
        v3 = Frame.AbsoluteSize.Y / Parent.AbsoluteSize.Y

        if u5 then
            v5 = math.min(v5, 0.45)
            v3 = math.min(v5, 0.45)
        end

        Frame.Size = UDim2.new(v5, 0, v3, 0)
        u114 = false
    end

    Frame.Changed:connect(function(a1) -- Line: 197; upvalues: doCheckSizeBounds (val)
        if a1 == "AbsoluteSize" then
            doCheckSizeBounds()
        end
    end)

    ImageButton.DragBegin:connect(function(a1) -- Line: 203; upvalues: Frame (val)
        Frame.Draggable = false
    end)

    local function UpdatePositionFromDrag(a1)
        -- Line: 207
        -- upvalues: ChatSettings (upval), Frame (val), ImageButton (val)
        if ChatSettings.WindowDraggable == false and ChatSettings.WindowResizable == false then
            return
        end

        local v1 = a1 - Frame.AbsolutePosition + ImageButton.AbsoluteSize
        Frame.Size = UDim2.new(0, v1.X, 0, v1.Y)

        if bubbleChatOnly() then
            ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 0, 0)
            return
        end

        ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 1, -ImageButton.AbsoluteSize.Y)
    end

    ImageButton.DragStopped:connect(function(a1, a2) -- Line: 220; upvalues: Frame (val), ChatSettings (upval)
        Frame.Draggable = ChatSettings.WindowDraggable
    end)

    local u146 = false
    ImageButton.Changed:connect(function(a1)
        -- Line: 226
        -- upvalues: Frame (val), u146 (ref), UpdatePositionFromDrag (val), ImageButton (val)
        if a1 == "AbsolutePosition" and not Frame.Draggable then
            if u146 then
                return
            end

            u146 = true
            UpdatePositionFromDrag(ImageButton.AbsolutePosition)

            u146 = false
        end
    end)

    local function CalculateChannelsBarPixelSize(a1) -- Line: 237; upvalues: u113 (ref), ChatSettings (upval)
        return math.max(32, (if u113 ~= 1 then a1 or ChatSettings.ChatChannelsTabTextSize else a1 or ChatSettings.ChatChannelsTabTextSizePhone) + 8)
            + 2
    end

    local function CalculateChatBarPixelSize(a1) -- Line: 250; upvalues: u113 (ref), ChatSettings (upval)
        return (if u113 ~= 1 then
            a1 or ChatSettings.ChatBarTextSize
        else
            a1 or ChatSettings.ChatBarTextSizePhone)
            + 14
            + 10
    end

    if not bubbleChatOnly() then
        local Parent_3 = Frame

        while Parent_3 do
            if Parent_3:IsA("ScreenGui") then
                break
            end

            Parent_3 = Parent_3.Parent
        end

        if u113 == 1 then
            Frame.Size = ChatSettings.DefaultWindowSizePhone
        elseif u113 ~= 2 then
            Frame.Size = ChatSettings.DefaultWindowSizeDesktop
        else
            Frame.Size = ChatSettings.DefaultWindowSizeTablet
        end
    else
        local Offset, Scale
        Frame_2.Position = UDim2.new(0, 0, 0, 0)
        Frame_3.Visible = false
        Frame_3.Active = false
        Frame_4.Visible = false
        Frame_4.Active = false
        local Parent_2 = Frame

        while Parent_2 do
            if Parent_2:IsA("ScreenGui") then
                break
            end

            Parent_2 = Parent_2.Parent
        end

        if u113 == 1 then
            Scale = ChatSettings.DefaultWindowSizePhone.X.Scale
            Offset = ChatSettings.DefaultWindowSizePhone.X.Offset
        elseif u113 ~= 2 then
            Scale = ChatSettings.DefaultWindowSizeDesktop.X.Scale
            Offset = ChatSettings.DefaultWindowSizeDesktop.X.Offset
        else
            Scale = ChatSettings.DefaultWindowSizeTablet.X.Scale
            Offset = ChatSettings.DefaultWindowSizeTablet.X.Offset
        end

        local v1 = nil
        v1 = if u113 ~= 1 then
            v1 or ChatSettings.ChatBarTextSize
        else
            v1 or ChatSettings.ChatBarTextSizePhone
        Frame.Size = UDim2.new(Scale, Offset, 0, v1 + 14 + 10)
    end

    Frame.Position = ChatSettings.DefaultWindowPosition

    if u113 == 1 then
        ChatSettings.ChatWindowTextSize = ChatSettings.ChatWindowTextSizePhone
        ChatSettings.ChatChannelsTabTextSize = ChatSettings.ChatChannelsTabTextSizePhone
        ChatSettings.ChatBarTextSize = ChatSettings.ChatBarTextSizePhone
    end

    local function UpdateDraggable(a1) -- Line: 319; upvalues: Frame (val)
        Frame.Active = a1
        Frame.Draggable = a1
    end

    local function UpdateResizable(a1) -- Line: 324; upvalues: ImageButton (val), Frame_2 (val)
        ImageButton.Visible = a1
        ImageButton.Draggable = a1
        local Offset = Frame_2.Size.Y.Offset

        if not a1 then
            Frame_2.Size = UDim2.new(1, 0, 0, Offset)

            if not bubbleChatOnly() then
                Frame_2.Position = UDim2.new(0, 0, 1, -Offset)
            end

            return
        end

        Frame_2.Size = UDim2.new(1, -Offset - 2, 0, Offset)

        if bubbleChatOnly() then
            return
        end

        Frame_2.Position = UDim2.new(0, 0, 1, -Offset)
    end

    local function UpdateChatChannelParentFrameSize()
        -- Line: 343
        -- upvalues: u113 (ref), ChatSettings (upval), Frame_4 (val)
        local v1 = nil
        v1 = if u113 ~= 1 then
            v1 or ChatSettings.ChatChannelsTabTextSize
        else
            v1 or ChatSettings.ChatChannelsTabTextSizePhone
        local v2 = math.max(32, v1 + 8) + 2
        local v3 = nil
        v3 = if u113 ~= 1 then
            v3 or ChatSettings.ChatBarTextSize
        else
            v3 or ChatSettings.ChatBarTextSizePhone
        v1 = v3 + 14 + 10

        if ChatSettings.ShowChannelsBar then
            Frame_4.Size = UDim2.new(1, 0, 1, -(v2 + v1 + 2 + 2))
            Frame_4.Position = UDim2.new(0, 0, 0, v2 + 2)

            return
        end

        Frame_4.Size = UDim2.new(1, 0, 1, -(v1 + 2 + 2))
        Frame_4.Position = UDim2.new(0, 0, 0, 2)
    end

    local function UpdateChatChannelsTabTextSize(a1)
        -- Line: 358
        -- upvalues: u113 (ref), ChatSettings (upval), Frame_3 (val), UpdateChatChannelParentFrameSize (val)
        local v1 = a1
        v1 = if u113 ~= 1 then
            v1 or ChatSettings.ChatChannelsTabTextSize
        else
            v1 or ChatSettings.ChatChannelsTabTextSizePhone
        Frame_3.Size = UDim2.new(1, 0, 0, math.max(32, v1 + 8) + 2)

        UpdateChatChannelParentFrameSize()
    end

    local function UpdateChatBarTextSize(a1)
        -- Line: 365
        -- upvalues: u113 (ref), ChatSettings (upval), Frame_2 (val), ImageButton (val)
        -- upvalues: UpdateChatChannelParentFrameSize (val), UpdateResizable (val)
        local v1 = a1
        v1 = if u113 ~= 1 then
            v1 or ChatSettings.ChatBarTextSize
        else
            v1 or ChatSettings.ChatBarTextSizePhone
        local v2 = v1 + 14 + 10
        Frame_2.Size = UDim2.new(1, 0, 0, v2)

        if not bubbleChatOnly() then
            Frame_2.Position = UDim2.new(0, 0, 1, -v2)
        end

        ImageButton.Size = UDim2.new(0, v2, 0, v2)
        ImageButton.Position = UDim2.new(1, -v2, 1, -v2)

        UpdateChatChannelParentFrameSize()
        UpdateResizable(ChatSettings.WindowResizable)
    end

    local function UpdateShowChannelsBar(a1)
        -- Line: 380
        -- upvalues: Frame_3 (val), UpdateChatChannelParentFrameSize (val)
        Frame_3.Visible = a1
        UpdateChatChannelParentFrameSize()
    end

    local v2 = ChatSettings.ChatChannelsTabTextSize
    v2 = if u113 ~= 1 then
        v2 or ChatSettings.ChatChannelsTabTextSize
    else
        v2 or ChatSettings.ChatChannelsTabTextSizePhone
    Frame_3.Size = UDim2.new(1, 0, 0, math.max(32, v2 + 8) + 2)

    UpdateChatChannelParentFrameSize()
    UpdateChatBarTextSize(ChatSettings.ChatBarTextSize)

    local WindowDraggable = ChatSettings.WindowDraggable
    Frame.Active = WindowDraggable
    Frame.Draggable = WindowDraggable

    UpdateResizable(ChatSettings.WindowResizable)

    Frame_3.Visible = ChatSettings.ShowChannelsBar
    UpdateChatChannelParentFrameSize()

    ChatSettings.SettingsChanged:connect(function(a1, a2)
        -- Line: 391
        -- upvalues: Frame (val), UpdateResizable (val), u113 (ref), ChatSettings (upval), Frame_3 (val)
        -- upvalues: UpdateChatChannelParentFrameSize (val), UpdateChatBarTextSize (val)
        if a1 == "WindowDraggable" then
            Frame.Active = a2
            Frame.Draggable = a2

            return
        end

        if a1 == "WindowResizable" then
            UpdateResizable(a2)
            return
        end

        if a1 == "ChatChannelsTabTextSize" then
            local v1 = a2
            v1 = if u113 ~= 1 then
                v1 or ChatSettings.ChatChannelsTabTextSize
            else
                v1 or ChatSettings.ChatChannelsTabTextSizePhone
            Frame_3.Size = UDim2.new(1, 0, 0, math.max(32, v1 + 8) + 2)

            UpdateChatChannelParentFrameSize()

            return
        end

        if a1 == "ChatBarTextSize" then
            UpdateChatBarTextSize(a2)
            return
        end

        if a1 == "ShowChannelsBar" then
            Frame_3.Visible = a2
            UpdateChatChannelParentFrameSize()
        end
    end)

    self.GuiObject = Frame
    self.GuiObjects.BaseFrame = Frame
    self.GuiObjects.ChatBarParentFrame = Frame_2
    self.GuiObjects.ChannelsBarParentFrame = Frame_3
    self.GuiObjects.ChatChannelParentFrame = Frame_4
    self.GuiObjects.ChatResizerFrame = ImageButton
    self.GuiObjects.ResizeIcon = ImageLabel

    self:AnimGuiObjects()
end

function u53.GetChatBar(a1) -- Line: 421
    return a1.ChatBar
end

function u53.RegisterChatBar(a1, a2) -- Line: 425
    a1.ChatBar = a2
    a1.ChatBar:CreateGuiObjects(a1.GuiObjects.ChatBarParentFrame)
end

function u53.RegisterChannelsBar(a1, a2) -- Line: 430
    a1.ChannelsBar = a2
    a1.ChannelsBar:CreateGuiObjects(a1.GuiObjects.ChannelsBarParentFrame)
end

function u53.RegisterMessageLogDisplay(a1, a2) -- Line: 435
    a1.MessageLogDisplay = a2
    a1.MessageLogDisplay.GuiObject.Parent = a1.GuiObjects.ChatChannelParentFrame
end

function u53.AddChannel(a1, a2) -- Line: 440; upvalues: ChatChannel (val)
    if a1:GetChannel(a2) then
        error("Channel '" .. a2 .. "' already exists!")
        return
    end

    local v1 = ChatChannel.new(a2, a1.MessageLogDisplay)
    a1.Channels[a2:lower()] = v1

    v1:SetActive(false)

    local v2 = a1.ChannelsBar:AddChannelTab(a2)
    v2.NameTag.MouseButton1Click:connect(function() -- Line: 452; upvalues: a1 (val), a2 (val)
        a1:SwitchCurrentChannel(a2)
    end)

    v1:RegisterChannelTab(v2)

    return v1
end

function u53:GetFirstChannel() -- Line: 461
    for k, v in pairs(self.Channels) do
        return v
    end

    return nil
end

function u53.RemoveChannel(a1, a2) -- Line: 469; upvalues: ChatSettings (val)
    if not a1:GetChannel(a2) then
        error("Channel '" .. a2 .. "' does not exist!")
    end

    local v1 = a2:lower()
    local v2 = false

    if a1.Channels[v1] == a1:GetCurrentChannel() then
        v2 = true
        a1:SwitchCurrentChannel(nil)
    end

    a1.Channels[v1]:Destroy()

    a1.Channels[v1] = nil
    a1.ChannelsBar:RemoveChannelTab(a2)

    if v2 then
        local GeneralChannelName_2
        local v3 = a1:GetChannel(ChatSettings.GeneralChannelName) ~= nil
        local v4 = v1 == ChatSettings.GeneralChannelName:lower()

        if not v3 or v4 then
            local FirstChannel = a1:GetFirstChannel()
            GeneralChannelName_2 = FirstChannel and FirstChannel.Name or nil
        else
            GeneralChannelName_2 = ChatSettings.GeneralChannelName
        end

        a1:SwitchCurrentChannel(GeneralChannelName_2)
    end

    if not ChatSettings.ShowChannelsBar and a1.ChatBar.TargetChannel == a2 then
        a1.ChatBar:SetChannelTarget(ChatSettings.GeneralChannelName)
    end
end

function u53:GetChannel(a2) -- Line: 511
    return a2 and self.Channels[a2:lower()] or nil
end

function u53.GetTargetMessageChannel(a1) -- Line: 515; upvalues: ChatSettings (val)
    if not ChatSettings.ShowChannelsBar then
        return a1.ChatBar.TargetChannel
    end

    local CurrentChannel = a1:GetCurrentChannel()

    return CurrentChannel and CurrentChannel.Name
end

function u53:GetCurrentChannel() -- Line: 524
    return self.CurrentChannel
end

function u53:SwitchCurrentChannel(a2) -- Line: 528; upvalues: ChatSettings (val)
    if not ChatSettings.ShowChannelsBar then
        local Channel = self:GetChannel(a2)

        if Channel then
            self.ChatBar:SetChannelTarget(Channel.Name)
        end

        a2 = ChatSettings.GeneralChannelName
    end

    local CurrentChannel = self:GetCurrentChannel()
    local Channel_2 = self:GetChannel(a2)

    if Channel_2 == nil then
        error(string.format("Channel '%s' does not exist.", a2))
    end

    if Channel_2 ~= CurrentChannel then
        if CurrentChannel then
            CurrentChannel:SetActive(false)
            self.ChannelsBar:GetChannelTab(CurrentChannel.Name):SetActive(false)
        end

        if Channel_2 then
            Channel_2:SetActive(true)
            self.ChannelsBar:GetChannelTab(Channel_2.Name):SetActive(true)
        end

        self.CurrentChannel = Channel_2
    end
end

function u53:UpdateFrameVisibility() -- Line: 562
    local GuiObject = self.GuiObject
    local Visible = self.Visible and self.CoreGuiEnabled
    GuiObject.Visible = Visible
end

function u53.GetVisible(a1) -- Line: 566
    return a1.Visible
end

function u53.SetVisible(a1, a2) -- Line: 570
    a1.Visible = a2
    a1:UpdateFrameVisibility()
end

function u53.GetCoreGuiEnabled(a1) -- Line: 575
    return a1.CoreGuiEnabled
end

function u53.SetCoreGuiEnabled(a1, a2) -- Line: 579
    a1.CoreGuiEnabled = a2
    a1:UpdateFrameVisibility()
end

function u53.EnableResizable(a1) -- Line: 584
    a1.GuiObjects.ChatResizerFrame.Active = true
end

function u53.DisableResizable(a1) -- Line: 588
    a1.GuiObjects.ChatResizerFrame.Active = false
end

function u53:FadeOutBackground(a2) -- Line: 592; upvalues: u52 (val)
    self.ChannelsBar:FadeOutBackground(a2)
    self.MessageLogDisplay:FadeOutBackground(a2)
    self.ChatBar:FadeOutBackground(a2)

    self.AnimParams.Background_TargetTransparency = 1
    self.AnimParams.Background_NormalizedExptValue = u52:NormalizedDefaultExptValueInSeconds(a2)
end

function u53:FadeInBackground(a2) -- Line: 601; upvalues: u52 (val)
    self.ChannelsBar:FadeInBackground(a2)
    self.MessageLogDisplay:FadeInBackground(a2)
    self.ChatBar:FadeInBackground(a2)

    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = u52:NormalizedDefaultExptValueInSeconds(a2)
end

function u53:FadeOutText(a2) -- Line: 610
    self.MessageLogDisplay:FadeOutText(a2)
    self.ChannelsBar:FadeOutText(a2)
end

function u53:FadeInText(a2) -- Line: 615
    self.MessageLogDisplay:FadeInText(a2)
    self.ChannelsBar:FadeInText(a2)
end

function u53:AnimGuiObjects() -- Line: 620
    self.GuiObjects.ChatChannelParentFrame.BackgroundTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.ChatResizerFrame.BackgroundTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.ResizeIcon.ImageTransparency = self.AnimParams.Background_CurrentTransparency
end

function u53:InitializeAnimParams() -- Line: 626; upvalues: u52 (val)
    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_CurrentTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = u52:NormalizedDefaultExptValueInSeconds(0)
end

function u53:Update(a2) -- Line: 632; upvalues: u52 (val)
    self.ChatBar:Update(a2)
    self.ChannelsBar:Update(a2)
    self.MessageLogDisplay:Update(a2)

    self.AnimParams.Background_CurrentTransparency = u52:Expt(self.AnimParams.Background_CurrentTransparency, self.AnimParams.Background_TargetTransparency, self.AnimParams.Background_NormalizedExptValue, a2)
    self:AnimGuiObjects()
end

function v1.new() -- Line: 647; upvalues: u53 (val)
    local v1 = setmetatable(
        {},
        u53
    )
    v1.GuiObject = nil
    v1.GuiObjects = {}
    v1.ChatBar = nil
    v1.ChannelsBar = nil
    v1.MessageLogDisplay = nil
    v1.Channels = {}
    v1.CurrentChannel = nil
    v1.Visible = true
    v1.CoreGuiEnabled = true
    v1.AnimParams = {}

    v1:InitializeAnimParams()

    return v1
end

return v1