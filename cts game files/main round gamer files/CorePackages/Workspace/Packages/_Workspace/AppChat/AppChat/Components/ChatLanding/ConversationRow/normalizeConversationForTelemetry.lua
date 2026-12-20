-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.normalizeConversationForTelemetry
-- Decompile time: 2.06 ms

local function normalizeParticipants(a1) -- Line: 1
    local v1

    if type(a1) ~= "table" then
        return a1
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if type(j) ~= "table" then {id = tostring(j)} else j
        v2[i] = v1
    end

    return v2
end

return function(a1) -- Line: 18; upvalues: normalizeParticipants (val)
    local v1 = table.clone(a1)
    v1.participants = normalizeParticipants(a1.participants)

    return v1
end