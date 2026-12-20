-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Utility.AbuseReportBuilder
-- Decompile time: 11.97 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local TnSAvatarIdentification = require(CorePackages.Workspace.Packages.TnSAvatarIdentification)
local TnSAdIdentification = require(CorePackages.Workspace.Packages.TnSAdIdentification)
local HttpService = game:GetService("HttpService")
local getAvatarsForPoint = TnSAvatarIdentification.AvatarIdentification.getAvatarsForPoint
local getAvatarsForRegion = TnSAvatarIdentification.AvatarIdentification.getAvatarsForRegion
local getAdsForPoint = TnSAdIdentification.AdIdentification.getAdsForPoint
local GetFFlagReportAnythingEnableAdReport = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagReportAnythingEnableAdReport
local GetFFlagGetHumanoidDescription = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagGetHumanoidDescription
local GetFFlagRAEnableCircleRegion = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagRAEnableCircleRegion
local GetFFlagGetHumanoidDescriptionUpdatesV2E = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagGetHumanoidDescriptionUpdatesV2E
local getHumanoidDescription = require(AbuseReportMenu.ReportAnything.Utility.GetHumanoidDescription).getHumanoidDescription

require(AbuseReportMenu.Components.Types)
require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)

local u70 = {
    Variant = {
        CS = "ra/cs",
        Sampling = "ra/sampling",
        E1 = "ra/e1",
        E2 = "ra/e2",
        E3 = "ra/e3",
        NM = "ra/nm",
        Unknown = "ra/unknown",
    },
}

