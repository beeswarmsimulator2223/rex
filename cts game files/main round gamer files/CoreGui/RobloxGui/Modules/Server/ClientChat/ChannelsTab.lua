-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChannelsTab
-- Decompile time: 9.99 ms

local v1 = {}
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local CurveUtil = require(Parent:WaitForChild("CurveUtil"))
local u24 = {}
u24.__index = u24

local function CreateGuiObjects() -- Line: 21; upvalues: ChatSettings (val)
    local Frame = Instance.new("Frame")
    Frame.Selectable = false
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    local Frame_2 = Instance.new("Frame")
    Frame_2.Selectable = false
    Frame_2.Name = "BackgroundFrame"
    Frame_2.Size = UDim2.new(1, -2, 1, -2)
    Frame_2.Position = UDim2.new(0, 1, 0, 1)
    Frame_2.BackgroundTransparency = 1
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.Selectable = false
    Frame_3.Name = "UnselectedFrame"
    Frame_3.Size = UDim2.new(1, 0, 1, 0)
    Frame_3.Position = UDim2.new(0, 0, 0, 0)
    Frame_3.BorderSizePixel = 0
    Frame_3.BackgroundColor3 = ChatSettings.ChannelsTabUnselectedColor
    Frame_3.BackgroundTransparency = 0.6
    Frame_3.Parent = Frame_2
    local Frame_4 = Instance.new("Frame")
    Frame_4.Selectable = false
    Frame_4.Name = "SelectedFrame"
    Frame_4.Size = UDim2.new(1, 0, 1, 0)
    Frame_4.Position = UDim2.new(0, 0, 0, 0)
    Frame_4.BorderSizePixel = 0
    Frame_4.BackgroundColor3 = ChatSettings.ChannelsTabSelectedColor
    Frame_4.BackgroundTransparency = 1
    Frame_4.Parent = Frame_2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Selectable = false
    ImageLabel.Name = "BackgroundImage"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    ImageLabel.Position = UDim2.new(0, 0, 0, 0)
    ImageLabel.ScaleType = Enum.ScaleType.Slice
    ImageLabel.Parent = Frame_4
    ImageLabel.BackgroundTransparency = -0.4
    ImageLabel.BackgroundColor3 = Color3.fromRGB(93.6, 100.8, 115.19999999999999)
    local ImageLabel_2 = Instance.new("ImageLabel")
    ImageLabel_2.Selectable = false
    ImageLabel_2.Size = UDim2.new(0.5, -2, 0, 4)
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.ScaleType = Enum.ScaleType.Slice
    ImageLabel_2.SliceCenter = Rect.new(3, 3, 32, 21)
    ImageLabel_2.Parent = Frame_4
    local v1 = ImageLabel_2:Clone()
    v1.Parent = Frame_4
    ImageLabel_2.Position = UDim2.new(0, 2, 1, -4)
    v1.Position = UDim2.new(0.5, 0, 1, -4)
    ImageLabel_2.Image = "rbxasset://textures/ui/Settings/Slider/SelectedBarLeft.png"
    v1.Image = "rbxasset://textures/ui/Settings/Slider/SelectedBarRight.png"
    ImageLabel_2.Name = "BlueBarLeft"
    v1.Name = "BlueBarRight"
    local TextButton = Instance.new("TextButton")
    TextButton.Selectable = ChatSettings.GamepadNavigationEnabled
    TextButton.Size = UDim2.new(1, 0, 1, 0)
    TextButton.Position = UDim2.new(0, 0, 0, 0)
    TextButton.BackgroundTransparency = 1
    TextButton.Font = ChatSettings.DefaultFont
    TextButton.TextSize = ChatSettings.ChatChannelsTabTextSize
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextStrokeTransparency = 0.75
    TextButton.Parent = Frame_2
    local v2 = TextButton:Clone()
    local v3 = TextButton:Clone()
    v2.Parent = Frame_3
    v3.Parent = Frame_4
    v2.Font = Enum.Font.SourceSans
    v2.Active = false
    v3.Active = false
    local Frame_5 = Instance.new("Frame")
    Frame_5.Selectable = false
    Frame_5.Size = UDim2.new(0, 18, 0, 18)
    Frame_5.Position = UDim2.new(0.8, -9, 0.5, -9)
    Frame_5.BackgroundTransparency = 1
    Frame_5.Parent = Frame_2
    local ImageLabel_3 = Instance.new("ImageLabel")
    ImageLabel_3.Selectable = false
    ImageLabel_3.Size = UDim2.new(1, 0, 1, 0)
    ImageLabel_3.BackgroundTransparency = 1
    ImageLabel_3.Image = "rbxasset://textures/ui/Chat/MessageCounter.png"
    ImageLabel_3.Visible = false
    ImageLabel_3.Parent = Frame_5
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Selectable = false
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(0, 13, 0, 9)
    TextLabel.Position = UDim2.new(0.5, -7, 0.5, -7)
    TextLabel.Font = ChatSettings.DefaultFont
    TextLabel.TextSize = 14
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Text = ""
    TextLabel.Parent = ImageLabel_3

    return Frame, TextButton, v2, v3, ImageLabel_3, Frame_3, Frame_4
