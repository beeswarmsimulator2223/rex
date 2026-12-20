-- Script path: game:GetService("ReplicatedStorage").LightningBolt.FastSignal
-- Decompile time: 1.10 ms

local v1 = false
local BindableEvent = Instance.new("BindableEvent")
local u5 = false

BindableEvent.Event:Connect(function() -- Line: 7; upvalues: u5 (ref)
    u5 = true
end)

BindableEvent:Fire()
BindableEvent:Destroy()

if not u5 then
    v1 = true
end

local Deferred = require(script.Deferred)
local Immediate = require(script.Immediate)
local v2 = v1 and Deferred or Immediate
v2.Deferred = Deferred
v2.Immediate = Immediate

return v2