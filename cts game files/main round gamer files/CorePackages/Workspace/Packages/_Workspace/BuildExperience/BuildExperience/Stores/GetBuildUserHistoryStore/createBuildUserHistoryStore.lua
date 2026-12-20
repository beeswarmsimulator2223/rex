-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildUserHistoryStore.createBuildUserHistoryStore
-- Decompile time: 3.99 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local HttpClient = require(Parent.HttpClient)
local LocalUserIdStore_3 = (require(Parent.LocalUserIdStore)).LocalUserIdStore

require(Parent.Signals)

local createSessionScopedSignal = (require(Parent.SignalsUtils)).createSessionScopedSignal
local asPromise = HttpClient.asPromise
local getCurrentUserId = LocalUserIdStore_3.getCurrentUserId

local function isBuildSession(a1) -- Line: 31
    local _meta = a1._meta and a1._meta._roblox
    local v1 = false

    if _meta ~= nil then
        v1 = false

        if _meta.pinForBuild == true then
            v1 = _meta.universeId ~= nil
        end
    end

    return v1
end

return function(a1)
    -- Line: 36
    -- upvalues: CreatorAgentChat (val), createSessionScopedSignal (val), getCurrentUserId (val), asPromise (val)
    -- types: a1: table?
    local sessionList = if a1 == nil then
        function(a1) -- Line: 39; upvalues: CreatorAgentChat (upval)
            return CreatorAgentChat.getCreatorAgentChatStore().sessionList(a1)
        end
    else
        if a1.sessionList == nil then
            function(a1) -- Line: 39; upvalues: CreatorAgentChat (upval)
                return CreatorAgentChat.getCreatorAgentChatStore().sessionList(a1)
            end
        else
            a1.sessionList
    local u6, u7 = createSessionScopedSignal(nil)
    local u8 = nil

    return {
        getIsNewBuildUser = u6,
        refresh = function()
            -- Line: 48
            -- upvalues: getCurrentUserId (upval), u6 (val), u8 (ref), u7 (val), asPromise (upval), sessionList (val)
            local u2 = getCurrentUserId(false)

            if u6(false) ~= false and u8 ~= u2 then
                u8 = u2

                local function finish(a1)
                    -- Line: 56
                    -- upvalues: u8 (upval), u2 (val), getCurrentUserId (upval), u7 (upval)
                    -- types: a1: boolean?
                    if u8 == u2 then
                        u8 = nil
                    end

                    if (getCurrentUserId(false)) == u2 then
                        u7(a1)
                    end
                end

                ;((asPromise((sessionList()))):andThen(function(a1)
                    -- Line: 69
                    -- upvalues: u8 (upval), u2 (val), getCurrentUserId (upval), u7 (upval)
                    local _meta, v1
                    local v2 = a1.sessions or {}
                    local v3 = nil
                    local v4 = nil

                    for i, j in v2, v3, v4 do
                        _meta = j._meta and j._meta._roblox
                        v1 = false

                        if _meta ~= nil then
                            v1 = false

                            if _meta.pinForBuild == true then
                                v1 = _meta.universeId ~= nil
                            end
                        end

                        if v1 then
                            if u8 == u2 then
                                u8 = nil
                            end

                            if (getCurrentUserId(false)) == u2 then
                                u7(false)
                            end

                            return
                        end
                    end

                    if u8 == u2 then
                        u8 = nil
                    end

                    if (getCurrentUserId(false)) == u2 then
                        u7(true)
                    end
                end)):catch(function()
                    -- Line: 79
                    -- upvalues: u8 (upval), u2 (val), getCurrentUserId (upval), u7 (upval)
                    if u8 == u2 then
                        u8 = nil
                    end

                    if (getCurrentUserId(false)) == u2 then
                        u7(nil)
                    end
                end)
            end
        end,
    }
end