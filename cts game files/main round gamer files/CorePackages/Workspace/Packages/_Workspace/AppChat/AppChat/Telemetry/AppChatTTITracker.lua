-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.AppChatTTITracker
-- Decompile time: 19.14 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local u12 = require(AppChat.Logger):new("AppChatPerf")
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local PageGate = require(Parent.PageGate)
local FFlagEnablePLTPrefetchCallbacks = PageGate.FFlagEnablePLTPrefetchCallbacks
local Cryo = require(Parent.Cryo)

require(Parent.SocialCommon)

local AppChatPerfEventInfo = require(AppChat.Telemetry.AppChatPerfEventInfo)
require(AppChat.Contexts.ChatPlacementContext)

local u36 = {started = false, interactive = false}
local u37 = {}

local function getTTIState(a1) -- Line: 62; upvalues: u37 (val), u36 (val)
    if not u37[a1] then
        u37[a1] = (table.clone(u36))
    end

    return u37[a1]
end

local u39 = nil
local u40 = {}
local u41 = {category = AppChatPerfEventInfo.TTI_CATEGORY}
local u43 = nil

local function matchConversation(a1) -- Line: 107; upvalues: u39 (ref); types: a1: table
    if a1.conversationId and u39 and a1.conversationId ~= u39 then
        return false, "conversation_id_mismatch"
    end

    return true, nil
end

local v1 = {
    useBaseName = true,
    noInteractiveState = true,
    getColdStart = function(a1) -- Line: 125; types: a1: table
        return false
    end,
    isContextMatching = matchConversation,
}
local u49 = {}
u49.ChatLandingTTI = {
    getColdStart = function(a1) -- Line: 138; types: a1: table
        return a1.coldStart == true
    end,
    isContextMatching = function(a1) -- Line: 103; types: a1: table
        return true, nil
    end,
}
u49.ChatConversationTTI = {
    getColdStart = function(a1) -- Line: 144; upvalues: u40 (val); types: a1: table
        local conversationId = a1.conversationId
        local v1 = false

        if conversationId ~= nil then
            v1 = not u40[conversationId]
        end

        if conversationId then
            u40[conversationId] = true
        end

        return v1
    end,
    isContextMatching = matchConversation,
    onStart = function(a1) -- Line: 114; upvalues: u39 (ref), u43 (ref); types: a1: table
        local conversationId = a1.conversationId

        if conversationId ~= nil and conversationId ~= u39 then
            u39 = conversationId

            if u43 then
                u43("ChatConversationTTI")
            end
        end
    end,
}
u49.MessageSendTTI = v1
u49.MessageReceiveTTI = v1

local function buildTTIMetadata(a1, a2)
    -- Line: 164
    -- upvalues: AppChatPerfEventInfo (val), Cryo (val), u41 (ref)
    -- types: a2: table?
    local v1 = AppChatPerfEventInfo.getTTIPage(a1)
    return Cryo.Dictionary.join(
        u41,
        {subcategory = v1, page = v1},
        a2 or {}
    )
end

