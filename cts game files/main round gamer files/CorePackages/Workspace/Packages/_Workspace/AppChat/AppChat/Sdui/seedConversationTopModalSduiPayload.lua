-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Sdui.seedConversationTopModalSduiPayload
-- Decompile time: 2.24 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiConstants = require(script.Parent.SduiConstants)

local function isBlankPayload(a1) -- Line: 12
    if a1 == nil then
        return true
    end

    if typeof(a1) == "string" then
        return string.match(a1, "^%s*$") ~= nil
    end

    if typeof(a1) == "table" then
        return next(a1) == nil
    end

    return false
end

return function(a1, a2)
    -- Line: 23
    -- upvalues: SduiConstants (val), getSduiApiStore (val), Parent (val), SduiLoadTimer (val)
    -- types: a1: table?, a2: string
    local v1 = SduiConstants.getConversationTopModalConfigKey(a2)
    local v2 = getSduiApiStore()

    if if a1 ~= nil then
        if typeof(a1) ~= "string" then
            if typeof(a1) ~= "table" then false else next(a1) == nil
        else
            string.match(a1, "^%s*$") ~= nil
    else
        true then
        v2.clearConfigEntries(v1)
        return
    end

    local PartyChatResponse = require(Parent.ServiceContractsProto).apppageplatform.partychat.party_chat.PartyChatResponse
    v2.seedFromDecodedResponse({
        replace = true,
        surfaceKey = SduiConstants.SurfaceKey,
        configKey = v1,
        decodedResponse = PartyChatResponse.jsonDecode(a1),
        loadTimer = SduiLoadTimer.createLoadTimer(SduiConstants.SurfaceKey),
        apiProto = PartyChatResponse,
    })
end