-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppLayout.resolveChatWindowLayout
-- Decompile time: 6.55 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local ChatLayoutOffsetsReset = require(ExpChat.Actions.ChatLayoutOffsetsReset)
local ChatWindowLayoutCounters = require(script.Parent.ChatWindowLayoutCounters)

require(script.Parent.ChatWindowLayoutRules)

local u26 = {}

local function reportFailure(a1, a2)
    -- Line: 16
    -- upvalues: u26 (val), ChatWindowLayoutCounters (val)
    -- types: a1: string
    local v1 = ("%*:%*"):format(a1, a2)

    if not u26[v1] then
        u26[v1] = true
        ChatWindowLayoutCounters.reportFailed(a1, a2)
    end
end

local function resetToDefaults()
    -- Line: 24
    -- upvalues: Config (val), ExpChatShared (val), ChatLayoutOffsetsReset (val)
    Config.resetToDefaults()

    local store = ExpChatShared.context.store

    if store then
        store:dispatch((ChatLayoutOffsetsReset()))
    end
end

local function matches(a1, a2) -- Line: 32
    local v1, v2, v3, v4
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for i, j in a1.match, v5, v6 do
        if i ~= "developer" then
            v2 = v7[i]

            if not (if type(j) ~= "function" then v2 == j else j(v2)) then
                return false
            end
        else
            v3 = nil
            v4 = nil

            for k, n in j, v3, v4 do
                v1 = v7.developer[k]

                if not (if type(n) ~= "function" then v1 == n else n(v1)) then
                    return false
                end
            end
        end
    end

    return true
end

local function findActiveRule(a1, a2) -- Line: 55; upvalues: matches (val), u26 (val), ChatWindowLayoutCounters (val)
    local err, err_2, name, name_2, success, success_2, v1, v2

    for i, j in a2 do
        success, err = pcall(matches, j, a1)

        if not success then
            name = j.name
            v1 = ("%*:match"):format(name)

            if not u26[v1] then
                u26[v1] = true
                ChatWindowLayoutCounters.reportFailed(name, "match")
            end
        elseif err then
            success_2, err_2 = pcall(j.isActive, a1)

            if not success_2 then
                name_2 = j.name
                v2 = ("%*:isActive"):format(name_2)

                if not u26[v2] then
                    u26[v2] = true
                    ChatWindowLayoutCounters.reportFailed(name_2, "isActive")
                end
            elseif err_2 then
                return j
            end
        end
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 83
    -- upvalues: findActiveRule (val), Config (val), ExpChatShared (val), ChatLayoutOffsetsReset (val), u26 (val)
    -- upvalues: ChatWindowLayoutCounters (val)
    local v1 = findActiveRule(a1, a2)

    if v1 == a3 then
        return v1
    end

    Config.resetToDefaults()

    local store = ExpChatShared.context.store

    if store then
        store:dispatch((ChatLayoutOffsetsReset()))
    end

    if v1 == nil then
        return nil
    end

    if pcall(v1.applyLayout, a1) then
        return v1
    end

    Config.resetToDefaults()

    local store_2 = ExpChatShared.context.store

    if store_2 then
        store_2:dispatch((ChatLayoutOffsetsReset()))
    end

    local name = v1.name
    local v2 = ("%*:applyLayout"):format(name)

    if not u26[v2] then
        u26[v2] = true
        ChatWindowLayoutCounters.reportFailed(name, "applyLayout")
    end

    return nil
end