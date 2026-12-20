-- Script path: game:GetService("Chat").ChatScript.ChatMain.ChatChannel
-- Decompile time: 7.93 ms

local v1 = {}
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local u18 = require(ClientChatModules:WaitForChild("ChatSettings"))
local u19 = {}
u19.__index = u19

function u19.Destroy(a1) -- Line: 12
    a1.Destroyed = true
end

function u19.SetActive(a1, a2) -- Line: 16
    if a2 == a1.Active then
        return
    end

    if a2 ~= false then
        a1.MessageLogDisplay:SetCurrentChannelName(a1.Name)

        local v1 = #a1.MessageLog

        for i = 1, v1 do
            a1.MessageLogDisplay:AddMessage(a1.MessageLog[i])
        end
    else
        a1.MessageLogDisplay:Clear()
    end

    a1.Active = a2
end

function u19:UpdateMessageFiltered(a2) -- Line: 31
    local v1
    local v2 = 1
    local MessageLog = self.MessageLog
    local v3 = nil

    while v2 <= #MessageLog do
        v1 = MessageLog[v2]

        if v1.ID == a2.ID then
            v3 = v1
            break
        end

        v2 = v2 + 1
    end

    if not v3 then
        self:AddMessageToChannelByTimeStamp(a2)
        return
    end

    v3.Message = a2.Message
    v3.IsFiltered = true

    if not self.Active then
        return
    end

    self.MessageLogDisplay:UpdateMessageFiltered(v3)
end

function u19:AddMessageToChannel(a2) -- Line: 58; upvalues: u18 (val)
    table.insert(self.MessageLog, a2)

    if self.Active then
        self.MessageLogDisplay:AddMessage(a2)
    end

    if u18.MessageHistoryLengthPerChannel < #self.MessageLog then
        self:RemoveLastMessageFromChannel()
    end
end

function u19:InternalAddMessageAtTimeStamp(a2) -- Line: 68
    local v1 = #self.MessageLog

    for i = 1, v1 do
        if a2.Time < self.MessageLog[i].Time then
            table.insert(self.MessageLog, i, a2)
            return
        end
    end

    table.insert(self.MessageLog, a2)
end

function u19.AddMessagesToChannelByTimeStamp(a1, a2, a3) -- Line: 78; upvalues: u18 (val)
    local v1 = #a2

    for i = a3, v1 do
        a1:InternalAddMessageAtTimeStamp(a2[i])
    end

    while true do
        if not (u18.MessageHistoryLengthPerChannel < #a1.MessageLog) then
            break
        end

        table.remove(a1.MessageLog, 1)
    end

    if a1.Active then
        a1.MessageLogDisplay:Clear()

        v1 = #a1.MessageLog

        for j = 1, v1 do
            a1.MessageLogDisplay:AddMessage(a1.MessageLog[j])
        end
    end
end

function u19:AddMessageToChannelByTimeStamp(a2) -- Line: 93; upvalues: u18 (val)
    if not (#self.MessageLog >= 1) then
        self:AddMessageToChannel(a2)
        return
    end

    if a2.Time < self.MessageLog[1].Time then
        return
    end

    local Time_2 = a2.Time

    if self.MessageLog[#self.MessageLog].Time <= Time_2 then
        self:AddMessageToChannel(a2)
        return
    end

    local v1 = #self.MessageLog

    for i = 1, v1 do
        if a2.Time < self.MessageLog[i].Time then
            table.insert(self.MessageLog, i, a2)

            if u18.MessageHistoryLengthPerChannel < #self.MessageLog then
                self:RemoveLastMessageFromChannel()
            end

            if self.Active then
                self.MessageLogDisplay:AddMessageAtIndex(a2, i)
            end

            return
        end
    end
end

function u19:RemoveLastMessageFromChannel() -- Line: 123
    table.remove(self.MessageLog, 1)

    if self.Active then
        self.MessageLogDisplay:RemoveLastMessage()
    end
end

function u19.ClearMessageLog(a1) -- Line: 131
    a1.MessageLog = {}

    if a1.Active then
        a1.MessageLogDisplay:Clear()
    end
end

function u19.RegisterChannelTab(a1, a2) -- Line: 139
    a1.ChannelTab = a2
end

function v1.new(a1, a2) -- Line: 143; upvalues: u19 (val)
    local v1 = setmetatable(
        {},
        u19
    )
    v1.Destroyed = false
    v1.Active = false
    v1.MessageLog = {}
    v1.MessageLogDisplay = a2
    v1.ChannelTab = nil
    v1.Name = a1

    return v1
end

return v1