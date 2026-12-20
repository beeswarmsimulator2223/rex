-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.chatOpenTelemetry
-- Decompile time: 4.09 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local u11, u12 = require(Parent.Signals).createSignal(nil)

local function updateOpenChat(a1, a2, a3)
    -- Line: 21
    -- upvalues: u11 (val), u12 (val)
    -- types: a1: string, a2: number?, a3: string?
    local v1 = u11(false)

    if v1 ~= nil and v1.chatOpenId == a1 then
        if v1.universeId ~= a2 or v1.sessionId ~= a3 then
            u12(
                table.freeze({chatOpenId = a1, universeId = a2, sessionId = a3})
            )
        end
    end
end

return {
    open = function(a1, a2) -- Line: 32; upvalues: u11 (val), u12 (val); types: a1: string, a2: number?
        local v1 = u11(false)

        if v1 == nil or v1.chatOpenId ~= a1 then
            u12(
                table.freeze({chatOpenId = a1, universeId = a2})
            )
        end
    end,
    close = function(a1) -- Line: 40; upvalues: u11 (val), u12 (val); types: a1: string
        local v1 = u11(false)

        if v1 ~= nil and v1.chatOpenId == a1 then
            u12(nil)
        end
    end,
    setUniverseId = function(a1, a2) -- Line: 48; upvalues: u11 (val), updateOpenChat (val); types: a1: string, a2: number?
        local v1 = u11(false)
        updateOpenChat(a1, a2, if v1 == nil then nil else v1.sessionId)
    end,
    setSessionId = function(a1, a2) -- Line: 53; upvalues: u11 (val), updateOpenChat (val); types: a1: string, a2: string?
        local v1 = u11(false)
        updateOpenChat(a1, if v1 == nil then nil else v1.universeId, a2)
    end,
    getChatOpenId = function() -- Line: 58; upvalues: u11 (val)
        local v1 = u11(false)

        if v1 ~= nil then
            return v1.chatOpenId
        end

        return nil
    end,
    getSessionId = function() -- Line: 63; upvalues: u11 (val)
        local v1 = u11(false)

        if v1 ~= nil then
            return v1.sessionId
        end

        return nil
    end,
    getChatOpenIdForUniverse = function(a1) -- Line: 69; upvalues: u11 (val); types: a1: number?
        local v1 = u11(false)

        if v1 ~= nil and v1.universeId == a1 then
            return v1.chatOpenId
        end

        return nil
    end,
    resolveEventIds = function(a1, a2, a3) -- Line: 78; upvalues: u11 (val); types: a1: string?, a2: string?, a3: number?
        local v1 = u11(false)

        if v1 == nil
            or not (if a1 == nil then
                if a2 == nil then
                    if a3 == nil then v1.universeId == nil else a3 == v1.universeId
                else
                    a2 == v1.sessionId
            else
                a1 == v1.chatOpenId) then
            return a1, nil
        end

        return v1.chatOpenId, v1.sessionId
    end,
}