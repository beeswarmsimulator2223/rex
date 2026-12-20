-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceService.ExperienceService.GameParams
-- Decompile time: 1.96 ms

require(script.Parent.GameProtocolTypes)

local u5 = {}

function u5.new() -- Line: 9
    return {referralPage = "LuaChat"}
end

function u5.fromPlaceId(a1, a2) -- Line: 17; upvalues: u5 (val); types: a2: boolean?
    local v1 = u5.new()
    v1.placeId = a1
    v1.isTeamTest = a2

    return v1
end

function u5.fromUserId(a1, a2) -- Line: 26; upvalues: u5 (val)
    local v1 = u5.new()
    v1.userId = a1
    v1.placeId = a2

    return v1
end

function u5.fromPlaceInstance(a1, a2) -- Line: 33; upvalues: u5 (val); types: a2: string
    local v1 = u5.new()
    v1.placeId = a1
    v1.gameInstanceId = a2

    return v1
end

function u5.fromConversationId(a1, a2) -- Line: 42; upvalues: u5 (val); types: a2: string
    local v1 = u5.new()
    v1.placeId = a1
    v1.conversationId = a2

    return v1
end

function u5.fromParams(a1) -- Line: 51; upvalues: u5 (val)
    local v1 = u5.new()

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

return u5