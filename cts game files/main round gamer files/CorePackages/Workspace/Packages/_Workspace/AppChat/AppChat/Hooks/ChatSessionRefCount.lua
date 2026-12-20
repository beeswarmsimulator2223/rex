-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.ChatSessionRefCount
-- Decompile time: 10.59 ms

local SessionService = game:GetService("SessionService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local String = (require(Parent.LuauPolyfill)).String
local SessionType = (require(Parent.RobloxAppSessionization)).SessionType
local u24 = game:DefineFastString("AppChatSessionName", "ChatPage")
local u25 = 0
local u26 = 0
local v1 = {}

local function createL3Session(a1) -- Line: 23; upvalues: SessionType (val), u24 (val), String (val)
    local Level2a = SessionType.StructuralIdentifier.Level2a

    if a1:SessionExists(Level2a) then
        a1:SetSession(Level2a, u24, u24)

        local SessionTag = a1:GetSessionTag(Level2a)

        if game:GetEngineFeature("SessionGetSessionID") and String.startsWith(SessionTag, "ingame") then
            a1:SetMetadata(u24, "InGameSessionId", (a1:GetSessionID(Level2a)))
        end
    end
end

local function destroyL3Session(a1) -- Line: 39; upvalues: u24 (val)
    if a1:SessionExists(u24) then
        a1:RemoveSession(u24)
    end
end

function v1.acquire(a1)
    -- Line: 45
    -- upvalues: SessionService (val), u26 (ref), u25 (ref), createL3Session (val)
    -- types: a1: userdata?
    local v1 = a1 or SessionService

    if u26 > 0 then
        u26 = u26 - 1
        return
    end

    u25 = u25 + 1

    if u25 == 1 then
        createL3Session(v1)
    end
end

function v1.release(a1) -- Line: 57; upvalues: SessionService (val), u25 (ref), u24 (val); types: a1: userdata?
    local v1 = a1 or SessionService
    u25 = u25 - 1

    if u25 == 0 and v1:SessionExists(u24) then
        v1:RemoveSession(u24)
    end
end

function v1.reserve(a1)
    -- Line: 68
    -- upvalues: SessionService (val), u26 (ref), u25 (ref), createL3Session (val)
    -- types: a1: userdata?
    local v1 = a1 or SessionService
    u26 = u26 + 1
    u25 = u25 + 1

    if u25 == 1 then
        createL3Session(v1)
    end
end

function v1.getCount() -- Line: 77; upvalues: u25 (ref)
    return u25
end

function v1.getReservations() -- Line: 81; upvalues: u26 (ref)
    return u26
end

function v1._resetForTesting() -- Line: 85; upvalues: u25 (ref), u26 (ref)
    u25 = 0
    u26 = 0
end

return v1