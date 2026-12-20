-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.getReportTags
-- Decompile time: 12.96 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local SharedFlags = require(Parent.SharedFlags)

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local AbuseCategory = require(GenericAbuseReporting.Enums.AbuseCategory)
local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local ValueToAbuseCategory = require(GenericAbuseReporting.Enums.ValueToAbuseCategory)
local FFlagLuaAppEnableReportBadge = SharedFlags.FFlagLuaAppEnableReportBadge
local FFlagEnableReportingFlowForDevSubs = SharedFlags.FFlagEnableReportingFlowForDevSubs
local FFlagEnableReportingFlowForExperienceShop = SharedFlags.FFlagEnableReportingFlowForExperienceShop
local FFlagGenericAbuseReportingUnifyReportTags = require(GenericAbuseReporting.Flags.FFlagGenericAbuseReportingUnifyReportTags)

local function u36(a1)
    -- Line: 37
    -- upvalues: FFlagGenericAbuseReportingUnifyReportTags (val), ValueToAbuseCategory (val), AbuseCategory (val)
    -- types: a1: table
    local v1 = {ENTRY_POINT = "in-app", SUBMITTER_USER_ID = a1.localPlayerUserId}

    if not FFlagGenericAbuseReportingUnifyReportTags then
        local abuse_category_2 = a1.formData.abuse_category or AbuseCategory.ABUSE_CATEGORY_INVALID
        v1.REPORTED_ABUSE_CATEGORY = abuse_category_2
    else
        local abuse_category = ValueToAbuseCategory[a1.formData.legacy_abuse_category]
            or a1.formData.abuse_category or AbuseCategory.ABUSE_CATEGORY_INVALID
        v1.REPORTED_ABUSE_CATEGORY = abuse_category
    end

    v1.REPORTER_COMMENT = a1.formData.free_comment or ""

    return v1
end

