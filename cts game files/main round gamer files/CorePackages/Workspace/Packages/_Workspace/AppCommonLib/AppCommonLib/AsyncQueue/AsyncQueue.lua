-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.AsyncQueue.AsyncQueue
-- Decompile time: 11.52 ms

local Parent = (script:FindFirstAncestor("AppCommonLib")).Parent
local Promise = require(Parent.Promise)

require(script.Parent.AsyncQueueTypes)

local u14 = {}
u14.__index = u14

function u14.new() -- Line: 26; upvalues: Promise (val), u14 (val)
    local v1 = {head = Promise.resolve()}
    setmetatable(v1, u14)

    return v1
end

function u14.request(a1, a2) -- Line: 34; upvalues: Promise (val); types: a1: table, a2: function
    local BindableEvent = Instance.new("BindableEvent")
    local u5 = false
    local u6 = false
    a1.head = a1.head:andThen(function()
        -- Line: 39
        -- upvalues: Promise (upval), u5 (ref), a2 (val), u6 (ref), BindableEvent (val)
        return Promise.new(function(a1)
            -- Line: 40
            -- upvalues: u5 (upval), a2 (upval), u6 (upval), BindableEvent (upval)
            if not u5 then
                pcall(a2)
            end

            if not u5 then
                u6 = true
                BindableEvent.Event:Wait()
            end

            BindableEvent:Destroy()
            a1()
        end)
    end)

    return function() -- Line: 53; upvalues: u6 (ref), BindableEvent (val), u5 (ref)
        if u6 then
            BindableEvent:Fire()
            return
        end

        u5 = true
    end
end

return u14