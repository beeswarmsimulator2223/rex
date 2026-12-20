-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
-- Decompile time: 7.28 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local llama = require(Parent_2.dependencies).llama

require(script.Parent.Parent.Types)

local toStringAdditionalArgs = require(script.Parent.toStringAdditionalArgs)
local getEventInfo = require(script.Parent.getEventInfo)
local optionallyLog = require(script.Parent.optionallyLog)
local isEnum = require(script.Parent.Parent.Parent.Utils.isEnum)
local Dash = require(Parent.Dash)
local FFlagPymkCarouselExtendProps = (require(Parent.SharedFlags)).FFlagPymkCarouselExtendProps

local function v1(a1) -- Line: 16; upvalues: llama (val), isEnum (val); types: a1: table?
    return llama.Dictionary.map(
        a1 or {},
        function(a1) -- Line: 17; upvalues: isEnum (upval)
            if isEnum(a1) then
                return a1.rawValue()
            end

            return a1
        end
    )
end

local function u46(a1, a2) -- Line: 28; upvalues: llama (val)
    if a1 and a2 then
        return llama.Dictionary.map(
            a1,
            function(a1, a2_2) -- Line: 33; upvalues: a2 (val), llama (upval)
                local v1 = a2[a2_2]

                if not v1 then
                    return llama.None
                end

                if type(v1) == "function" then
                    return (v1(a1))
                end

                return a1
            end
        )
    end

    return {}
end

local function u47(a1) -- Line: 43; upvalues: toStringAdditionalArgs (val); types: a1: table
    return string.format("context: (%s), eventName: (%s), additionalInfo: (%s)", a1.context, a1.eventType, toStringAdditionalArgs(a1.additionalInfo))
end

local function u48(a1, a2) -- Line: 52; types: a2: boolean?
    return function(a1_2) -- Line: 53; upvalues: a2 (val), a1 (val); types: a1_2: table
        if a2 then
            a1:sendEventDeferred(a1_2.context, a1_2.eventType, a1_2.additionalInfo)
            return a1_2
        end

        a1:setRBXEventStream(a1_2.context, a1_2.eventType, a1_2.additionalInfo)

        return a1_2
    end
end

return function(a1)
    -- Line: 64
    -- upvalues: getEventInfo (val), u48 (val), Dash (val), optionallyLog (val), u47 (val)
    -- upvalues: FFlagPymkCarouselExtendProps (val), llama (val), isEnum (val), u46 (val)
    -- types: a1: table
    local u3 = getEventInfo(a1.eventList)
    return function(a1_2, a2)
        -- Line: 75
        -- upvalues: u3 (val), u48 (upval), a1 (val), Dash (upval), optionallyLog (upval), u47 (upval)
        -- upvalues: FFlagPymkCarouselExtendProps (upval), llama (upval), isEnum (upval), u46 (upval)
        local v1 = u3(a1_2)
        local infoForAllEvents = if not a1.getInfoForAllEvents then
            a1.infoForAllEvents
        else
            a1.getInfoForAllEvents()
        local pipe = Dash.pipe
        local eventStreamImpl = a1.eventStreamImpl
        local shouldUseSendEventDeferred = a1.shouldUseSendEventDeferred
        local v2 = pipe(
            function(a1)
                -- Line: 53
                -- upvalues: shouldUseSendEventDeferred (val), eventStreamImpl (val)
                -- types: a1: table
                if shouldUseSendEventDeferred then
                    eventStreamImpl:sendEventDeferred(a1.context, a1.eventType, a1.additionalInfo)
                    return a1
                end

                eventStreamImpl:setRBXEventStream(a1.context, a1.eventType, a1.additionalInfo)

                return a1
            end,
            optionallyLog(a1.loggerImpl, u47)
        )
        local v3 = {}
        local context = if not FFlagPymkCarouselExtendProps then
            v1.context
        else
            if not a1.context then v1.context else a1.context
        v3.context = context
        v3.eventType = v1.eventType
        v3.additionalInfo = llama.Dictionary.join(
            infoForAllEvents or {},
            llama.Dictionary.map(
                v1.additionalInfo or {},
                function(a1) -- Line: 17; upvalues: isEnum (upval)
                    if isEnum(a1) then
                        return a1.rawValue()
                    end

                    return a1
                end
            ),
            u46(a2, v1.formatRulesForAdditionalInfo)
        )

        v2(v3)

        return a1_2, a2
    end
end