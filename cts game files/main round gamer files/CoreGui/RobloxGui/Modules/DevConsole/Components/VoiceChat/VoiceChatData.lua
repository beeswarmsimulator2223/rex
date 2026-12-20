-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceChat.VoiceChatData
-- Decompile time: 1.10 ms

local Signal = require(script.Parent.Parent.Parent.Signal)
local VoiceChatService = game:GetService("VoiceChatService")
local u12 = {}
u12.__index = u12

function u12.new() -- Line: 9; upvalues: u12 (val), Signal (val)
    local v1 = {}
    setmetatable(v1, u12)

    v1._statsUpdated = Signal.new()
    v1._statsData = {}
    v1._isRunning = false

    return v1
end

function u12.Signal(a1) -- Line: 19
    return a1._statsUpdated
end

function u12.getCurrentData(a1) -- Line: 23
    return a1._statsData
end

function u12.isRunning(a1) -- Line: 27
    return a1._isRunning
end

function u12.start(a1) -- Line: 31; upvalues: VoiceChatService (val)
    if VoiceChatService and not a1._statsListenerConnection then
        a1._statsListenerConnection = VoiceChatService.VoiceChatStatsCollected:Connect(function()
            -- Line: 33
            -- upvalues: a1 (val), VoiceChatService (upval)
            a1._statsData = VoiceChatService:lastVoiceChatStats()
            a1._statsUpdated:Fire(a1._statsData)
        end)
        a1._isRunning = true
    end
end

function u12.stop(a1) -- Line: 41
    a1._isRunning = false

    if a1._statsListenerConnection then
        a1._statsListenerConnection:Disconnect()
    end
end

return u12