-- Script path: game:GetService("Chat").ChatScript.ChatMain.MessageLogDisplay
-- Decompile time: 25.70 ms

local success, err = pcall(function() -- Line: 2
    return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
local u5 = success and err
local u6 = {ScrollBarThickness = 4}
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local MessageLabelCreator = require(Parent:WaitForChild("MessageLabelCreator"))
local CurveUtil = require(Parent:WaitForChild("CurveUtil"))
local u37 = require(ClientChatModules:WaitForChild("ChatSettings"))
local u40 = MessageLabelCreator.new()
local u41 = {}
u41.__index = u41

local function CreateGuiObjects() -- Line: 24; upvalues: u37 (val), u6 (val)
    local Frame = Instance.new("Frame")
    Frame.Selectable = false
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Selectable = u37.GamepadNavigationEnabled
    ScrollingFrame.Name = "Scroller"
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.Position = UDim2.new(0, 0, 0, 3)
    ScrollingFrame.Size = UDim2.new(1, -4, 1, -6)
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    ScrollingFrame.ScrollBarThickness = u6.ScrollBarThickness
    ScrollingFrame.Active = true
    ScrollingFrame.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = ScrollingFrame

    return Frame, ScrollingFrame, UIListLayout
end

function u41:Destroy() -- Line: 49
    self.GuiObject:Destroy()

    self.Destroyed = true
end

function u41.SetActive(a1, a2) -- Line: 54
    a1.GuiObject.Visible = a2
end

function u41.UpdateMessageFiltered(a1, a2) -- Line: 58; upvalues: u5 (ref)
    local v1
    local v2 = nil
    local v3 = 1
    local MessageObjectLog = a1.MessageObjectLog

    while v3 <= #MessageObjectLog do
        v1 = MessageObjectLog[v3]

        if v1.ID == a2.ID then
            v2 = v1
            break
        end

        v3 = v3 + 1
    end

    if v2 then
        if u5 then
            if a2.Message == "" then
                a1:RemoveMessageAtIndex(v3)
                return
            end

            v2.UpdateTextFunction(a2)
            a1:PositionMessageLabelInWindow(v2, v3)

            return
        end

        v2.UpdateTextFunction(a2)
        a1:PositionMessageLabelInWindow(v2, v3)
    end
end

function u41.AddMessage(a1, a2) -- Line: 89; upvalues: u40 (val)
    a1:WaitUntilParentedCorrectly()

    local v1 = u40:CreateMessageLabel(a2, a1.CurrentChannelName)

    if v1 == nil then
        return
    end

    table.insert(a1.MessageObjectLog, v1)
    a1:PositionMessageLabelInWindow(v1, #a1.MessageObjectLog)
end

function u41:RemoveMessageAtIndex(a2) -- Line: 101
    self:WaitUntilParentedCorrectly()

    local v1 = self.MessageObjectLog[a2]

    if v1 then
        v1:Destroy()
        table.remove(self.MessageObjectLog, a2)
    end
end

function u41.AddMessageAtIndex(a1, a2, a3) -- Line: 112; upvalues: u40 (val)
    local v1 = u40:CreateMessageLabel(a2, a1.CurrentChannelName)

    if v1 == nil then
        return
    end

    table.insert(a1.MessageObjectLog, a3, v1)
    a1:PositionMessageLabelInWindow(v1, a3)
end

function u41.RemoveLastMessage(a1) -- Line: 123
    a1:WaitUntilParentedCorrectly()
    a1.MessageObjectLog[1]:Destroy()
    table.remove(a1.MessageObjectLog, 1)
end

function u41:IsScrolledDown() -- Line: 132
    local Offset = self.Scroller.CanvasSize.Y.Offset
    local Y = self.Scroller.AbsoluteWindowSize.Y
    local v1 = true

    if not (Offset < Y) then
        v1 = Offset - self.Scroller.CanvasPosition.Y <= Y + 5
    end

    return v1
end

function u41:UpdateMessageTextHeight(a2) -- Line: 141
    local BaseFrame = a2.BaseFrame

    for i = 1, 10 do
        if a2.BaseMessage.TextFits then
            break
        end

        BaseFrame.Size = UDim2.new(1, 0, 0, a2.GetHeightFunction(self.Scroller.AbsoluteSize.X - i))
    end
end

function u41:PositionMessageLabelInWindow(a2, a3) -- Line: 153
    self:WaitUntilParentedCorrectly()

    local v1 = self:IsScrolledDown()
    local BaseFrame = a2.BaseFrame
    local LayoutOrder = 1

    if self.MessageObjectLog[a3 - 1] then
        LayoutOrder = if a3 ~= #self.MessageObjectLog then
            self.MessageObjectLog[a3 - 1].BaseFrame.LayoutOrder
        else
            self.MessageObjectLog[a3 - 1].BaseFrame.LayoutOrder + 1
    end

    BaseFrame.LayoutOrder = LayoutOrder
    BaseFrame.Size = UDim2.new(1, 0, 0, a2.GetHeightFunction(self.Scroller.AbsoluteSize.X))
    BaseFrame.Parent = self.Scroller

    if a2.BaseMessage then
        self:UpdateMessageTextHeight(a2)
    end

    if v1 then
        self.Scroller.CanvasPosition = Vector2.new(0, (math.max(0, self.Scroller.CanvasSize.Y.Offset - self.Scroller.AbsoluteSize.Y)))
    end
end

function u41:ReorderAllMessages() -- Line: 183
    self:WaitUntilParentedCorrectly()

    if self.GuiObject.AbsoluteSize.Y < 1 then
        return
    end

    local CanvasPosition = self.Scroller.CanvasPosition
    local v1 = self:IsScrolledDown()

    for k, v in pairs(self.MessageObjectLog) do
        self:UpdateMessageTextHeight(v)
    end

    if not v1 then
        self.Scroller.CanvasPosition = CanvasPosition
        return
    end

    self.Scroller.CanvasPosition = Vector2.new(0, (math.max(0, self.Scroller.CanvasSize.Y.Offset - self.Scroller.AbsoluteSize.Y)))
end

function u41.Clear(a1) -- Line: 203
    for k, v in pairs(a1.MessageObjectLog) do
        v:Destroy()
    end

    a1.MessageObjectLog = {}
end

function u41.SetCurrentChannelName(a1, a2) -- Line: 210
    a1.CurrentChannelName = a2
end

function u41.FadeOutBackground(a1, a2) -- Line: 214
end

function u41.FadeInBackground(a1, a2) -- Line: 218
end

function u41.FadeOutText(a1, a2) -- Line: 222; upvalues: CurveUtil (val)
    local v1 = #a1.MessageObjectLog
    local v2, v3 = a1, a2

    for i = 1, v1 do
        if v2.MessageObjectLog[i].FadeOutFunction then
            v2.MessageObjectLog[i].FadeOutFunction(v3, CurveUtil)
        end
    end
end

function u41.FadeInText(a1, a2) -- Line: 230; upvalues: CurveUtil (val)
    local v1 = #a1.MessageObjectLog
    local v2, v3 = a1, a2

    for i = 1, v1 do
        if v2.MessageObjectLog[i].FadeInFunction then
            v2.MessageObjectLog[i].FadeInFunction(v3, CurveUtil)
        end
    end
end

function u41.Update(a1, a2) -- Line: 238; upvalues: CurveUtil (val)
    local v1 = #a1.MessageObjectLog
    local v2, v3 = a1, a2

    for i = 1, v1 do
        if v2.MessageObjectLog[i].UpdateAnimFunction then
            v2.MessageObjectLog[i].UpdateAnimFunction(v3, CurveUtil)
        end
    end
end

function u41:WaitUntilParentedCorrectly() -- Line: 246
    while true do
        if self.GuiObject:IsDescendantOf((game:GetService("Players")).LocalPlayer) then
            break
        end

        self.GuiObject.AncestryChanged:wait()
    end
end

function u6.new() -- Line: 252; upvalues: u41 (val), CreateGuiObjects (val)
    local u3 = setmetatable(
        {},
        u41
    )
    u3.Destroyed = false
    local v1, v2, v3 = CreateGuiObjects()
    u3.GuiObject = v1
    u3.Scroller = v2
    u3.Layout = v3
    u3.MessageObjectLog = {}
    u3.Name = "MessageLogDisplay"
    u3.GuiObject.Name = "Frame_" .. u3.Name
    u3.CurrentChannelName = ""

    ;(u3.GuiObject:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 268; upvalues: u3 (val)
        spawn(function() -- Line: 269; upvalues: u3 (upval)
            u3:ReorderAllMessages()
        end)
    end)

    local u25 = true
    ;(u3.Layout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
        -- Line: 274
        -- upvalues: u3 (val), u25 (ref)
        local AbsoluteContentSize = u3.Layout.AbsoluteContentSize
        u3.Scroller.CanvasSize = UDim2.new(0, 0, 0, AbsoluteContentSize.Y)

        if u25 then
            local AbsoluteWindowSize = u3.Scroller.AbsoluteWindowSize
            u3.Scroller.CanvasPosition = Vector2.new(0, AbsoluteContentSize.Y - AbsoluteWindowSize.Y)
        end
    end)

    ;(u3.Scroller:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
        -- Line: 283
        -- upvalues: u25 (ref), u3 (val)
        u25 = u3:IsScrolledDown()
    end)

    return u3
end

return u6