return {
    setSharedContext = function(a1) -- Line: 178; upvalues: u41 (ref), Cryo (val), u12 (val); types: a1: table
        u41 = Cryo.Dictionary.join(u41, a1)
        u12:debug("Shared context updated: placement={}, entryPoint={}, hasActiveParty={}", a1.placement or "nil", a1.entryPoint or "nil", a1.hasActiveParty or false)
    end,
    getSharedContext = function() -- Line: 188; upvalues: u41 (ref)
        return u41
    end,
    setOnConversationSwitch = function(a1) -- Line: 194; upvalues: u43 (ref); types: a1: function
        u43 = a1
    end,
    start = function(a1, a2)
        -- Line: 198
        -- upvalues: u37 (val), u12 (val), u49 (val), AppChatPerfEventInfo (val), u41 (ref)
        -- upvalues: TimeToInteractiveTracker (val), buildTTIMetadata (val), Cryo (val)
        -- types: a2: table
        local v1
        local v2 = u37[a1]

        if v2 and v2.started then
            u12:debug("TTI Start ignored: {} (reason=already_started, eventName={})", a1, v2.eventName)
            return false
        end

        local v3 = u49[a1]

        if v3.onStart then
            v3.onStart(a2)
        end

        local v4 = v3.getColdStart(a2)
        u37[a1] = {
            started = true,
            interactive = false,
            eventName = if not v3.useBaseName then
                AppChatPerfEventInfo.buildTTIEventName(a1, u41.placement, v4)
            else
                AppChatPerfEventInfo.getTTIBaseName(a1),
        }

        u12:debug("TTI Start: {} (coldStart={}, conversationId={}, entryPoint={})", v1, v4, a2.conversationId, a2.entryPoint)
        TimeToInteractiveTracker.trackStart(v1)

        TimeToInteractiveTracker.updateMetadata(
            v1,
            buildTTIMetadata(
                a1,
                Cryo.Dictionary.join(
                    a2,
                    {coldStart = v4}
                )
            )
        )

        return true
    end,
    finish = function(a1, a2)
        -- Line: 245
        -- upvalues: u49 (val), u37 (val), u36 (val), u12 (val), TimeToInteractiveTracker (val), buildTTIMetadata (val)
        -- upvalues: Milestone (val), FFlagEnablePLTPrefetchCallbacks (val), PageGate (val)
        -- types: a2: table
        local v1 = u49[a1]

        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        local v2 = u37[a1]

        if not v2.started then
            u12:debug("TTI End ignored: {} (reason=not_started)", a1)
            return false
        end

        local v3, v4 = v1.isContextMatching(a2)

        if not v3 then
            u12:debug("TTI End ignored: {} (reason={})", a1, v4 or "unknown")
            return false
        end

        local eventName = v2.eventName

        if eventName == nil then
            u12:debug("TTI End ignored: {} (reason=missing_event_name)", a1)
            return false
        end

        u12:debug("TTI End: {} (numElementsRendered={})", eventName, a2.numElementsRendered)
        TimeToInteractiveTracker.updateMetadata(eventName, buildTTIMetadata(a1, a2))

        if TimeToInteractiveTracker.trackMilestone then
            TimeToInteractiveTracker.trackMilestone(eventName, Milestone.SurfaceReady)
        end

        if FFlagEnablePLTPrefetchCallbacks and a1 == "ChatLandingTTI" then
            PageGate.signal(PageGate.Page.Party, PageGate.Milestone.SurfaceReady)
        end

        TimeToInteractiveTracker.trackEnd(eventName)

        v2.started = false

        if not v1.noInteractiveState then
            v2.interactive = true
            v2.interactiveTimestamp = os.clock()
        end

        v2.eventName = nil

        return true
    end,
    cancel = function(a1, a2)
        -- Line: 291
        -- upvalues: u37 (val), u36 (val), u12 (val), TimeToInteractiveTracker (val)
        -- types: a2: table
        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        local v1 = u37[a1]

        if not v1.started then
            u12:debug("TTI Cancel ignored: {} (reason=not_started)", a1)
            return false
        end

        local eventName = v1.eventName

        if eventName == nil then
            u12:debug("TTI Cancel ignored: {} (reason=missing_event_name)", a1)
            return false
        end

        u12:debug("TTI Cancel: {}", eventName)
        TimeToInteractiveTracker.resetEvent(eventName)

        v1.started = false
        v1.interactive = false
        v1.interactiveTimestamp = nil
        v1.eventName = nil

        return true
    end,
    isActive = function(a1, a2) -- Line: 315; upvalues: u49 (val), u37 (val), u36 (val); types: a2: table
        local v1 = u49[a1]

        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        if not u37[a1].started then
            return false
        end

        return (v1.isContextMatching(a2))
    end,
    trackMilestone = function(a1, a2, a3)
        -- Line: 329
        -- upvalues: TimeToInteractiveTracker (val), u49 (val), u37 (val), u36 (val), u12 (val)
        -- types: a3: table
        if not TimeToInteractiveTracker.trackMilestone then
            return false
        end

        local v1 = u49[a1]

        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        local v2 = u37[a1]

        if v2.started and v2.eventName then
            if not v1.isContextMatching(a3) then
                return false
            end

            u12:debug("TTI Milestone: {} -> {}", v2.eventName, a2)
            TimeToInteractiveTracker.trackMilestone(v2.eventName, a2)

            return true
        end

        return false
    end,
    trackSubphase = function(a1, a2, a3, a4)
        -- Line: 347
        -- upvalues: TimeToInteractiveTracker (val), u49 (val), u37 (val), u36 (val), u12 (val)
        -- types: a4: table
        if not TimeToInteractiveTracker.trackSubphase then
            return false
        end

        local v1 = u49[a1]

        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        local v2 = u37[a1]

        if v2.started and v2.eventName then
            if not v1.isContextMatching(a4) then
                return false
            end

            u12:debug("TTI Subphase: {} -> {}.{}", v2.eventName, a2, a3)
            TimeToInteractiveTracker.trackSubphase(v2.eventName, a2, a3)

            return true
        end

        return false
    end,
    trackRequest = function(a1, a2, a3, a4)
        -- Line: 370
        -- upvalues: TimeToInteractiveTracker (val), u49 (val), u37 (val), u36 (val), u12 (val)
        -- types: a3: string, a4: table
        if not TimeToInteractiveTracker.trackRequest then
            return false
        end

        local v1 = u49[a1]

        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        local v2 = u37[a1]

        if v2.started and v2.eventName then
            if not v1.isContextMatching(a4) then
                return false
            end

            u12:debug("TTI Request: {} -> {}.{}", v2.eventName, a2, a3)
            TimeToInteractiveTracker.trackRequest(v2.eventName, a2, a3)

            return true
        end

        return false
    end,
    getEventName = function(a1) -- Line: 395; upvalues: u37 (val), u36 (val)
        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        local v1 = u37[a1]

        if v1.started then
            return v1.eventName
        end

        return nil
    end,
    Milestone = Milestone,
    Hooks = TimeToInteractiveTracker.Hooks,
    isInteractive = function(a1) -- Line: 407; upvalues: u37 (val), u36 (val)
        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        return u37[a1].interactive
    end,
    getInteractiveTimestamp = function(a1) -- Line: 411; upvalues: u37 (val), u36 (val)
        if not u37[a1] then
            u37[a1] = (table.clone(u36))
        end

        return u37[a1].interactiveTimestamp
    end,
}