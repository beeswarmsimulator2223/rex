-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.createReport
-- Decompile time: 11.71 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local u20 = game:DefineFastFlag("UpdateAbuseReportRevampItemAbuseVector", false)
local FFlagLuaAppEnableReportBadge = require(Parent.SharedFlags).FFlagLuaAppEnableReportBadge
local FFlagEnableReportingFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableReportingFlowForDevSubs
local FFlagEnableReportingFlowForExperienceShop = (require(Parent.SharedFlags)).FFlagEnableReportingFlowForExperienceShop

return function(a1)
    -- Line: 29
    -- upvalues: AbuseVector (val), FFlagEnableReportingFlowForDevSubs (val)
    -- upvalues: FFlagEnableReportingFlowForExperienceShop (val), FFlagLuaAppEnableReportBadge (val), u20 (val)
    -- types: a1: table
    local v1 = {}

    if a1.abuseVector == AbuseVector.Looks then
        local targetId = a1.targetId
        v1.REPORT_TARGET_LOOK_ID = targetId.lookId
        v1.REPORT_TARGET_LOOK_INCLUDED_ASSET_IDS = targetId.lookAssetsIds
    elseif a1.abuseVector == AbuseVector.UgcBundle then
        v1.UGC_BUNDLE_ID = a1.targetId
    elseif a1.abuseVector == AbuseVector.ContentPostScreenshot then
        v1.CONTENT_POST_ID = a1.targetId
    elseif a1.abuseVector == AbuseVector.UserProfile then
        v1.REPORT_TARGET_USER_ID = a1.targetId
    elseif a1.abuseVector == AbuseVector.Accessory or a1.abuseVector == AbuseVector.Place then
        v1.REPORT_TARGET_ASSET_ID = a1.targetId
    elseif not FFlagEnableReportingFlowForDevSubs then
        if not FFlagEnableReportingFlowForExperienceShop then
            if not FFlagEnableReportingFlowForExperienceShop then
                if not FFlagEnableReportingFlowForExperienceShop then
                    if a1.abuseVector == AbuseVector.Group then
                        v1.REPORT_TARGET_GROUP_ID = a1.targetId
                    elseif a1.abuseVector == AbuseVector.Notifications then
                        v1.NOTIFICATION_ID = a1.targetId
                    elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                        v1.REPORT_TARGET_BADGE_ID = a1.targetId
                    end
                elseif a1.abuseVector == AbuseVector.InExperienceShop then
                    v1.PLACE_ID = a1.targetId
                elseif a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = a1.targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = a1.targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = a1.targetId
                end
            elseif a1.abuseVector == AbuseVector.GamePass then
                v1.REPORT_TARGET_GAME_PASS_ID = a1.targetId
            elseif not FFlagEnableReportingFlowForExperienceShop then
                if a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = a1.targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = a1.targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = a1.targetId
                end
            elseif a1.abuseVector == AbuseVector.InExperienceShop then
                v1.PLACE_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = a1.targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = a1.targetId
            end
        elseif a1.abuseVector == AbuseVector.DeveloperProduct then
            v1.REPORT_TARGET_DEVELOPER_PRODUCT_ID = a1.targetId
        elseif not FFlagEnableReportingFlowForExperienceShop then
            if not FFlagEnableReportingFlowForExperienceShop then
                if a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = a1.targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = a1.targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = a1.targetId
                end
            elseif a1.abuseVector == AbuseVector.InExperienceShop then
                v1.PLACE_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = a1.targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = a1.targetId
            end
        elseif a1.abuseVector == AbuseVector.GamePass then
            v1.REPORT_TARGET_GAME_PASS_ID = a1.targetId
        elseif not FFlagEnableReportingFlowForExperienceShop then
            if a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = a1.targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = a1.targetId
            end
        elseif a1.abuseVector == AbuseVector.InExperienceShop then
            v1.PLACE_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = a1.targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = a1.targetId
        end
    elseif a1.abuseVector == AbuseVector.Subscription then
        local targetId_2 = a1.targetId
        v1.REPORT_TARGET_SUBSCRIPTION_TARGET_KEY = targetId_2.subscriptionTargetKey
        v1.REPORT_TARGET_ASSET_ID = targetId_2.imageAssetId
    elseif not FFlagEnableReportingFlowForExperienceShop then
        if not FFlagEnableReportingFlowForExperienceShop then
            if not FFlagEnableReportingFlowForExperienceShop then
                if a1.abuseVector == AbuseVector.Group then
                    v1.REPORT_TARGET_GROUP_ID = a1.targetId
                elseif a1.abuseVector == AbuseVector.Notifications then
                    v1.NOTIFICATION_ID = a1.targetId
                elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                    v1.REPORT_TARGET_BADGE_ID = a1.targetId
                end
            elseif a1.abuseVector == AbuseVector.InExperienceShop then
                v1.PLACE_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = a1.targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = a1.targetId
            end
        elseif a1.abuseVector == AbuseVector.GamePass then
            v1.REPORT_TARGET_GAME_PASS_ID = a1.targetId
        elseif not FFlagEnableReportingFlowForExperienceShop then
            if a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = a1.targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = a1.targetId
            end
        elseif a1.abuseVector == AbuseVector.InExperienceShop then
            v1.PLACE_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = a1.targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = a1.targetId
        end
    elseif a1.abuseVector == AbuseVector.DeveloperProduct then
        v1.REPORT_TARGET_DEVELOPER_PRODUCT_ID = a1.targetId
    elseif not FFlagEnableReportingFlowForExperienceShop then
        if not FFlagEnableReportingFlowForExperienceShop then
            if a1.abuseVector == AbuseVector.Group then
                v1.REPORT_TARGET_GROUP_ID = a1.targetId
            elseif a1.abuseVector == AbuseVector.Notifications then
                v1.NOTIFICATION_ID = a1.targetId
            elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
                v1.REPORT_TARGET_BADGE_ID = a1.targetId
            end
        elseif a1.abuseVector == AbuseVector.InExperienceShop then
            v1.PLACE_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = a1.targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = a1.targetId
        end
    elseif a1.abuseVector == AbuseVector.GamePass then
        v1.REPORT_TARGET_GAME_PASS_ID = a1.targetId
    elseif not FFlagEnableReportingFlowForExperienceShop then
        if a1.abuseVector == AbuseVector.Group then
            v1.REPORT_TARGET_GROUP_ID = a1.targetId
        elseif a1.abuseVector == AbuseVector.Notifications then
            v1.NOTIFICATION_ID = a1.targetId
        elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
            v1.REPORT_TARGET_BADGE_ID = a1.targetId
        end
    elseif a1.abuseVector == AbuseVector.InExperienceShop then
        v1.PLACE_ID = a1.targetId
    elseif a1.abuseVector == AbuseVector.Group then
        v1.REPORT_TARGET_GROUP_ID = a1.targetId
    elseif a1.abuseVector == AbuseVector.Notifications then
        v1.NOTIFICATION_ID = a1.targetId
    elseif FFlagLuaAppEnableReportBadge and a1.abuseVector == AbuseVector.Badge then
        v1.REPORT_TARGET_BADGE_ID = a1.targetId
    end

    v1.ENTRY_POINT = "in-app"
    v1.SUBMITTER_USER_ID = a1.submitterId
    v1.REPORTED_ABUSE_CATEGORY = a1.abuseCategory
    v1.REPORTER_COMMENT = a1.comment or ""

    if u20 and a1.abuseVector == AbuseVector.Accessory then
        local assetTypeName = a1.custom and a1.custom.assetTypeName
            or AbuseVector.Accessory
        v1.REPORTED_ABUSE_VECTOR = assetTypeName

        if v1.REPORTED_ABUSE_VECTOR ~= "EmoteAnimation" then
            return v1
        end

        v1.REPORTED_ABUSE_VECTOR = AbuseVector.Accessory

        return v1
    end

    v1.REPORTED_ABUSE_VECTOR = a1.abuseVector

    return v1
end