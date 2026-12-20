-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChannelsBar
-- Decompile time: 13.62 ms

local v1 = {}
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChannelsTab = require(Parent:WaitForChild("ChannelsTab"))
local MessageSender = require(Parent:WaitForChild("MessageSender"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local CurveUtil = require(Parent:WaitForChild("CurveUtil"))
local u36 = {}
u36.__index = u36

function u36.CreateGuiObjects(a1, a2) -- Line: 24; upvalues: ChatSettings (val), MessageSender (val)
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
    local Frame_5 = Instance.new("Frame")
    Frame_5.Selectable = false
    Frame_5.Name = "ScrollerFrame"
    Frame_5.BackgroundTransparency = 1
    Frame_5.Size = UDim2.new(1, 0, 1, 0)
    Frame_5.Position = UDim2.new(0, 0, 0, 0)
    Frame_5.Parent = Frame_4
    local Frame_6 = Instance.new("Frame")
    Frame_6.Selectable = false
    Frame_6.Size = UDim2.new(1, 0, 1, 0)
    Frame_6.Position = UDim2.new(0, 0, 0, 0)
    Frame_6.ClipsDescendants = true
    Frame_6.BackgroundTransparency = 1
    Frame_6.Parent = Frame_2
    local Frame = Instance.new("Frame")
    Frame.Selectable = false
    Frame.Name = "LeaveConfirmationFrame"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(0, 0, 1, 0)
    Frame.BackgroundTransparency = 0.6
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.Parent = Frame_6
    local TextButton = Instance.new("TextButton")
    TextButton.Selectable = false
    TextButton.Size = UDim2.new(1, 0, 1, 0)
    TextButton.BackgroundTransparency = 1
    TextButton.Text = ""
    TextButton.Parent = Frame
    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.Selectable = false
    TextButton_2.Size = UDim2.new(0.25, 0, 1, 0)
    TextButton_2.BackgroundTransparency = 1
    TextButton_2.Font = ChatSettings.DefaultFont
    TextButton_2.TextSize = 18
    TextButton_2.TextStrokeTransparency = 0.75
    TextButton_2.Position = UDim2.new(0, 0, 0, 0)
    TextButton_2.TextColor3 = Color3.new(0, 1, 0)
    TextButton_2.Text = "Confirm"
    TextButton_2.Parent = Frame
    local v1 = TextButton_2:Clone()
    v1.Parent = Frame
    v1.Position = UDim2.new(0.75, 0, 0, 0)
    v1.TextColor3 = Color3.new(1, 0, 0)
    v1.Text = "Cancel"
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

    TextButton_2.MouseButton1Click:connect(function()
        -- Line: 116
        -- upvalues: MessageSender (upval), StringValue (val), Frame (val), Position (val)
        MessageSender:SendMessage(string.format("/leave %s", StringValue.Value), nil)
        Frame:TweenPosition(Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)

    v1.MouseButton1Click:connect(function() -- Line: 120; upvalues: Frame (val), Position (val)
        Frame:TweenPosition(Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)

    local v2 = Instance.new("ImageButton", Frame_2)
    v2.Selectable = ChatSettings.GamepadNavigationEnabled
    v2.Name = "PageLeftButton"
    v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
    v2.Size = UDim2.new(0.7, 0, 0.7, 0)
    v2.BackgroundTransparency = 1
    v2.Position = UDim2.new(0, 4, 0.15000000000000002, 0)
    v2.Visible = false
    v2.Image = "rbxassetid://471630199"
    local v3 = Instance.new("ImageLabel", v2)
    v3.Name = "ArrowLabel"
    v3.BackgroundTransparency = 1
    v3.Size = UDim2.new(0.4, 0, 0.4, 0)
    v3.Image = "rbxassetid://471630112"
    local v4 = Instance.new("Frame", Frame_2)
    v4.Selectable = false
    v4.BackgroundTransparency = 1
    v4.Name = "PositionalHelper"
    v4.Size = v2.Size
    v4.SizeConstraint = v2.SizeConstraint
    v4.Position = UDim2.new(1, 0, 0.15000000000000002, 0)
    local v5 = v2:Clone()
    v5.Parent = v4
    v5.Name = "PageRightButton"
    v5.Size = UDim2.new(1, 0, 1, 0)
    v5.SizeConstraint = Enum.SizeConstraint.RelativeXY
    v5.Position = UDim2.new(-1, -4, 0, 0)
    local v6 = UDim2.new(0.05, 0, 0, 0)
    v5.ArrowLabel.Position = UDim2.new(0.3, 0, 0.3, 0) + v6
    v2.ArrowLabel.Position = UDim2.new(0.3, 0, 0.3, 0) - v6
    v2.ArrowLabel.Rotation = 180
    a1.GuiObject = Frame_2
    a1.GuiObjects.BaseFrame = Frame_2
    a1.GuiObjects.ScrollerSizer = Frame_4
    a1.GuiObjects.ScrollerFrame = Frame_5
    a1.GuiObjects.PageLeftButton = v2
    a1.GuiObjects.PageRightButton = v5
    a1.GuiObjects.LeaveConfirmationFrame = Frame
    a1.GuiObjects.LeaveConfirmationNotice = TextLabel
    a1.GuiObjects.PageLeftButtonArrow = v2.ArrowLabel
    a1.GuiObjects.PageRightButtonArrow = v5.ArrowLabel

    a1:AnimGuiObjects()

    v2.MouseButton1Click:connect(function() -- Line: 188; upvalues: a1 (val)
        a1:ScrollChannelsFrame(-1)
    end)

    v5.MouseButton1Click:connect(function() -- Line: 189; upvalues: a1 (val)
        a1:ScrollChannelsFrame(1)
    end)

    a1:ScrollChannelsFrame(0)
end

function u36:UpdateMessagePostedInChannel(a2) -- Line: 195
    local ChannelTab = self:GetChannelTab(a2)

    if ChannelTab then
        ChannelTab:UpdateMessagePostedInChannel()
        return
    end

    warn("ChannelsTab '" .. a2 .. "' does not exist!")
end

function u36.AddChannelTab(a1, a2) -- Line: 204; upvalues: ChannelsTab (val), ChatSettings (val)
    if a1:GetChannelTab(a2) then
        error("Channel tab '" .. a2 .. "'already exists!")
    end

    local u16 = ChannelsTab.new(a2)
    u16.GuiObject.Parent = a1.GuiObjects.ScrollerFrame
    a1.ChannelTabs[a2:lower()] = u16
    a1.NumTabs = a1.NumTabs + 1

    a1:OrganizeChannelTabs()

    if ChatSettings.RightClickToLeaveChannelEnabled then
        u16.NameTag.MouseButton2Click:connect(function() -- Line: 217; upvalues: a1 (val), u16 (val)
            a1.LeaveConfirmationNotice.Text = string.format("Leave channel %s?", u16.ChannelName)
            a1.LeaveConfirmationFrame.LeaveTarget.Value = u16.ChannelName

            a1.LeaveConfirmationFrame:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.2, true)
        end)
    end

    return u16
end

function u36.RemoveChannelTab(a1, a2) -- Line: 227
    if not a1:GetChannelTab(a2) then
        error("Channel tab '" .. a2 .. "'does not exist!")
    end

    local v1 = a2:lower()
    a1.ChannelTabs[v1]:Destroy()

    a1.ChannelTabs[v1] = nil
    a1.NumTabs = a1.NumTabs - 1

    a1:OrganizeChannelTabs()
end

function u36:GetChannelTab(a2) -- Line: 240
    return self.ChannelTabs[a2:lower()]
end

function u36:OrganizeChannelTabs() -- Line: 244; upvalues: ChatSettings (val)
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

function u36:ResizeChannelTabText(a2) -- Line: 266
    for k, v in pairs(self.ChannelTabs) do
        v:SetTextSize(a2)
    end
end

function u36:ScrollChannelsFrame(a2) -- Line: 272; upvalues: ChatSettings (val)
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
    local v2 = UDim2.new(-self.CurPageNum, 0, 0, 0)
    self.GuiObjects.PageLeftButton.Visible = 0 < self.CurPageNum
    self.GuiObjects.PageRightButton.Visible = self.CurPageNum + ChannelsBarFullTabSize
        < self.NumTabs

    if a2 == 0 then
        self.ScrollChannelsFrameLock = false
        return
    end

    self:WaitUntilParentedCorrectly()

    self.GuiObjects.ScrollerFrame:TweenPosition(
        v2,
        Enum.EasingDirection.InOut,
        Enum.EasingStyle.Quad,
        0.15,
        true,
        function() -- Line: 298; upvalues: self (val)
            self.ScrollChannelsFrameLock = false
        end
    )
end

function u36:FadeOutBackground(a2) -- Line: 307; upvalues: CurveUtil (val)
    for k, v in pairs(self.ChannelTabs) do
        v:FadeOutBackground(a2)
    end

    self.AnimParams.Background_TargetTransparency = 1
    self.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u36:FadeInBackground(a2) -- Line: 316; upvalues: CurveUtil (val)
    for k, v in pairs(self.ChannelTabs) do
        v:FadeInBackground(a2)
    end

    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(a2)
end

function u36:FadeOutText(a2) -- Line: 325
    for k, v in pairs(self.ChannelTabs) do
        v:FadeOutText(a2)
    end
end

function u36:FadeInText(a2) -- Line: 331
    for k, v in pairs(self.ChannelTabs) do
        v:FadeInText(a2)
    end
end

function u36:AnimGuiObjects() -- Line: 337
    self.GuiObjects.PageLeftButton.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.PageRightButton.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.PageLeftButtonArrow.ImageTransparency = self.AnimParams.Background_CurrentTransparency
    self.GuiObjects.PageRightButtonArrow.ImageTransparency = self.AnimParams.Background_CurrentTransparency
end

function u36:InitializeAnimParams() -- Line: 344; upvalues: CurveUtil (val)
    self.AnimParams.Background_TargetTransparency = 0.6
    self.AnimParams.Background_CurrentTransparency = 0.6
    self.AnimParams.Background_NormalizedExptValue = CurveUtil:NormalizedDefaultExptValueInSeconds(0)
end

function u36:Update(a2) -- Line: 350; upvalues: CurveUtil (val)
    for k, v in pairs(self.ChannelTabs) do
        v:Update(a2)
    end

    self.AnimParams.Background_CurrentTransparency = CurveUtil:Expt(self.AnimParams.Background_CurrentTransparency, self.AnimParams.Background_TargetTransparency, self.AnimParams.Background_NormalizedExptValue, a2)
    self:AnimGuiObjects()
end

function u36:WaitUntilParentedCorrectly() -- Line: 366
    while true do
        if self.GuiObject:IsDescendantOf((game:GetService("Players")).LocalPlayer) then
            break
        end

        self.GuiObject.AncestryChanged:wait()
    end
end

function v1.new() -- Line: 375; upvalues: u36 (val), ChatSettings (val)
    local u3 = setmetatable(
        {},
        u36
    )
    u3.GuiObject = nil
    u3.GuiObjects = {}
    u3.ChannelTabs = {}
    u3.NumTabs = 0
    u3.CurPageNum = 0
    u3.ScrollChannelsFrameLock = false
    u3.AnimParams = {}

    u3:InitializeAnimParams()

    ChatSettings.SettingsChanged:connect(function(a1, a2) -- Line: 391; upvalues: u3 (val)
        if a1 == "ChatChannelsTabTextSize" then
            u3:ResizeChannelTabText(a2)
        end
    end)

    return u3
end

return v1