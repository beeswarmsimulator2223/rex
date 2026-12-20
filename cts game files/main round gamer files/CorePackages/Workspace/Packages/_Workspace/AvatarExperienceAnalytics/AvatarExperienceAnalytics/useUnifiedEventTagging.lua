-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.useUnifiedEventTagging
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local addUnifiedEventLogging = require(script.Parent.addUnifiedEventLogging)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)

require(script.Parent.Generated.UnifiedEventTypes)

local FFlagAXUnifiedEventStrictPayloads = (require(Parent.AvatarExperienceFlags)).FFlagAXUnifiedEventStrictPayloads
local u32 = {hasDeferredActions = true, sessionTagName = UnifiedEventLogConstants.L2_SESSION_TAG_NAME}

return function(a1)
    -- Line: 37
    -- upvalues: React (val), FFlagAXUnifiedEventStrictPayloads (val), u32 (val), Cryo (val)
    -- upvalues: UnifiedEventLogConstants (val), addUnifiedEventLogging (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.options}
    local u6 = useMemo(
        function()
            -- Line: 38
            -- upvalues: FFlagAXUnifiedEventStrictPayloads (upval), a1 (val), u32 (upval), Cryo (upval)
            -- upvalues: UnifiedEventLogConstants (upval)
            if not FFlagAXUnifiedEventStrictPayloads then
                return Cryo.Dictionary.join(
                    {
                        hasDeferredActions = true,
                        sessionTagName = UnifiedEventLogConstants.L2_SESSION_TAG_NAME,
                    },
                    a1.options or {}
                )
            end

            local options = a1.options

            if options == nil then
                return u32
            end

            local v1 = {}
            local hasDeferredActions = if options.hasDeferredActions ~= nil then
                options.hasDeferredActions
            else
                u32.hasDeferredActions
            v1.hasDeferredActions = hasDeferredActions
            local sessionTagName = if options.sessionTagName ~= nil then
                options.sessionTagName
            else
                u32.sessionTagName
            v1.sessionTagName = sessionTagName
            v1.isSelected = options.isSelected
            v1.skipImpressionDetection = options.skipImpressionDetection
            v1.skipTapDetection = options.skipTapDetection

            return v1
        end,
        v1
    )
    local useEffect = React.useEffect
    local v2 = {a1.ref, a1.payload, a1.isReady, u6}

    useEffect(
        function() -- Line: 62; upvalues: a1 (val), addUnifiedEventLogging (upval), u6 (val)
            if a1.isReady == false then
                return
            end

            addUnifiedEventLogging(a1.ref, a1.payload, u6)
        end,
        v2
    )
end