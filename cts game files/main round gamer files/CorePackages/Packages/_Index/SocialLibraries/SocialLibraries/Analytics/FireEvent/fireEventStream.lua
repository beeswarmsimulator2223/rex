-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.FireEvent.fireEventStream
-- Decompile time: 3.19 ms

local Parent_3 = script.Parent.Parent.Parent
local llama = require(Parent_3.dependencies).llama

require(script.Parent.Types)

local toStringAdditionalArgs = require(script.Parent.toStringAdditionalArgs)
local getEventInfo = require(script.Parent.getEventInfo)
local optionallyLog = require(script.Parent.optionallyLog)
local compose = require(script.Parent.Parent.Parent.RoduxTools.compose)
local isEnum = require(script.Parent.Parent.Parent.Utils.isEnum)

local function v1(a1) -- Line: 12; upvalues: llama (val), isEnum (val); types: a1: table?
    return llama.Dictionary.map(
        a1 or {},
        function(a1) -- Line: 13; upvalues: isEnum (upval)
            if isEnum(a1) then
                return a1.rawValue()
            end

            return a1
        end
    )
end

local function u45(a1, a2) -- Line: 22; upvalues: llama (val)
    if a1 and a2 then
        return llama.Dictionary.map(
            a1,
            function(a1, a2_2) -- Line: 27; upvalues: a2 (val), llama (upval)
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

local function u46(a1) -- Line: 37; upvalues: toStringAdditionalArgs (val); types: a1: table
    return string.format("context: (%s), eventName: (%s), additionalInfo: (%s)", a1.context, a1.eventType, toStringAdditionalArgs(a1.additionalInfo))
end

local function v2(a1) -- Line: 46
    return function(a1_2) -- Line: 47; upvalues: a1 (val); types: a1_2: table
        a1:setRBXEventStream(a1_2.context, a1_2.eventType, a1_2.additionalInfo)
        return a1_2
    end
end

return function(a1)
    -- Line: 54
    -- upvalues: getEventInfo (val), compose (val), optionallyLog (val), u46 (val), llama (val), isEnum (val), u45 (val)
    -- types: a1: table
    local u3 = getEventInfo(a1.eventList)
    return function(a1_2, a2)
        -- Line: 64
        -- upvalues: u3 (val), compose (upval), optionallyLog (upval), a1 (val), u46 (upval), llama (upval)
        -- upvalues: isEnum (upval), u45 (upval)
        local v1 = u3(a1_2)
        local v2 = compose
        local v3 = optionallyLog(a1.loggerImpl, u46)
        local eventStreamImpl = a1.eventStreamImpl
        v2 = v2(
            v3,
            function(a1) -- Line: 47; upvalues: eventStreamImpl (val); types: a1: table
                eventStreamImpl:setRBXEventStream(a1.context, a1.eventType, a1.additionalInfo)
                return a1
            end
        )

        v2({
            context = v1.context.rawValue(),
            eventType = v1.eventType.rawValue(),
            additionalInfo = llama.Dictionary.join(
                a1.infoForAllEvents or {},
                llama.Dictionary.map(
                    v1.additionalInfo or {},
                    function(a1) -- Line: 13; upvalues: isEnum (upval)
                        if isEnum(a1) then
                            return a1.rawValue()
                        end

                        return a1
                    end
                ),
                u45(a2, v1.formatRulesForAdditionalInfo)
            ),
        })

        return a1_2, a2
    end
end