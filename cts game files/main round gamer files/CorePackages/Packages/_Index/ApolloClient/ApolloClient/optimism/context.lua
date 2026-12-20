-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.optimism.context
-- Decompile time: 0.81 ms

local Parent = script.Parent.Parent
local v1 = {}

require(script.Parent.anyEntryTypes)

v1.parentEntrySlot = require(Parent.wry.context).Slot.new()
local context = require(Parent.wry.context)
v1.bindContext = context.bind
v1.noContext = context.noContext
v1.setTimeout = context.setTimeout

return v1