end

function u24:Destroy() -- Line: 141
    self.GuiObject:Destroy()
end

function u24.UpdateMessagePostedInChannel(a1, a2) -- Line: 145
    if a1.Active and a2 ~= true then
        return
    end

    local v1 = a1.UnreadMessageCount + 1
    a1.UnreadMessageCount = v1
    local NewMessageIcon = a1.NewMessageIcon
    NewMessageIcon.Visible = true
    NewMessageIcon.TextLabel.Text = v1 < 100 and tostring(v1) or "!"
    local v2 = NewMessageIcon.Position + (UDim2.new(0, 0, -0.1, 0))
    local Out = Enum.EasingDirection.Out
    local Quad = Enum.EasingStyle.Quad
    NewMessageIcon.Position = UDim2.new(0, 0, -0.15, 0)

    NewMessageIcon:TweenPosition(UDim2.new(0, 0, 0, 0), Out, Quad, 0.15, true)
end

function u24:SetActive(a2) -- Line: 168
    self.Active = a2
    self.UnselectedFrame.Visible = not a2
    self.SelectedFrame.Visible = a2

    if not a2 then
        self.NameTag.Font = Enum.Font.SourceSans
        return
    end

    self.UnreadMessageCount = 0
    self.NewMessageIcon.Visible = false
    self.NameTag.Font = Enum.Font.SourceSansBold
end

function u24.SetTextSize(a1, a2) -- Line: 184
    a1.NameTag.TextSize = a2
end

function u24.FadeOutBackground(a1, a2) -- Line: 188; upvalues: CurveUtil (val)
    a1.AnimParams.Background_TargetTransparency = 1
    a1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u24.FadeInBackground(a1, a2) -- Line: 193; upvalues: CurveUtil (val)
    a1.AnimParams.Background_TargetTransparency = 0.6
    a1.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u24.FadeOutText(a1, a2) -- Line: 198; upvalues: CurveUtil (val)
    a1.AnimParams.Text_TargetTransparency = 1
    a1.AnimParams.Text_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
    a1.AnimParams.TextStroke_TargetTransparency = 1
    a1.AnimParams.TextStroke_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u24.FadeInText(a1, a2) -- Line: 205; upvalues: CurveUtil (val)
    a1.AnimParams.Text_TargetTransparency = 0
    a1.AnimParams.Text_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
    a1.AnimParams.TextStroke_TargetTransparency = 0.75
    a1.AnimParams.TextStroke_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u24:AnimGuiObjects() -- Line: 212
    self.UnselectedFrame.BackgroundTransparency = self.AnimParams.Background_CurrentTransparency
    self.SelectedFrame.BackgroundImage.BackgroundTransparency = self.AnimParams.Background_CurrentTransparency
    self.SelectedFrame.BlueBarLeft.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.SelectedFrame.BlueBarRight.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.NameTagNonSelect.TextTransparency = self.AnimParams.Background_CurrentTransparency
    self.NameTagNonSelect.TextStrokeTransparency = self.AnimParams.Background_CurrentTransparency
    self.NameTag.TextTransparency = self.AnimParams.Text_CurrentTransparency
    self.NewMessageIcon.ImageTransparency = self.AnimParams.Text_CurrentTransparency
    self.WhiteTextNewMessageNotification.TextTransparency = self.AnimParams.Text_CurrentTransparency
    self.NameTagSelect.TextTransparency = self.AnimParams.Text_CurrentTransparency
    self.NameTag.TextStrokeTransparency = self.AnimParams.TextStroke_CurrentTransparency
    self.WhiteTextNewMessageNotification.TextStrokeTransparency = self.AnimParams.TextStroke_CurrentTransparency
    self.NameTagSelect.TextStrokeTransparency = self.AnimParams.TextStroke_CurrentTransparency
