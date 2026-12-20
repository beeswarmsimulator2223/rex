-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendUnifiedEventLogForInstance
-- Decompile time: 6.14 ms

local SessionService = game:GetService("SessionService")
local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local Cryo = require(Parent.Cryo)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local sendUnifiedEventLog = require(script.Parent.sendUnifiedEventLog)
local UnifiedEventPageStore = require(script.Parent.Store.UnifiedEventPageStore)

require(script.Parent.Generated.UnifiedEventTypes)

local isRunningInStudio = require(Parent.AppCommonLib).isRunningInStudio
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXSendUnifiedEventLogWithInstance = AvatarExperienceFlags.FFlagAXSendUnifiedEventLogWithInstance
local FFlagAXUnifiedEventPageContext = AvatarExperienceFlags.FFlagAXUnifiedEventPageContext
local FFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local FFlagAllowCustomUnifiedEventFilter = require(script.Parent.FFlagAllowCustomUnifiedEventFilter)
local AXUnifiedEventFilter = require(script.Parent.AXUnifiedEventFilter)

return function(a1, a2, a3)
    -- Line: 35
    -- upvalues: SessionService (val), UnifiedEventLogConstants (val), FFlagAXUnifiedEventPageContext (val)
    -- upvalues: isRunningInStudio (val), FFlagAXMISEnableMultiShoppingUnifiedEvents (val)
    -- upvalues: UnifiedEventLoggingUtils (val), Cryo (val), UnifiedEventPageStore (val)
    -- upvalues: FFlagAllowCustomUnifiedEventFilter (val), AXUnifiedEventFilter (val), sendUnifiedEventLog (val)
    -- upvalues: FFlagAXSendUnifiedEventLogWithInstance (val), FFlagAXUnifiedEventCounters (val)
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val)
    -- types: a1: userdata, a3: table?
    local v1
    local SessionTag = SessionService:GetSessionTag("level2a")
    local Attribute = a1:GetAttribute(UnifiedEventLogConstants.SESSION_TAG_NAME)

    if not FFlagAXUnifiedEventPageContext and SessionTag ~= Attribute and not isRunningInStudio() then
        return
    end

    local v2 = a3 or {}
    local v3 = {}
    local Attributes = a1:GetAttributes()

    if not FFlagAXMISEnableMultiShoppingUnifiedEvents then
        for i, j in Attributes do
            if UnifiedEventLoggingUtils.isUnifiedLoggingAttribute(i) then
                v3[UnifiedEventLoggingUtils.getUnifiedLoggingFieldName(i)] = j
            end
        end
    else
        v3 = UnifiedEventLoggingUtils.getFieldsToSendFromInstanceAttributes(Attributes)
    end

    if v2.includeScreenSize then
        v3 = Cryo.Dictionary.join(v3, UnifiedEventLoggingUtils.getScreenSize(a1))
    end

    if v2.includeElementSizeAndPosition then
        v3 = Cryo.Dictionary.join(v3, UnifiedEventLoggingUtils.getElementSizeAndPosition(a1))
    end

    local v4 = Cryo.Dictionary.join(v3, a2)

    if FFlagAXUnifiedEventPageContext then
        v4 = Cryo.Dictionary.join(
            v4,
            {
                elementSessionTag = if Attribute == nil then
                    UnifiedEventPageStore.UNKNOWN
                else
                    if Attribute == "" then UnifiedEventPageStore.UNKNOWN else Attribute,
            }
        )
    end

    local v5 = (if not FFlagAllowCustomUnifiedEventFilter then AXUnifiedEventFilter.filter else if not v2.filter then AXUnifiedEventFilter.filter else v2.filter)(v4)

    if not FFlagAXUnifiedEventCounters then
        v1 = nil
    else
        v1 = {filterPassed = v5}
        v1.skipConformanceCheck = if not FFlagAXUnifiedEventStrictPayloads then
            nil
        else
            v2.skipConformanceCheck
    end

    sendUnifiedEventLog(v4, if not FFlagAXSendUnifiedEventLogWithInstance then nil else a1, v1)
end