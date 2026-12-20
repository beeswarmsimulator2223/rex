-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Testing.createFakeRealtime
-- Decompile time: 3.38 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RobloxEventReceiver = require(Parent.RealtimeDelivery).RobloxEventReceiver
local createRealtimePort = require(AppChat.AppChatData.Ports.createRealtimePort)

local function createEngineSignal() -- Line: 16
    local u0 = {}
    return {
        Connect = function(a1, a2) -- Line: 19; upvalues: u0 (val); types: a2: function
            table.insert(u0, a2)
            return {
                Disconnect = function() -- Line: 22; upvalues: u0 (upval), a2 (val)
                    local v1 = table.find(u0, a2)

                    if v1 ~= nil then
                        table.remove(u0, v1)
                    end
                end,
            }
        end,
        Fire = function(a1, ...) -- Line: 30; upvalues: u0 (val)
            for i, j in table.clone(u0) do
                j(...)
            end
        end,
    }
end

return function()
    -- Line: 40
    -- upvalues: createEngineSignal (val), createRealtimePort (val), RobloxEventReceiver (val), HttpService (val)
    local u0 = {}
    u0.RobloxEventReceived = createEngineSignal()
    u0.RobloxConnectionChanged = createEngineSignal()

    return {
        port = createRealtimePort(function() -- Line: 46; upvalues: RobloxEventReceiver (upval), u0 (val)
            return RobloxEventReceiver.new(u0)
        end),
        push = function(a1, a2) -- Line: 50; upvalues: u0 (val), HttpService (upval); types: a1: string, a2: table
            u0.RobloxEventReceived:Fire({namespace = a1, detail = HttpService:JSONEncode(a2)})
        end,
    }
end