end

function u24:InitializeAnimParams() -- Line: 230; upvalues: CurveUtil (val)
    self.AnimParams.Text_TargetTransparency = 0
    self.AnimParams.Text_CurrentTransparency = 0
    self.AnimParams.Text_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)
    self.AnimParams.TextStroke_TargetTransparency = 0.75
    self.AnimParams.TextStroke_CurrentTransparency = 0.75
    self.AnimParams.TextStroke_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)
    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_CurrentTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)
end

function u24.Update(a1, a2) -- Line: 244; upvalues: CurveUtil (val)
    a1.AnimParams.Background_CurrentTransparency = CurveUtil:Expt(a1.AnimParams.Background_CurrentTransparency, a1.AnimParams.Background_TargetTransparency, a1.AnimParams.Background_NormalizedExptValue, a2)
    a1.AnimParams.Text_CurrentTransparency = CurveUtil:Expt(a1.AnimParams.Text_CurrentTransparency, a1.AnimParams.Text_TargetTransparency, a1.AnimParams.Text_NormalizedExptValue, a2)
    a1.AnimParams.TextStroke_CurrentTransparency = CurveUtil:Expt(a1.AnimParams.TextStroke_CurrentTransparency, a1.AnimParams.TextStroke_TargetTransparency, a1.AnimParams.TextStroke_NormalizedExptValue, a2)

    a1:AnimGuiObjects()
end

function v1.new(a1) -- Line: 270; upvalues: u24 (val), CreateGuiObjects (val), ChatSettings (val)
    local v1 = setmetatable(
        {},
        u24
    )
    local v2, v3, v4, v5, v6, v7, v8 = CreateGuiObjects()
    v1.GuiObject = v2
    v1.NameTag = v3
    v1.NameTagNonSelect = v4
    v1.NameTagSelect = v5
    v1.NewMessageIcon = v6
    v1.UnselectedFrame = v7
    v1.SelectedFrame = v8
    v1.BlueBarLeft = v8.BlueBarLeft
    v1.BlueBarRight = v8.BlueBarRight
    v1.BackgroundImage = v8.BackgroundImage
    v1.WhiteTextNewMessageNotification = v1.NewMessageIcon.TextLabel
    v1.ChannelName = a1
    v1.UnreadMessageCount = 0
    v1.Active = false
    v1.GuiObject.Name = "Frame_" .. v1.ChannelName

    if ChatSettings.MaxChannelNameLength < (string.len(a1)) then
        a1 = (string.sub(a1, 1, ChatSettings.MaxChannelNameLength - 3)) .. "..."
    end

    v1.NameTag.Text = ""
    v1.NameTagNonSelect.Text = a1
    v1.NameTagSelect.Text = a1
    v1.AnimParams = {}

    v1:InitializeAnimParams()
    v1:AnimGuiObjects()
    v1:SetActive(false)

    return v1
end

return v1