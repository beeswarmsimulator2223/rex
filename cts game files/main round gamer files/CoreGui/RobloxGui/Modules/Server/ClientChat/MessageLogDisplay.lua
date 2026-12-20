-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.MessageLogDisplay
-- Decompile time: 13.56 ms

local success, err = pcall(function() -- Line: 7
    return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
local u5 = success and err
local success_2, err_2 = pcall(function() -- Line: 15
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local u11 = success_2 and err_2
local u12 = {ScrollBarThickness = 4}
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local MessageLabelCreator = require(Parent:WaitForChild("MessageLabelCreator"))
local CurveUtil = require(Parent:WaitForChild("CurveUtil"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u44 = MessageLabelCreator.new()
local u45 = {}
u45.__index = u45

local function CreateGuiObjects() -- Line: 42; upvalues: ChatSettings (val), u12 (val)
    local Frame = Instance.new("Frame")
    Frame.Selectable = false
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Selectable = ChatSettings.GamepadNavigationEnabled
    ScrollingFrame.Name = "Scroller"
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.Position = UDim2.new(0, 0, 0, 3)
    ScrollingFrame.Size = UDim2.new(1, -4, 1, -6)
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    ScrollingFrame.ScrollBarThickness = u12.ScrollBarThickness
    ScrollingFrame.Active = true
    ScrollingFrame.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = ScrollingFrame

    return Frame, ScrollingFrame, UIListLayout
end

function u45:Destroy() -- Line: 67
    self.GuiObject:Destroy()

    self.Destroyed = true
end

function u45.SetActive(a1, a2) -- Line: 72
    a1.GuiObject.Visible = a2
end

function u45.UpdateMessageFiltered(a1, a2) -- Line: 76; upvalues: u5 (ref)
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

function u45:RefreshMessagePlacement(a2) -- Line: 107
    local v1
    local v2 = nil
    local v3 = 1
    local MessageObjectLog = self.MessageObjectLog

    while v3 <= #MessageObjectLog do
        v1 = MessageObjectLog[v3]

        if v1.ID == a2.ID then
            v2 = v1
            break
        end

        v3 = v3 + 1
    end

    if v2 then
        self:PositionMessageLabelInWindow(v2, v3)
    end
end

function u45.AddMessage(a1, a2) -- Line: 129; upvalues: u11 (ref), u44 (val)
    local v1
    a1:WaitUntilParentedCorrectly()

    if (if not u11 then
        u44:CreateMessageLabel(a2, a1.CurrentChannelName)
    else
        u44:CreateMessageLabel_Chat(
            a2,
            a1.CurrentChannelName,
            function() -- Line: 134; upvalues: a1 (val), a2 (val)
                a1:RefreshMessagePlacement(a2)
            end
        ))
        == nil then
        return
    end

    table.insert(a1.MessageObjectLog, v1)
    a1:PositionMessageLabelInWindow(v1, #a1.MessageObjectLog)
end

function u45:RemoveMessageAtIndex(a2) -- Line: 151
    self:WaitUntilParentedCorrectly()

    local v1 = self.MessageObjectLog[a2]

    if v1 then
        v1:Destroy()
        table.remove(self.MessageObjectLog, a2)
    end
end

function u45.AddMessageAtIndex(a1, a2, a3) -- Line: 162; upvalues: u11 (ref), u44 (val)
    local v1

    if (if not u11 then
        u44:CreateMessageLabel(a2, a1.CurrentChannelName)
    else
        u44:CreateMessageLabel_Chat(
            a2,
            a1.CurrentChannelName,
            function() -- Line: 165; upvalues: a1 (val), a2 (val)
                a1:RefreshMessagePlacement(a2)
            end
        ))
        == nil then
        return
    end

    table.insert(a1.MessageObjectLog, a3, v1)
    a1:PositionMessageLabelInWindow(v1, a3)
end

function u45.RemoveLastMessage(a1) -- Line: 183
    a1:WaitUntilParentedCorrectly()
    a1.MessageObjectLog[1]:Destroy()
    table.remove(a1.MessageObjectLog, 1)
end

function u45:IsScrolledDown() -- Line: 192
    local Offset = self.Scroller.CanvasSize.Y.Offset
    local Y = self.Scroller.AbsoluteWindowSize.Y
    local v1 = true

    if not (Offset < Y) then
        v1 = Offset - self.Scroller.CanvasPosition.Y <= Y + 5
    end

    return v1
end

function u45:UpdateMessageTextHeight(a2) -- Line: 201
    local BaseFrame = a2.BaseFrame

    for i = 1, 10 do
        if a2.BaseMessage.TextFits then
            break
        end

        BaseFrame.Size = UDim2.new(1, 0, 0, a2.GetHeightFunction(self.Scroller.AbsoluteSize.X - i))
    end
end

function u45:PositionMessageLabelInWindow(a2, a3) -- Line: 213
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

function u45:ReorderAllMessages() -- Line: 243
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

function u45.Clear(a1) -- Line: 265
    for k, v in pairs(a1.MessageObjectLog) do
        v:Destroy()
    end

    a1.MessageObjectLog = {}
end

function u45.SetCurrentChannelName(a1, a2) -- Line: 272
    a1.CurrentChannelName = a2
end

function u45.FadeOutBackground(a1, a2) -- Line: 276
end

function u45.FadeInBackground(a1, a2) -- Line: 280
end

function u45.FadeOutText(a1, a2) -- Line: 284; upvalues: CurveUtil (val)
    local v1 = #a1.MessageObjectLog
    local v2, v3 = a1, a2

    for i = 1, v1 do
        if v2.MessageObjectLog[i].FadeOutFunction then
            v2.MessageObjectLog[i].FadeOutFunction(v3, CurveUtil)
        end
    end
end

function u45.FadeInText(a1, a2) -- Line: 292; upvalues: CurveUtil (val)
    local v1 = #a1.MessageObjectLog
    local v2, v3 = a1, a2

    for i = 1, v1 do
        if v2.MessageObjectLog[i].FadeInFunction then
            v2.MessageObjectLog[i].FadeInFunction(v3, CurveUtil)
        end
    end
end

function u45.Update(a1, a2) -- Line: 300; upvalues: CurveUtil (val)
    local v1 = #a1.MessageObjectLog
    local v2, v3 = a1, a2

    for i = 1, v1 do
        if v2.MessageObjectLog[i].UpdateAnimFunction then
            v2.MessageObjectLog[i].UpdateAnimFunction(v3, CurveUtil)
        end
    end
end

function u45:WaitUntilParentedCorrectly() -- Line: 309
    while true do
        if self.GuiObject:IsDescendantOf((game:GetService("Players")).LocalPlayer) then
            break
        end

        self.GuiObject.AncestryChanged:wait()
    end
end

function u12.new() -- Line: 318; upvalues: u45 (val), CreateGuiObjects (val)
    local u3 = setmetatable(
        {},
        u45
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

    ;(u3.GuiObject:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 334; upvalues: u3 (val)
        spawn(function() -- Line: 335; upvalues: u3 (upval)
            u3:ReorderAllMessages()
        end)
    end)

    local u25 = true
    ;(u3.Layout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
        -- Line: 340
        -- upvalues: u3 (val), u25 (ref)
        local AbsoluteContentSize = u3.Layout.AbsoluteContentSize
        u3.Scroller.CanvasSize = UDim2.new(0, 0, 0, AbsoluteContentSize.Y)

        if u25 then
            local AbsoluteWindowSize = u3.Scroller.AbsoluteWindowSize
            u3.Scroller.CanvasPosition = Vector2.new(0, AbsoluteContentSize.Y - AbsoluteWindowSize.Y)
        end
    end)

    ;(u3.Scroller:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
        -- Line: 349
        -- upvalues: u25 (ref), u3 (val)
        u25 = u3:IsScrolledDown()
    end)

    return u3
end

return u12