local function u37(a1)
    -- Line: 60
    -- upvalues: Dash (val), AbuseVector (val), FFlagEnableReportingFlowForDevSubs (val)
    -- upvalues: FFlagEnableReportingFlowForExperienceShop (val), FFlagLuaAppEnableReportBadge (val)
    -- types: a1: table
    local v1 = Dash.copy(a1.tags)
    local targetId = a1.targetId

    if a1.abuseVector == AbuseVector.Looks
        or a1.abuseVector == AbuseVector.CommunityLooks then
        local targetId_3 = a1.targetId
        v1.REPORT_TARGET_LOOK_ID = targetId_3.lookId
        v1.REPORT_TARGET_LOOK_INCLUDED_ASSET_IDS = targetId_3.lookAssetsIds
    elseif a1.abuseVector == AbuseVector.UgcBundle then
        v1.UGC_BUNDLE_ID = targetId
    elseif a1.abuseVector == AbuseVector.ContentPostScreenshot then
        v1.CONTENT_POST_ID = targetId
    elseif a1.abuseVector == AbuseVector.UserProfile then
        v1.REPORT_TARGET_USER_ID = targetId
    elseif a1.abuseVector == AbuseVector.Accessory or a1.abuseVector == AbuseVector.Place then
        v1.REPORT_TARGET_ASSET_ID = targetId
    elseif not FFlagEnableReportingFlowForDevSubs then
        if not FFlagEnableReportingFlowForExperienceShop then
            if not FFlagEnableReportingFlowForExperienceShop then
                if not FFlagEnableReportingFlowForExperienceShop then
                    if a1.abuseVector == AbuseVector.Group then
                        v1.REPORT_TARGET_GROUP_ID = targetId
                    elseif a1.abuseVector == AbuseVector.Notifications then
                        v1.NOTIFICATION_ID = targetId
                    elseif a1.abuseVector == AbuseVector.AdV2 then
                        v1.AD_ID = targetId
                    elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                        v1.REPORT_TARGET_BADGE_ID = targetId
                    end
                elseif a1.abuseVector == AbuseVector.InExperienceShop then
                    v1.PLACE_ID = targetId
                elseif a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = targetId
                elseif a1.abuseVector == AbuseVector.AdV2 then
                    v1.AD_ID = targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = targetId
                end
            elseif a1.abuseVector == AbuseVector.GamePass then
                v1.REPORT_TARGET_GAME_PASS_ID = targetId
            elseif not FFlagEnableReportingFlowForExperienceShop then
                if a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = targetId
                elseif a1.abuseVector == AbuseVector.AdV2 then
                    v1.AD_ID = targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = targetId
                end
            elseif a1.abuseVector == AbuseVector.InExperienceShop then
                v1.PLACE_ID = targetId
            elseif a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = targetId
            elseif a1.abuseVector == AbuseVector.AdV2 then
                v1.AD_ID = targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = targetId
            end
        elseif a1.abuseVector == AbuseVector.DeveloperProduct then
            v1.REPORT_TARGET_DEVELOPER_PRODUCT_ID = targetId
        elseif not FFlagEnableReportingFlowForExperienceShop then
            if not FFlagEnableReportingFlowForExperienceShop then
                if a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = targetId
                elseif a1.abuseVector == AbuseVector.AdV2 then
                    v1.AD_ID = targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = targetId
                end
            elseif a1.abuseVector == AbuseVector.InExperienceShop then
                v1.PLACE_ID = targetId
            elseif a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = targetId
            elseif a1.abuseVector == AbuseVector.AdV2 then
                v1.AD_ID = targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = targetId
            end
        elseif a1.abuseVector == AbuseVector.GamePass then
            v1.REPORT_TARGET_GAME_PASS_ID = targetId
        elseif not FFlagEnableReportingFlowForExperienceShop then
            if a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = targetId
            elseif a1.abuseVector == AbuseVector.AdV2 then
                v1.AD_ID = targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = targetId
            end
        elseif a1.abuseVector == AbuseVector.InExperienceShop then
            v1.PLACE_ID = targetId
        elseif a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = targetId
        elseif a1.abuseVector == AbuseVector.AdV2 then
            v1.AD_ID = targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = targetId
        end
    elseif a1.abuseVector == AbuseVector.Subscription then
        local targetId_2 = a1.targetId
        v1.REPORT_TARGET_SUBSCRIPTION_TARGET_KEY = targetId_2.subscriptionTargetKey
        v1.REPORT_TARGET_ASSET_ID = targetId_2.imageAssetId
    elseif not FFlagEnableReportingFlowForExperienceShop then
        if not FFlagEnableReportingFlowForExperienceShop then
            if not FFlagEnableReportingFlowForExperienceShop then
                if a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = targetId
                elseif a1.abuseVector == AbuseVector.AdV2 then
                    v1.AD_ID = targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = targetId
                end
            elseif a1.abuseVector == AbuseVector.InExperienceShop then
                v1.PLACE_ID = targetId
            elseif a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = targetId
            elseif a1.abuseVector == AbuseVector.AdV2 then
                v1.AD_ID = targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = targetId
            end
        elseif a1.abuseVector == AbuseVector.GamePass then
            v1.REPORT_TARGET_GAME_PASS_ID = targetId
        elseif not FFlagEnableReportingFlowForExperienceShop then
            if a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = targetId
            elseif a1.abuseVector == AbuseVector.AdV2 then
                v1.AD_ID = targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = targetId
            end
        elseif a1.abuseVector == AbuseVector.InExperienceShop then
            v1.PLACE_ID = targetId
        elseif a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = targetId
        elseif a1.abuseVector == AbuseVector.AdV2 then
            v1.AD_ID = targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = targetId
        end
    elseif a1.abuseVector == AbuseVector.DeveloperProduct then
        v1.REPORT_TARGET_DEVELOPER_PRODUCT_ID = targetId
    elseif not FFlagEnableReportingFlowForExperienceShop then
        if not FFlagEnableReportingFlowForExperienceShop then
            if a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = targetId
            elseif a1.abuseVector == AbuseVector.AdV2 then
                v1.AD_ID = targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = targetId
            end
        elseif a1.abuseVector == AbuseVector.InExperienceShop then
            v1.PLACE_ID = targetId
        elseif a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = targetId
        elseif a1.abuseVector == AbuseVector.AdV2 then
            v1.AD_ID = targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = targetId
        end
    elseif a1.abuseVector == AbuseVector.GamePass then
        v1.REPORT_TARGET_GAME_PASS_ID = targetId
    elseif not FFlagEnableReportingFlowForExperienceShop then
        if a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = targetId
        elseif a1.abuseVector == AbuseVector.AdV2 then
            v1.AD_ID = targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = targetId
        end
    elseif a1.abuseVector == AbuseVector.InExperienceShop then
        v1.PLACE_ID = targetId
    elseif a1.abuseVector == AbuseVector.Group then
        v1.REPORT_TARGET_GROUP_ID = targetId
    elseif a1.abuseVector == AbuseVector.Notifications then
        v1.NOTIFICATION_ID = targetId
    elseif a1.abuseVector == AbuseVector.AdV2 then
        v1.AD_ID = targetId
    elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
        v1.REPORT_TARGET_BADGE_ID = targetId
    end

    if a1.abuseVector ~= AbuseVector.Accessory then
        v1.REPORTED_ABUSE_VECTOR = a1.abuseVector
        return v1
    end

    local assetTypeName = a1.custom and a1.custom.assetTypeName or AbuseVector.Accessory
    v1.REPORTED_ABUSE_VECTOR = assetTypeName

    if v1.REPORTED_ABUSE_VECTOR ~= "EmoteAnimation" then
        return v1
    end

    v1.REPORTED_ABUSE_VECTOR = AbuseVector.Accessory

    return v1
end

return function(a1) -- Line: 120; upvalues: u36 (val), u37 (val), Dash (val); types: a1: table
    local u12 = u37({
        abuseVector = a1.abuseVector,
        custom = a1.custom,
        targetId = a1.targetId,
        tags = u36({formData = a1.formData, localPlayerUserId = a1.localPlayerUserId}),
    })
    Dash.forEach(
        a1.additionalReportTags or {},
        function(a1) -- Line: 134; upvalues: u12 (ref)
            if a1.tagKey and a1.tagKey ~= "" and a1.tagValue and a1.tagValue ~= "" then
                if u12[a1.tagKey] == nil then
                    u12[a1.tagKey] = a1.tagValue
                    return
                end

                local v1 = u12[a1.tagKey]
                u12[a1.tagKey] = v1 .. "," .. a1.tagValue
            end
        end
    )

    return u12
end