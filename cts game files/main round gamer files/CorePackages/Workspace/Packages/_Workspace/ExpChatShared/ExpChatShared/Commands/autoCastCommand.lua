-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.autoCastCommand
-- Decompile time: 2.54 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Promise = require(Parent.Promise)
local context = require(ExpChatShared.context)
local Commands = script:FindFirstAncestor("Commands")

require(Commands.types)

local function matchesAlias(a1, a2) -- Line: 10; types: a1: table, a2: string
    for k, v in pairs(a1) do
        if string.find(a2, "^" .. v .. " ") then
            return true
        end
    end

    return false
end

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: Promise (val), context (val), matchesAlias (val)
    -- types: a2: number, a3: string
    return Promise.try(function()
        -- Line: 21
        -- upvalues: context (upval), a1 (val), matchesAlias (upval), a3 (val), a2 (val), Promise (upval)
        assert(context.store, "Store should exist")

        local v1 = context.store:getState().AutoCastCommands[a1.name]

        if matchesAlias(v1, a3) then
            local v2 = a1.clientRun(context.store, a2, a3)

            if v2 and string.find(v2.metadata, "Success") then
                return Promise.resolve(v2)
            end
        end

        return Promise.reject()
    end)
end