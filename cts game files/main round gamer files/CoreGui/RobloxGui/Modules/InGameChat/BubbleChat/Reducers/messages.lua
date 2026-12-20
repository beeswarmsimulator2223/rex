-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Reducers.messages
-- Decompile time: 1.61 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local AddMessage = require(script.Parent.Parent.Actions.AddMessage)
local RemoveMessage = require(script.Parent.Parent.Actions.RemoveMessage)
local SetMessageText = require(script.Parent.Parent.Actions.SetMessageText)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddMessage.name] = function(a1, a2) -- Line: 13; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.message.id] = a2.message

    return join(a1, v1)
end

v1[RemoveMessage.name] = function(a1, a2) -- Line: 19; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.message.id] = Cryo.None

    return join(a1, v1)
end

v1[SetMessageText.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val)
    local v1 = a1[a2.messageId]

    if not v1 then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v2 = {}
    v2[a2.messageId] = (Cryo.Dictionary.join(
        v1,
        {text = a2.newText}
    ))

    return join(a1, v2)
end

return (createReducer(
    {},
    v1
))