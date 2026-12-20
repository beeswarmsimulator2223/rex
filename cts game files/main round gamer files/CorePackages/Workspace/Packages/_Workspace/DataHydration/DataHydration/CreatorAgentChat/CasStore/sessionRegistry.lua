-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.CasStore.sessionRegistry
-- Decompile time: 6.99 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local SignalsUtils = require(Parent.SignalsUtils)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagBuildExperienceGameListLiveHeader = require(script.Parent.Parent.FFlagBuildExperienceGameListLiveHeader)
local createChatSession = require(script.Parent.Parent.createChatSession)
local u33 = FFlagDataHydrationAccountReset

if u33 then
    u33 = require(script.Parent.Parent.experimentOverride).isEnabled()
end

require(script.Parent.Parent.ChatSession.sessionDeps)
require(script.Parent.Parent.types)

local function createAccountRegistry(a1)
    -- Line: 31
    -- upvalues: FFlagBuildExperienceGameListLiveHeader (val), u33 (val), createChatSession (val)
    local u1 = {}
    local u2 = {}
    local u3 = {}

    local function registerCasSession(a1_2, a2)
        -- Line: 36
        -- upvalues: u3 (val), u2 (val), FFlagBuildExperienceGameListLiveHeader (upval), a1 (val)
        -- types: a2: string?
        if typeof(a2) == "string" and a2 ~= "" then
            local v1 = u3[a1_2]

            if v1 ~= nil and v1 ~= a2 and u2[v1] == a1_2 then
                u2[v1] = nil
            end

            local v2 = u2[a2]

            if v2 ~= nil and v2 ~= a1_2 then
                u3[v2] = nil
            end

            u2[a2] = a1_2
            u3[a1_2] = a2

            if FFlagBuildExperienceGameListLiveHeader and a1.onCasSessionRegistered ~= nil then
                a1.onCasSessionRegistered()
            end
        end
    end

    local function projectKey(a1, a2, a3)
        -- Line: 59
        -- upvalues: u33 (upval)
        -- types: a1: number?, a2: number?, a3: string?
        if typeof(a3) == "string" and a3 ~= "" then
            if not u33 and a1 ~= nil and a2 ~= nil then
                if a1 ~= nil and a2 ~= nil then
                    return (("%*:%*"):format(a1, a2))
                end

                return "anonymous"
            end

            return (("session:%*"):format(a3))
        end

        if a1 ~= nil and a2 ~= nil then
            return (("%*:%*"):format(a1, a2))
        end

        return "anonymous"
    end

    return {
        getSessionForProject = function(a1_2, a2, a3)
            -- Line: 73
            -- upvalues: u33 (upval), u2 (val), u1 (val), registerCasSession (val), createChatSession (upval), a1 (val)
            -- types: a1_2: number?, a2: number?, a3: string?
            local v1
            local v2 = if typeof(a3) ~= "string" then
                if a1_2 == nil then
                    "anonymous"
                else
                    if a2 ~= nil then ("%*:%*"):format(a1_2, a2) else "anonymous"
            else
                if a3 == "" then
                    if a1_2 == nil then
                        "anonymous"
                    else
                        if a2 ~= nil then ("%*:%*"):format(a1_2, a2) else "anonymous"
                else
                    if u33 then
                        ("session:%*"):format(a3)
                    else
                        if a1_2 == nil then
                            ("session:%*"):format(a3)
                        else
                            if a2 ~= nil then
                                if a1_2 == nil then
                                    "anonymous"
                                else
                                    if a2 ~= nil then ("%*:%*"):format(a1_2, a2) else "anonymous"
                            else
                                ("session:%*"):format(a3)

            if typeof(a3) == "string" and a3 ~= "" then
                v1 = u2[a3]

                if v1 ~= nil and v1.getCasSessionId() == a3 then
                    v1.universeId = a1_2 or v1.universeId
                    v1.placeId = a2 or v1.placeId
                    u1[v2] = v1

                    if u33 and a1_2 ~= nil and a2 ~= nil then
                        u1[if a1_2 == nil then "anonymous" else if a2 ~= nil then ("%*:%*"):format(a1_2, a2) else "anonymous"] = v1
                    end

                    return v1
                end
            end

            v1 = u1[v2]

            if v1 ~= nil then
                if typeof(a3) == "string" and a3 ~= "" then
                    v1.setCasSessionId(a3)
                    registerCasSession(v1, a3)

                    return v1
                end

                return v1
            end

            local u84 = nil
            local v3 = createChatSession(
                {
                    initialize = a1.initialize,
                    sessionNew = a1.sessionNew,
                    sessionLoad = a1.sessionLoad,
                    sessionPrompt = a1.sessionPrompt,
                    ingestSessionHistory = a1.ingestSessionHistory,
                    submitToolResult = a1.submitToolResult,
                    getActiveTurnHandle = a1.getActiveTurnHandle,
                    onCasSessionIdChanged = function(a1) -- Line: 106; upvalues: u84 (ref), registerCasSession (upval)
                        if u84 ~= nil then
                            registerCasSession(u84, a1)
                        end
                    end,
                },
                a1_2,
                a2,
                a3
            )
            u84 = v3
            u1[v2] = v3

            if u33 and a1_2 ~= nil and a2 ~= nil then
                u1[if a1_2 == nil then "anonymous" else if a2 ~= nil then ("%*:%*"):format(a1_2, a2) else "anonymous"] = v3
            end

            registerCasSession(v3, a3)

            return v3
        end,
        registerCasSession = registerCasSession,
        getSessionByCasSessionId = function(a1) -- Line: 124; upvalues: u2 (val); types: a1: string
            local v1 = u2[a1]

            if v1 ~= nil and v1.getCasSessionId() ~= a1 then
                u2[a1] = nil
                return nil
            end

            return v1
        end,
    }
end

return {
    createSessionRegistry = function(a1)
        -- Line: 135
        -- upvalues: FFlagDataHydrationAccountReset (val), createAccountRegistry (val), SignalsUtils (val)
        if not FFlagDataHydrationAccountReset then
            return (createAccountRegistry(a1))
        end

        local u8 = SignalsUtils.createSessionScopedSignal(function()
            -- Line: 139
            -- upvalues: createAccountRegistry (upval), a1 (val)
            return (createAccountRegistry(a1))
        end)

        return {
            getSessionForProject = function(a1, a2, a3) -- Line: 143; upvalues: u8 (val)
                return u8(false).getSessionForProject(a1, a2, a3)
            end,
            registerCasSession = function(a1, a2) -- Line: 146; upvalues: u8 (val)
                u8(false).registerCasSession(a1, a2)
            end,
            getSessionByCasSessionId = function(a1) -- Line: 149; upvalues: u8 (val)
                return u8(false).getSessionByCasSessionId(a1)
            end,
        }
    end,
}