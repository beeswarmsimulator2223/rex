-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.CommandProcessor
-- Decompile time: 3.28 ms

local v1 = {}
local u1 = {}
u1.__index = u1
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local CommandModules = ClientChatModules:WaitForChild("CommandModules")
local Util = require(CommandModules:WaitForChild("Util"))
local Parent = script.Parent
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))

function u1:SetupCommandProcessors() -- Line: 19; upvalues: CommandModules (val), Util (val)
    local v1, v2, v3
    local Children = CommandModules:GetChildren()
    local v4 = #Children
    local v5 = self

    for i = 1, v4 do
        if Children[i]:IsA("ModuleScript") and Children[i].Name ~= "Util" then
            v1 = require(Children[i])
            v2 = v1[Util.KEY_COMMAND_PROCESSOR_TYPE]
            v3 = v1[Util.KEY_PROCESSOR_FUNCTION]

            if v2 == Util.IN_PROGRESS_MESSAGE_PROCESSOR then
                table.insert(v5.InProgressMessageProcessors, v3)
            elseif v2 == Util.COMPLETED_MESSAGE_PROCESSOR then
                table.insert(v5.CompletedMessageProcessors, v3)
            end
        end
    end
end

function u1.ProcessCompletedChatMessage(a1, a2, a3) -- Line: 37; upvalues: ChatSettings (val)
    local v1 = #a1.CompletedMessageProcessors

    for i = 1, v1 do
        if a1.CompletedMessageProcessors[i](a2, a3, ChatSettings) then
            return true
        end
    end

    return false
end

function u1.ProcessInProgressChatMessage(a1, a2, a3, a4) -- Line: 47; upvalues: ChatSettings (val)
    local v1
    local v2 = #a1.InProgressMessageProcessors

    for i = 1, v2 do
        v1 = a1.InProgressMessageProcessors[i](a2, a3, a4, ChatSettings)

        if v1 then
            return v1
        end
    end

    return nil
end

function v1.new() -- Line: 60; upvalues: u1 (val)
    local v1 = setmetatable(
        {},
        u1
    )
    v1.CompletedMessageProcessors = {}
    v1.InProgressMessageProcessors = {}

    v1:SetupCommandProcessors()

    return v1
end

return v1