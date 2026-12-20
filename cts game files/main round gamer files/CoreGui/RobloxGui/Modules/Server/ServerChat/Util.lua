-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.Util
-- Decompile time: 4.84 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local StandardPriority = require(ClientChatModules:WaitForChild("ChatConstants")).StandardPriority

if StandardPriority == nil then
    StandardPriority = 10
end

local v1 = {}
v1.__index = v1
local u18 = {}
local u19 = {}
u19.__index = u19

function u19:RebuildProcessCommandsPriorities() -- Line: 25
    local v1
    self.RegisteredPriorites = {}
    local v2 = self

    for k, v in pairs(self.FunctionMap) do
        v1 = true

        for k2, i in pairs(v) do
            v1 = false
            break
        end

        if not v1 then
            table.insert(v2.RegisteredPriorites, k)
        end
    end

    table.sort(
        v2.RegisteredPriorites,
        function(a1, a2) -- Line: 37
            return a2 < a1
        end
    )
end

function u19.HasFunction(a1, a2) -- Line: 42
    if a1.RegisteredFunctions[a2] == nil then
        return false
    end

    return true
end

function u19.RemoveFunction(a1, a2) -- Line: 49
    local v1 = a1.RegisteredFunctions[a2]
    a1.RegisteredFunctions[a2] = nil
    local v2 = a1.FunctionMap[v1]
    v2[a2] = nil

    a1:RebuildProcessCommandsPriorities()
end

function u19.AddFunction(a1, a2, a3, a4) -- Line: 56; upvalues: StandardPriority (ref)
    if a4 == nil then
        a4 = StandardPriority
    end

    if a1.RegisteredFunctions[a2] then
        error(a2 .. " is already in use!")
    end

    a1.RegisteredFunctions[a2] = a4

    if a1.FunctionMap[a4] == nil then
        a1.FunctionMap[a4] = {}
    end

    a1.FunctionMap[a4][a2] = a3
    a1:RebuildProcessCommandsPriorities()
end

function u19.GetIterator(a1) -- Line: 75
    local u1 = 1
    local u2 = nil
    local u3 = nil

    return function() -- Line: 80; upvalues: u1 (ref), a1 (val), u2 (ref), u3 (ref)
        local v1, v2, v3

        while true do
            v1 = u1

            if #a1.RegisteredPriorites < v1 then
                break
            end

            v1 = a1.RegisteredPriorites[u1]
            v2, v3 = next(a1.FunctionMap[v1], u2)
            u2 = v2

            if u2 ~= nil then
                return u2, v3, v1
            else
                u1 = u1 + 1
            end
        end
    end
end

function u18.new() -- Line: 96; upvalues: u19 (val)
    local v1 = setmetatable(
        {},
        u19
    )
    v1.RegisteredFunctions = {}
    v1.RegisteredPriorites = {}
    v1.FunctionMap = {}

    return v1
end

function v1.NewSortedFunctionContainer(a1) -- Line: 107; upvalues: u18 (val)
    return u18.new()
end

return v1