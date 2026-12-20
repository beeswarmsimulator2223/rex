-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.getReportBody
-- Decompile time: 2.09 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local AbuseCategory = require(GenericAbuseReporting.Enums.AbuseCategory)
require(GenericAbuseReporting.Enums.AbuseVector)

return function(a1) -- Line: 28; upvalues: Dash (val), AbuseCategory (val); types: a1: table
    local u1 = {}
    Dash.forEach(
        a1.additionalReportTags or {},
        function(a1) -- Line: 38; upvalues: u1 (val)
            if a1.tagKey and a1.tagKey ~= "" and a1.tagValue and a1.tagValue ~= "" then
                if u1[a1.tagKey] == nil then
                    u1[a1.tagKey] = a1.tagValue
                    return
                end

                local v1 = u1[a1.tagKey]
                u1[a1.tagKey] = v1 .. "," .. a1.tagValue
            end
        end
    )

    local v1 = {abuseVector = a1.abuseVector}
    local abuse_category = a1.formData.abuse_category or AbuseCategory.ABUSE_CATEGORY_INVALID
    v1.category = abuse_category
    v1.comment = a1.formData.free_comment or ""
    v1.submitterId = a1.localPlayerUserId
    v1.targetIdStr = a1.targetIdStr
    v1.targetType = a1.abuseVector
    v1.custom = if next(u1) == nil then nil else u1

    return v1
end