local function u72(a1) -- Line: 96; types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        v1[#v1 + 1] = {v.X, v.Y}
    end

    return v1
end

local function u73(a1) -- Line: 104
    local v1 = {}

    for k, v in pairs(a1) do
        v1[#v1 + 1] = {
            assetId = v.assetId,
            distance = v.distance,
            boundingBox = {
                minX = v.boundingBox.min.X,
                minY = v.boundingBox.min.Y,
                maxX = v.boundingBox.max.X,
                maxY = v.boundingBox.max.Y,
            },
            adUnitName = v.adUnitName,
            encryptedAdTrackingData = v.encryptedAdTrackingData,
            encryptionMetadata = v.encryptionMetadata,
        }
    end

    return v1
end

local function u74(a1) -- Line: 125; upvalues: u72 (val)
    local v1
    local v2 = {}

    for k, v in pairs(a1) do
        v2[#v2 + 1] = {
            userId = tostring(k),
            distance = v.distance,
            boundingBox = {
                minX = v.boundingBox.min.X,
                minY = v.boundingBox.min.Y,
                maxX = v.boundingBox.max.X,
                maxY = v.boundingBox.max.Y,
            },
            hitRate = v.hitRate,
            convexHull = u72(v.convexHull),
        }

        if v.pointProcessingStats ~= nil then
            v1 = v2[#v2]
            v1.pointProcessingStats = {
                if not v.pointProcessingStats.wasSkipped then 0 else 1,
                v.pointProcessingStats.total,
                v.pointProcessingStats.offScreenDiscardCount,
                v.pointProcessingStats.tooCloseDiscardCount,
            }
        end
    end

    return v2
end

local function v1(a1, a2)
    -- Line: 155
    -- upvalues: GetFFlagGetHumanoidDescriptionUpdatesV2E (val), getHumanoidDescription (val)
    -- types: a1: number
    local v1, v2, v3

    if not GetFFlagGetHumanoidDescriptionUpdatesV2E() then
        v1, v2 = getHumanoidDescription(a1)
        return v1, v2
    end

    v1 = a2.identificationResults.identifiedAvatars[a1]

    if v1 and v1.humanoidDescription and v1.humanoidDescriptionStatus == "OK" then
        return v1.humanoidDescription, v1.humanoidDescriptionStatus
    end

    v2, v3 = getHumanoidDescription(a1)

    return v2, v3
end

local function u76(a1)
    -- Line: 177
    -- upvalues: GetFFlagRAEnableCircleRegion (val), getAvatarsForRegion (val), getAvatarsForPoint (val)
    -- upvalues: GetFFlagReportAnythingEnableAdReport (val), getAdsForPoint (val)
    local distance, distance_2, v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = a1

    for i, v in ipairs(a1.annotationPoints) do
        v1 = (1 / 0)
        v2 = nil

        for k, i2 in pairs(if not GetFFlagRAEnableCircleRegion() then getAvatarsForPoint(v8.identificationResults.identifiedAvatars, v) else getAvatarsForRegion(v8.identificationResults.identifiedAvatars, v, v8.annotationCircleRadius, v8.annotationAreaWidth, v8.annotationAreaHeight)) do
            distance_2 = v8.identificationResults.identifiedAvatars[k].distance

            if distance_2 < v1 then
                v1 = distance_2
                v2 = k
            end
        end

        v3 = nil

        if GetFFlagReportAnythingEnableAdReport() then
            v1 = (1 / 0)

            for k2, j in pairs((getAdsForPoint(v8.identificationResults.identifiedAds, v))) do
                distance = v8.identificationResults.identifiedAds[k2].distance

                if distance < v1 then
                    v1 = distance
                    v3 = k2
                end
            end
        end

        if v2 == nil then
            if GetFFlagReportAnythingEnableAdReport() and v3 ~= nil and not v5[v3] then
                v5[v3] = true
                v7[#v7 + 1] = v8.identificationResults.identifiedAds[v3]
            end
        elseif not v4[v2] then
            v4[v2] = true
            v6[#v6 + 1] = v8.identificationResults.identifiedAvatars[v2].player
        elseif GetFFlagReportAnythingEnableAdReport() and v3 ~= nil and not v5[v3] then
            v5[v3] = true
            v7[#v7 + 1] = v8.identificationResults.identifiedAds[v3]
        end
    end

    return v6, v7
end

local function u77(a1, a2, a3)
    -- Line: 242
    -- upvalues: GetFFlagReportAnythingEnableAdReport (val), HttpService (val), u74 (val), u73 (val), u72 (val)
    -- types: a3: table
    local v1 = false

    for k, v in pairs(a1.identificationResults.identifiedAvatars) do
        v1 = true
        break
    end

    local v2 = false

    if GetFFlagReportAnythingEnableAdReport() then
        for k2, i in pairs(a1.identificationResults.identifiedAds) do
            v2 = true
            break
        end
    end

    if v1 then
        a3.tags.IDENTIFIED_AVATARS = {
            valueList = {
                {
                    data = HttpService:JSONEncode((u74(a1.identificationResults.identifiedAvatars))),
                },
            },
        }
    end

    if a1.identificationResults.avatarIDStats then
        a3.tags.AVATAR_ID_STATS = {
            valueList = {{data = HttpService:JSONEncode(a1.identificationResults.avatarIDStats)}},
        }
    end

    if v2 and GetFFlagReportAnythingEnableAdReport() then
        a3.tags.IDENTIFIED_ADS = {
            valueList = {
                {
                    data = HttpService:JSONEncode((u73(a1.identificationResults.identifiedAds))),
                },
            },
        }
    end

    if a1.identificationResults.adIDStats and GetFFlagReportAnythingEnableAdReport() then
        a3.tags.AD_ID_STATS = {
            valueList = {{data = HttpService:JSONEncode(a1.identificationResults.adIDStats)}},
        }
    end

    if #a1.screenshotId > 0 then
        a3.tags.SCREENSHOT_ID = {valueList = {{data = a1.screenshotId}}}
    end

    if #a1.annotationPoints > 0 then
        a3.tags.RA_ANNOTATION_POINTS = {valueList = {{data = HttpService:JSONEncode((u72(a1.annotationPoints)))}}}
    end

    a3.tags.RA_ANNOTATION_OPTION_SEEN = {valueList = {{data = tostring(a1.annotationOptionSeen)}}}
    a3.tags.RA_ANNOTATION_PAGE_SEEN = {valueList = {{data = tostring(a1.annotationPageSeen)}}}
end

return {
    buildExperienceReportRequest = function(a1, a2, a3)
        -- Line: 338
        -- upvalues: u70 (val), u76 (val), u77 (val), GetFFlagReportAnythingEnableAdReport (val), HttpService (val)
        -- upvalues: u73 (val)
        -- types: a1: table
        local v1 = {}
        local v2 = {
            ENTRY_POINT = {valueList = {{data = "in-experience"}}},
            SUBMITTER_USER_ID = {valueList = {{data = tostring(a1.localUserId)}}},
            REPORTED_ABUSE_CATEGORY = {valueList = {{data = a1.abuseReason}}},
            PLACE_ID = {valueList = {{data = tostring(a1.placeId)}}},
            REPORTER_COMMENT = {valueList = {{data = a1.abuseComment}}},
            REPORTED_ABUSE_VECTOR = {valueList = {{data = "place"}}},
            IN_EXP_MENU_ENTRY_POINT = {valueList = {{data = a1.menuEntryPoint}}},
        }
        local v3 = {}
        local v4 = {}
        local v5 = {}
        local variant = a1.variant or u70.Variant.CS
        v5.data = variant
        v4[1] = v5
        v3.valueList = v4
        v2.VARIANT = v3
        v1.tags = v2
        _, v3 = u76(a2)

        u77(a2, a3, v1)

        if #v3 > 0 and GetFFlagReportAnythingEnableAdReport() then
            v1.tags.REPORT_TARGET_ADS = {valueList = {{data = HttpService:JSONEncode((u73(v3)))}}}
        end

        return HttpService:JSONEncode(v1)
    end,
    buildOtherReportRequest = function(a1, a2, a3)
        -- Line: 417
        -- upvalues: u70 (val), u76 (val), u77 (val), GetFFlagGetHumanoidDescription (val)
        -- upvalues: GetFFlagGetHumanoidDescriptionUpdatesV2E (val), getHumanoidDescription (val), HttpService (val)
        -- types: a1: table
        local v1
        local v2 = {}
        local v3 = {
            ENTRY_POINT = {valueList = {{data = "in-experience"}}},
            SUBMITTER_USER_ID = {valueList = {{data = tostring(a1.localUserId)}}},
            REPORTED_ABUSE_CATEGORY = {valueList = {{data = a1.abuseReason}}},
            REPORTER_COMMENT = {valueList = {{data = a1.abuseComment}}},
            REPORTED_ABUSE_VECTOR = {valueList = {{data = "avatar"}}},
            IN_EXP_MENU_ENTRY_POINT = {valueList = {{data = a1.menuEntryPoint}}},
        }
        local v4 = {}
        local v5 = {}
        local v6 = {}
        local variant = a1.variant or u70.Variant.Unknown
        v6.data = variant
        v5[1] = v6
        v4.valueList = v5
        v3.VARIANT = v4
        v2.tags = v3
        v3 = u76(a2)

        u77(a2, a3, v2)

        if #v3 > 0 then
            v5 = tostring(v3[1].UserId)
            v6 = {}

            for i, v in ipairs(v3) do
                v6[#v6 + 1] = (tostring(v.UserId))
            end

            if GetFFlagGetHumanoidDescription() then
                local UserId, humanoidDescription, humanoidDescriptionStatus, humanoidDescriptionStatus_2,
                    humanoidDescription_2, v7, v8, v9, v10
                local UserId_3 = v3[1].UserId

                if not GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                    v1, v7 = getHumanoidDescription(UserId_3)
                    humanoidDescription = v1
                    humanoidDescriptionStatus = v7
                else
                    v1 = a2.identificationResults.identifiedAvatars[UserId_3]

                    if not v1
                        or not v1.humanoidDescription
                        or v1.humanoidDescriptionStatus ~= "OK" then
                        local v11
                        v7, v11 = getHumanoidDescription(UserId_3)
                        humanoidDescription = v7
                        humanoidDescriptionStatus = v11
                    else
                        humanoidDescription = v1.humanoidDescription
                        humanoidDescriptionStatus = v1.humanoidDescriptionStatus
                    end
                end

                v2.tags.REPORT_TARGET_HUMANOID_DESCRIPTION = {valueList = {{data = HttpService:JSONEncode(humanoidDescription)}}}
                v2.tags.REPORT_TARGET_HUMANOID_DESCRIPTION_STATUS = {valueList = {{data = humanoidDescriptionStatus}}}
                local v12 = {}

                for i2, i3 in ipairs(v3) do
                    UserId = i3.UserId

                    if not GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                        v8, v9 = getHumanoidDescription(UserId)
                        humanoidDescription_2 = v8
                        humanoidDescriptionStatus_2 = v9
                    else
                        v8 = a2.identificationResults.identifiedAvatars[UserId]

                        if not v8
                            or not v8.humanoidDescription
                            or v8.humanoidDescriptionStatus ~= "OK" then
                            v9, v10 = getHumanoidDescription(UserId)
                            humanoidDescription_2 = v9
                            humanoidDescriptionStatus_2 = v10
                        else
                            humanoidDescription_2 = v8.humanoidDescription
                            humanoidDescriptionStatus_2 = v8.humanoidDescriptionStatus
                        end
                    end

                    v12[#v12 + 1] = {
                        humanoidDescription = humanoidDescription_2,
                        outputMessage = humanoidDescriptionStatus_2,
                    }
                end

                v2.tags.RA_ALL_ANNOTATED_HUMANOID_DESCRIPTIONS = {valueList = {{data = HttpService:JSONEncode(v12)}}}
            end

            v2.tags.REPORT_TARGET_USER_ID = {valueList = {{data = tostring(v5)}}}
            v2.tags.RA_ALL_ANNOTATED_USER_IDS = {valueList = {{data = HttpService:JSONEncode(v6)}}}
        elseif a1.formSelectedAbuserUserId then
            if GetFFlagGetHumanoidDescription() then
                local humanoidDescriptionStatus_3, humanoidDescription_3, v13, v14
                local formSelectedAbuserUserId = a1.formSelectedAbuserUserId

                if not GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                    v13, v14 = getHumanoidDescription(formSelectedAbuserUserId)
                    humanoidDescription_3 = v13
                    humanoidDescriptionStatus_3 = v14
                else
                    v13 = a2.identificationResults.identifiedAvatars[formSelectedAbuserUserId]

                    if not v13
                        or not v13.humanoidDescription
                        or v13.humanoidDescriptionStatus ~= "OK" then
                        v14, v1 = getHumanoidDescription(formSelectedAbuserUserId)
                        humanoidDescription_3 = v14
                        humanoidDescriptionStatus_3 = v1
                    else
                        humanoidDescription_3 = v13.humanoidDescription
                        humanoidDescriptionStatus_3 = v13.humanoidDescriptionStatus
                    end
                end

                v2.tags.REPORT_TARGET_HUMANOID_DESCRIPTION = {valueList = {{data = HttpService:JSONEncode(humanoidDescription_3)}}}
                v2.tags.REPORT_TARGET_HUMANOID_DESCRIPTION_STATUS = {valueList = {{data = humanoidDescriptionStatus_3}}}
            end

            v2.tags.REPORT_TARGET_USER_ID = {valueList = {{data = tostring(a1.formSelectedAbuserUserId)}}}
        end

        if game:GetEngineFeature("WHAM2165") then
            return v2
        end

        return HttpService:JSONEncode(v2)
    end,
    interpretAnnotations = u76,
    Constants = u70,
}