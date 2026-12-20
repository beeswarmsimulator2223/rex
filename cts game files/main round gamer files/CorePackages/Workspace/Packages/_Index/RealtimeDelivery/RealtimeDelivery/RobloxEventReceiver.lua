-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.RobloxEventReceiver
-- Decompile time: 2.43 ms

local Parent = (script:FindFirstAncestor("RealtimeDelivery")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local HttpService = game:GetService("HttpService")
local u15 = {}
u15.__index = u15

function u15.observeEvent(a1, a2, a3) -- Line: 14; upvalues: Signal (val)
    assert(type(a2) == "string", "Expected namespace to be a string")
    assert(type(a3) == "function", "Expected callback to be a function")

    local v1 = a1.namespaceTable[a2]

    if v1 == nil then
        v1 = Signal.new()
        a1.namespaceTable[a2] = v1
    end

    return v1:connect(a3)
end

function u15.new(a1) -- Line: 27; upvalues: u15 (val), HttpService (val)
    local u1 = {namespaceTable = {}}
    setmetatable(u1, u15)

    u1.connections = {
        a1.RobloxEventReceived:Connect(function(a1) -- Line: 34; upvalues: u1 (val), HttpService (upval)
            local v1
            local v2 = u1.namespaceTable[a1.namespace]

            if v2 == nil then
                return
            end

            if not a1.detail or a1.detail == "" then
                v1 = {}
            else
                local success, err = pcall(function() -- Line: 43; upvalues: HttpService (upval), a1 (val)
                    return HttpService:JSONDecode(a1.detail)
                end)
                v1 = success and err or a1.detail
            end

            v2:fire(v1, a1.detailType)
        end),
        (a1.RobloxConnectionChanged:Connect(function(a1, a2, a3, a4)
            -- Line: 60
            -- upvalues: u1 (val), HttpService (upval)
            local v1 = u1.namespaceTable[a1]

            if v1 == nil then
                return
            end

            local v2 = nil

            if a4 then
                local success, err = pcall(function() -- Line: 69; upvalues: HttpService (upval), a4 (val)
                    return HttpService:JSONDecode(a4)
                end)
                v2 = if not success then {} else err
            end

            v1:fire(a2, a3, v2)
        end)),
    }

    return u1
end

return u15