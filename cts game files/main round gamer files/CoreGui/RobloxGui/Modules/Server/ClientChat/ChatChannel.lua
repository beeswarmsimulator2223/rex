-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatChannel
-- Decompile time: 6.42 ms

local success, err = pcall(function() -- Line: 7
    return UserSettings():IsUserFeatureEnabled("UserFlagRemoveMessageFromMessageLog")
end)
local u5 = success and err
local success_2, err_2 = pcall(function() -- Line: 15
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local u11 = success_2 and err_2
local v1 = {}
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u35 = nil

if u11 then
    u35 = Parent:FindFirstChild("ChatTranslationEnabled")

    if u35 == nil then
        local u36 = nil
        u36 = (Parent.ChildAdded:Connect(function(a1) -- Line: 35; upvalues: u35 (ref), u36 (ref)
            if a1.Name == "ChatTranslationEnabled" then
                u35 = a1
                u36:Disconnect()
            end
        end))
    end
end

local u43 = {}
u43.__index = u43

function u43.Destroy(a1) -- Line: 50
    a1.Destroyed = true
end

function u43.SetActive(a1, a2) -- Line: 54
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

function u43:UpdateMessageFiltered(a2) -- Line: 69; upvalues: u11 (ref), u35 (ref), u5 (ref)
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

    if u11 and u35 ~= nil and u35.Value then
        v3.TranslatedMessage = a2.TranslatedMessage
        v3.ShowTranslated = true
    end

    if not self.Active then
        return
    end

    if u5 and v3.Message == "" then
        table.remove(self.MessageLog, v2)
    end

    self.MessageLogDisplay:UpdateMessageFiltered(v3)
end

function u43:AddMessageToChannel(a2) -- Line: 105; upvalues: ChatSettings (val)
    table.insert(self.MessageLog, a2)

    if self.Active then
        self.MessageLogDisplay:AddMessage(a2)
    end

    if ChatSettings.MessageHistoryLengthPerChannel < #self.MessageLog then
        self:RemoveLastMessageFromChannel()
    end
end

function u43:InternalAddMessageAtTimeStamp(a2) -- Line: 115
    local v1 = #self.MessageLog

    for i = 1, v1 do
        if a2.Time < self.MessageLog[i].Time then
            table.insert(self.MessageLog, i, a2)
            return
        end
    end

    table.insert(self.MessageLog, a2)
end

function u43.AddMessagesToChannelByTimeStamp(a1, a2, a3) -- Line: 125; upvalues: ChatSettings (val)
    local v1 = #a2

    for i = a3, v1 do
        a1:InternalAddMessageAtTimeStamp(a2[i])
    end

    while true do
        if not (ChatSettings.MessageHistoryLengthPerChannel < #a1.MessageLog) then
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

function u43:AddMessageToChannelByTimeStamp(a2) -- Line: 140; upvalues: ChatSettings (val)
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

            if ChatSettings.MessageHistoryLengthPerChannel < #self.MessageLog then
                self:RemoveLastMessageFromChannel()
            end

            if self.Active then
                self.MessageLogDisplay:AddMessageAtIndex(a2, i)
            end

            return
        end
    end
end

function u43:RemoveLastMessageFromChannel() -- Line: 170
    table.remove(self.MessageLog, 1)

    if self.Active then
        self.MessageLogDisplay:RemoveLastMessage()
    end
end

function u43.ClearMessageLog(a1) -- Line: 178
    a1.MessageLog = {}

    if a1.Active then
        a1.MessageLogDisplay:Clear()
    end
end

function u43.RegisterChannelTab(a1, a2) -- Line: 186
    a1.ChannelTab = a2
end

function v1.new(a1, a2) -- Line: 193; upvalues: u43 (val)
    local v1 = setmetatable(
        {},
        u43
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