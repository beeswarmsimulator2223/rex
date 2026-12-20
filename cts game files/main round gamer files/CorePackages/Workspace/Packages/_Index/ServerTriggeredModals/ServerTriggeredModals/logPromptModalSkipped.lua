-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.logPromptModalSkipped
-- Decompile time: 2.47 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local SharedFlags = require(Parent.SharedFlags)
local sendPromptModalSkippedEvent = require(ServerTriggeredModals.sendPromptModalSkippedEvent)

require(ServerTriggeredModals.SduiV2.Types.PromptEntry)

local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local u18 = {
    AlreadyShown = "alreadyShown",
    NotFocused = "notFocused",
    IncompleteEntry = "incompleteEntry",
    LegacyMetadata = "legacyMetadata",
}
local u19 = {}
local u20 = {}

local function getModalType(a1) -- Line: 26; upvalues: FFlagPromptsImpressionUsesTitle (val); types: a1: table
    local title = if not FFlagPromptsImpressionUsesTitle then a1.robloxComponentType else a1.title
    return title or ""
end

local function log(a1, a2, a3)
    -- Line: 37
    -- upvalues: FFlagPromptsImpressionUsesTitle (val), u19 (ref), u18 (val), u20 (ref)
    -- upvalues: sendPromptModalSkippedEvent (val)
    -- types: a1: string, a2: string, a3: table
    local v1
    local v2 = a3.identifier or ""
    local title = if not FFlagPromptsImpressionUsesTitle then a3.robloxComponentType else a3.title
    local v3 = title or ""
    local v4 = u19[a2]

    if a1 == u18.AlreadyShown
        and v4 ~= nil
        and a3.identifier ~= nil
        and v4.identifier == a3.identifier then
        return
    end

    local v5 = a2 .. "|" .. v2 .. "|" .. v3 .. "|" .. a1

    if u20[v5] then
        return
    end

    u20[v5] = true
    local v6 = {reason = a1, modalId = v2, modalType = v3, entryPoint = a2}
    v6.shownByModalId = v4 and v4.identifier or ""

    if not v4 then
        v1 = ""
    else
        local title_2 = if not FFlagPromptsImpressionUsesTitle then
            v4.robloxComponentType
        else
            v4.title
        v1 = title_2 or ""
    end

    v6.shownByModalType = v1
    sendPromptModalSkippedEvent(v6)
end

return {
    Reason = u18,
    log = log,
    logAll = function(a1, a2, a3) -- Line: 65; upvalues: log (val); types: a1: string, a2: string, a3: table
        for i, j in a3 do
            log(a1, a2, j)
        end
    end,
    markShown = function(a1, a2) -- Line: 31; upvalues: u19 (ref); types: a1: string, a2: table
        if u19[a1] == nil then
            u19[a1] = a2
        end
    end,
    resetForTests = function() -- Line: 71; upvalues: u19 (ref), u20 (ref)
        u19 = {}
        u20 = {}
    end,
}