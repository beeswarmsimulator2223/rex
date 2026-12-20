-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SessionizationUtil.SessionizationUtil.SessionInfo
-- Decompile time: 1.67 ms

local Parent = (script:FindFirstAncestor("SessionizationUtil")).Parent
local SessionService = game:GetService("SessionService")
local SessionType = (require(Parent.RobloxAppSessionization)).SessionType
local u15 = {}
u15.__index = u15

function u15.new(a1, a2, a3, a4, a5)
    -- Line: 40
    -- upvalues: u15 (val)
    -- types: a2: string?, a3: string?, a4: number?, a5: table
    local v1 = setmetatable(
        {},
        u15
    )
    v1.level = a1
    v1.sessionId = a2
    v1.tagName = a3
    v1.creationTimestamp = a4
    v1.metadata = a5 or {}

    return v1
end

function u15.__tostring(a1) -- Line: 63
    local v1 = 0

    for k in pairs(a1.metadata) do
        v1 = v1 + 1
    end

    return string.format("SessionInfo{level=%s, sessionId=%s, tagName=%s, creationTimestamp=%s, metadata_count=%d}", tostring(a1.level), tostring(a1.sessionId), tostring(a1.tagName), tostring(a1.creationTimestamp), v1)
end

function u15.getSessionByLevel(a1) -- Line: 97; upvalues: SessionType (val), SessionService (val), u15 (val)
    local v1, v2
    local v3 = SessionType.StructuralIdentifier[a1]

    if a1 == SessionType.StructuralIdentifier.Level0 then
        v1 = SessionService:GetRootSID()
        v2 = nil
    elseif not v3 or not SessionService:SessionExists(v3) then
        v1 = nil
        v2 = nil
    else
        v1 = SessionService:GetSessionID(v3)
        v2 = SessionService:GetSessionTag(v3)
    end

    return u15.new(
        a1,
        v1,
        v2,
        nil,
        {}
    )
end

return u15