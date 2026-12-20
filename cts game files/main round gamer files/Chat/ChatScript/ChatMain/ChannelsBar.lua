-- Script path: game:GetService("Chat").ChatScript.ChatMain.ChannelsBar
-- Decompile time: 25.22 ms

local v1 = {}
game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChannelsTab = require(Parent:WaitForChild("ChannelsTab"))
local MessageSender = require(Parent:WaitForChild("MessageSender"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u46 = require(Parent:WaitForChild("CurveUtil"))
local u47 = {}
u47.__index = u47

function u47.CreateGuiObjects(a1, a2) -- Line: 16; upvalues: ChatSettings (val), MessageSender (val)
    local Frame_2 = Instance.new("Frame")
    Frame_2.Selectable = false
    Frame_2.Size = UDim2.new(1, 0, 1, 0)
    Frame_2.BackgroundTransparency = 1
    Frame_2.Parent = a2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Selectable = false
    Frame_3.Name = "ScrollingBase"
    Frame_3.BackgroundTransparency = 1
    Frame_3.ClipsDescendants = true
    Frame_3.Size = UDim2.new(1, 0, 1, 0)
    Frame_3.Position = UDim2.new(0, 0, 0, 0)
    Frame_3.Parent = Frame_2
    local Frame_4 = Instance.new("Frame")
    Frame_4.Selectable = false
    Frame_4.Name = "ScrollerSizer"
    Frame_4.BackgroundTransparency = 1
    Frame_4.Size = UDim2.new(1, 0, 1, 0)
    Frame_4.Position = UDim2.new(0, 0, 0, 0)
    Frame_4.Parent = Frame_3
    local v1 = Instance.new("Frame")
    v1.Selectable = false
    v1.Name = "ScrollerFrame"
    v1.BackgroundTransparency = 1
    v1.Size = UDim2.new(1, 0, 1, 0)
    v1.Position = UDim2.new(0, 0, 0, 0)
    v1.Parent = Frame_4
    local Frame_5 = Instance.new("Frame")
    Frame_5.Selectable = false
    Frame_5.Size = UDim2.new(1, 0, 1, 0)
    Frame_5.Position = UDim2.new(0, 0, 0, 0)
    Frame_5.ClipsDescendants = true
    Frame_5.BackgroundTransparency = 1
    Frame_5.Parent = Frame_2
    local Frame = Instance.new("Frame")
    Frame.Selectable = false
    Frame.Name = "LeaveConfirmationFrame"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(0, 0, 1, 0)
    Frame.BackgroundTransparency = 0.6
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.Parent = Frame_5
    local v2 = Instance.new("TextButton")
    v2.Selectable = false
    v2.Size = UDim2.new(1, 0, 1, 0)
    v2.BackgroundTransparency = 1
    v2.Text = ""
    v2.Parent = Frame
    v2 = Instance.new("TextButton")
    v2.Selectable = false
    v2.Size = UDim2.new(0.25, 0, 1, 0)
    v2.BackgroundTransparency = 1
    v2.Font = ChatSettings.DefaultFont
    v2.TextSize = 18
    v2.TextStrokeTransparency = 0.75
    v2.Position = UDim2.new(0, 0, 0, 0)
    v2.TextColor3 = Color3.new(0, 1, 0)
    v2.Text = "Confirm"
    v2.Parent = Frame
    local v3 = v2:Clone()
    v3.Parent = Frame
    v3.Position = UDim2.new(0.75, 0, 0, 0)
    v3.TextColor3 = Color3.new(1, 0, 0)
    v3.Text = "Cancel"
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Selectable = false
    TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TextLabel.Position = UDim2.new(0.25, 0, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextStrokeTransparency = 0.75
    TextLabel.Text = "Leave channel <XX>?"
    TextLabel.Font = ChatSettings.DefaultFont
    TextLabel.TextSize = 18
    TextLabel.Parent = Frame
    local StringValue = Instance.new("StringValue")
    StringValue.Name = "LeaveTarget"
    StringValue.Parent = Frame
    local Position = Frame.Position

    v2.MouseButton1Click:connect(function()
        -- Line: 108
        -- upvalues: MessageSender (upval), StringValue (val), Frame (val), Position (val)
        MessageSender:SendMessage(string.format("/leave %s", StringValue.Value), nil)
        Frame:TweenPosition(Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)

    v3.MouseButton1Click:connect(function() -- Line: 112; upvalues: Frame (val), Position (val)
        Frame:TweenPosition(Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)

    local v4 = Instance.new("ImageButton", Frame_2)
    v4.Selectable = ChatSettings.GamepadNavigationEnabled
    v4.Name = "PageLeftButton"
    v4.SizeConstraint = Enum.SizeConstraint.RelativeYY
    v4.Size = UDim2.new(0.7, 0, 0.7, 0)
    v4.BackgroundTransparency = 1
    v4.Position = UDim2.new(0, 4, 0.15000000000000002, 0)
    v4.Visible = false
    v4.Image = "rbxassetid://471630199"
    v3 = Instance.new("ImageLabel", v4)
    v3.Name = "ArrowLabel"
    v3.BackgroundTransparency = 1
    v3.Size = UDim2.new(0.4, 0, 0.4, 0)
    v3.Image = "rbxassetid://471630112"
    v3 = Instance.new("Frame", Frame_2)
    v3.Selectable = false
    v3.BackgroundTransparency = 1
    v3.Name = "PositionalHelper"
    v3.Size = v4.Size
    v3.SizeConstraint = v4.SizeConstraint
    v3.Position = UDim2.new(1, 0, 0.15000000000000002, 0)
    v2 = v4:Clone()
    v2.Parent = v3
    v2.Name = "PageRightButton"
    v2.Size = UDim2.new(1, 0, 1, 0)
    v2.SizeConstraint = Enum.SizeConstraint.RelativeXY
    v2.Position = UDim2.new(-1, -4, 0, 0)
    v3 = UDim2.new(0.05, 0, 0, 0)
    v2.ArrowLabel.Position = UDim2.new(0.3, 0, 0.3, 0) + v3
    v4.ArrowLabel.Position = UDim2.new(0.3, 0, 0.3, 0) - v3
    v4.ArrowLabel.Rotation = 180
    a1.GuiObject = Frame_2
    a1.GuiObjects.BaseFrame = Frame_2
    a1.GuiObjects.ScrollerSizer = Frame_4
    a1.GuiObjects.ScrollerFrame = v1
    a1.GuiObjects.PageLeftButton = v4
    a1.GuiObjects.PageRightButton = v2
    a1.GuiObjects.LeaveConfirmationFrame = Frame
    a1.GuiObjects.LeaveConfirmationNotice = TextLabel
    a1.GuiObjects.PageLeftButtonArrow = v4.ArrowLabel
    a1.GuiObjects.PageRightButtonArrow = v2.ArrowLabel

    a1:AnimGuiObjects()

    v4.MouseButton1Click:connect(function() -- Line: 174; upvalues: a1 (val)
        a1:ScrollChannelsFrame(-1)
    end)

    v2.MouseButton1Click:connect(function() -- Line: 175; upvalues: a1 (val)
        a1:ScrollChannelsFrame(1)
    end)

    a1:ScrollChannelsFrame(0)
end

function u47:UpdateMessagePostedInChannel(a2) -- Line: 180
    local ChannelTab = self:GetChannelTab(a2)

    if ChannelTab then
        ChannelTab:UpdateMessagePostedInChannel()
        return
    end

    warn("ChannelsTab '" .. a2 .. "' does not exist!")
end

function u47.AddChannelTab(a1, a2) -- Line: 189; upvalues: ChannelsTab (val), ChatSettings (val)
    if a1:GetChannelTab(a2) then
        error("Channel tab '" .. a2 .. "'already exists!")
    end

    local u16 = ChannelsTab.new(a2)
    u16.GuiObject.Parent = a1.GuiObjects.ScrollerFrame
    a1.ChannelTabs[a2:lower()] = u16
    a1.NumTabs = a1.NumTabs + 1

    a1:OrganizeChannelTabs()

    if ChatSettings.RightClickToLeaveChannelEnabled then
        u16.NameTag.MouseButton2Click:connect(function() -- Line: 202; upvalues: a1 (val), u16 (val)
            a1.LeaveConfirmationNotice.Text = string.format("Leave channel %s?", u16.ChannelName)
            a1.LeaveConfirmationFrame.LeaveTarget.Value = u16.ChannelName

            a1.LeaveConfirmationFrame:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.2, true)
        end)
    end

    return u16
end

function u47.RemoveChannelTab(a1, a2) -- Line: 212
    if not a1:GetChannelTab(a2) then
        error("Channel tab '" .. a2 .. "'does not exist!")
    end

    local v1 = a2:lower()
    a1.ChannelTabs[v1]:Destroy()

    a1.ChannelTabs[v1] = nil
    a1.NumTabs = a1.NumTabs - 1

    a1:OrganizeChannelTabs()
end

function u47:GetChannelTab(a2) -- Line: 225
    return self.ChannelTabs[a2:lower()]
end

function u47:OrganizeChannelTabs() -- Line: 229; upvalues: ChatSettings (val)
    local v1 = {}
    table.insert(v1, (self:GetChannelTab(ChatSettings.GeneralChannelName)))
    table.insert(v1, (self:GetChannelTab("System")))

    for k, v in pairs(self.ChannelTabs) do
        if v.ChannelName ~= ChatSettings.GeneralChannelName and v.ChannelName ~= "System" then
            table.insert(v1, v)
        end
    end

    for k2, i in pairs(v1) do
        i.GuiObject.Position = UDim2.new(k2 - 1, 0, 0, 0)
    end

    self.GuiObjects.ScrollerSizer.Size = UDim2.new(1 / math.max(1, (math.min(ChatSettings.ChannelsBarFullTabSize, self.NumTabs))), 0, 1, 0)
    self:ScrollChannelsFrame(0)
end

function u47:ResizeChannelTabText(a2) -- Line: 250
    for k, v in pairs(self.ChannelTabs) do
        v:SetTextSize(a2)
    end
end

function u47:ScrollChannelsFrame(a2) -- Line: 256; upvalues: ChatSettings (val)
    if self.ScrollChannelsFrameLock then
        return
    end

    self.ScrollChannelsFrameLock = true
    local ChannelsBarFullTabSize = ChatSettings.ChannelsBarFullTabSize
    local v1 = self.CurPageNum + a2

    if v1 < 0 then
        v1 = 0
    elseif v1 > 0 and self.NumTabs < v1 + ChannelsBarFullTabSize then
        v1 = self.NumTabs - ChannelsBarFullTabSize
    end

    self.CurPageNum = v1
    v1 = UDim2.new(-self.CurPageNum, 0, 0, 0)
    self.GuiObjects.PageLeftButton.Visible = 0 < self.CurPageNum
    self.GuiObjects.PageRightButton.Visible = self.CurPageNum + ChannelsBarFullTabSize
        < self.NumTabs

    if a2 == 0 then
        self.ScrollChannelsFrameLock = false
        return
    end

    self:WaitUntilParentedCorrectly()

    self.GuiObjects.ScrollerFrame:TweenPosition(
        v1,
        Enum.EasingDirection.InOut,
        Enum.EasingStyle.Quad,
        0.15,
        true,
        function() -- Line: 282; upvalues: self (val)
            self.ScrollChannelsFrameLock = false
        end
    )
end

function u47:FadeOutBackground(a2) -- Line: 291; upvalues: u46 (val)
    for k, v in pairs(self.ChannelTabs) do
        v:FadeOutBackground(a2)
    end

    self.AnimParams.Background_TargetTransparency = 1
    self.AnimParams.Background_NormalizedExptValue = u46:NormalizedDefaultExptValueInSeconds(a2)
end

function u47:FadeInBackground(a2) -- Line: 300; upvalues: u46 (val)
    for k, v in pairs(self.ChannelTabs) do
        v:FadeInBackground(a2)
    end

    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = u46:NormalizedDefaultExptValueInSeconds(a2)
end

function u47:FadeOutText(a2) -- Line: 309
    for k, v in pairs(self.ChannelTabs) do
        v:FadeOutText(a2)
    end
end

function u47:FadeInText(a2) -- Line: 315
    for k, v in pairs(self.ChannelTabs) do
        v:FadeInText(a2)
    end
end

function u47:AnimGuiObjects() -- Line: 321
    self.GuiObjects.PageLeftButton.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.PageRightButton.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.PageLeftButtonArrow.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.PageRightButtonArrow.ImageTransparency = self.AnimParams.Background_CurrentTransparency
end

function u47:InitializeAnimParams() -- Line: 328; upvalues: u46 (val)
    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_CurrentTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = u46:NormalizedDefaultExptValueInSeconds(0)
end

function u47:Update(a2) -- Line: 334; upvalues: u46 (val)
    for k, v in pairs(self.ChannelTabs) do
        v:Update(a2)
    end

    self.AnimParams.Background_CurrentTransparency = u46:Expt(self.AnimParams.Background_CurrentTransparency, self.AnimParams.Background_TargetTransparency, self.AnimParams.Background_NormalizedExptValue, a2)
    self:AnimGuiObjects()
end

function u47:WaitUntilParentedCorrectly() -- Line: 349
    while true do
        if self.GuiObject:IsDescendantOf((game:GetService("Players")).LocalPlayer) then
            break
        end

        self.GuiObject.AncestryChanged:wait()
    end
end

function v1.new() -- Line: 355; upvalues: u47 (val), ChatSettings (val)
    local u3 = setmetatable(
        {},
        u47
    )
    u3.GuiObject = nil
    u3.GuiObjects = {}
    u3.ChannelTabs = {}
    u3.NumTabs = 0
    u3.CurPageNum = 0
    u3.ScrollChannelsFrameLock = false
    u3.AnimParams = {}

    u3:InitializeAnimParams()

    ChatSettings.SettingsChanged:connect(function(a1, a2) -- Line: 371; upvalues: u3 (val)
        if a1 == "ChatChannelsTabTextSize" then
            u3:ResizeChannelTabText(a2)
        end
    end)

    return u3
end

return v1