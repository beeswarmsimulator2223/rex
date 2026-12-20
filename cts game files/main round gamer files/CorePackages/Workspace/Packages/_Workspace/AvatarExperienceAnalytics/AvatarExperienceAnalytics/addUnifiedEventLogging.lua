-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.addUnifiedEventLogging
-- Decompile time: 5.32 ms

local CollectionService = game:GetService("CollectionService")
local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)

require(script.Parent.Generated.UnifiedEventTypes)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXSkipTapDetection = AvatarExperienceFlags.FFlagAXSkipTapDetection
local FFlagAXUnifiedImpressionsOnThumbnail = AvatarExperienceFlags.FFlagAXUnifiedImpressionsOnThumbnail
local u28 = {table = true, string = true, number = true, boolean = true}

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: CollectionService (val), UnifiedEventLogConstants (val)
    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), FFlagAXUnifiedImpressionsOnThumbnail (val)
    -- upvalues: FFlagAXSkipTapDetection (val), u28 (val)
    -- types: a1: table, a3: table?
    if not a1.current then
        return
    end

    CollectionService:AddTag(a1.current, UnifiedEventLogConstants.TAG_NAME)

    if a3 and a3.hasDeferredActions then
        a1.current:SetAttribute(UnifiedEventLogConstants.HAS_DEFERRED_ACTION, true)
    end

    if FFlagAXMISEnableMultiShoppingUnifiedEvents and a3 and a3.isSelected ~= nil then
        a1.current:SetAttribute(UnifiedEventLogConstants.IS_SELECTED, a3.isSelected)
    end

    if a3 and a3.sessionTagName then
        a1.current:SetAttribute(UnifiedEventLogConstants.SESSION_TAG_NAME, a3.sessionTagName)
    end

    if FFlagAXUnifiedImpressionsOnThumbnail and a3 and a3.skipImpressionDetection then
        a1.current:SetAttribute(UnifiedEventLogConstants.SKIP_IMPRESSION_DETECTION, true)
    end

    if FFlagAXSkipTapDetection then
        a1.current:SetAttribute(UnifiedEventLogConstants.SKIP_TAP_DETECTION, if not a3 then nil else if not a3.skipTapDetection then nil else true)
    end

    if a2 then
        local v1
        local v2 = nil
        local v3 = nil
        local v4, v5 = a2, a1

        for i, j in a2, v2, v3 do
            if u28[type(v4[i])] then
                v1 = if type(v4[i]) ~= "table" then
                    v4[i]
                else
                    table.concat(v4[i], ",")
                v5.current:SetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. i, v1)
            end
        end
    end
end