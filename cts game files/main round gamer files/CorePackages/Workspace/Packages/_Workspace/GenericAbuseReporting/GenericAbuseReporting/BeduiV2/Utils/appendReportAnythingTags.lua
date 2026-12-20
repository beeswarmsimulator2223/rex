-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.appendReportAnythingTags
-- Decompile time: 7.57 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local HttpService = game:GetService("HttpService")
local GetFFlagReportAnythingEnableAdReport = (require(Parent.SharedFlags)).GetFFlagReportAnythingEnableAdReport

local function transformVectorArray(a1) -- Line: 70; types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        v1[#v1 + 1] = {v.X, v.Y}
    end

    return v1
end

local function transformIdentifiedAds(a1) -- Line: 78; types: a1: table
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

local function transformIdentifiedAvatars(a1) -- Line: 98; upvalues: transformVectorArray (val); types: a1: table
    local v1
    local v2 = {}

    for k, v in pairs(a1) do
        v1 = {userId = tostring(k), distance = v.distance}
        v1.boundingBox = {
            minX = v.boundingBox.min.X,
            minY = v.boundingBox.min.Y,
            maxX = v.boundingBox.max.X,
            maxY = v.boundingBox.max.Y,
        }
        v1.hitRate = v.hitRate
        v1.convexHull = transformVectorArray(v.convexHull)

        if v.pointProcessingStats ~= nil then
            v1.pointProcessingStats = {
                if not v.pointProcessingStats.wasSkipped then 0 else 1,
                v.pointProcessingStats.total,
                v.pointProcessingStats.offScreenDiscardCount,
                v.pointProcessingStats.tooCloseDiscardCount,
            }
        end

        v2[#v2 + 1] = v1
    end

    return v2
end

local function hasIdentifiedAvatars(a1) -- Line: 130; types: a1: table
    for k in pairs(a1.identifiedAvatars) do
        return true
    end

    return false
end

local function hasIdentifiedAds(a1) -- Line: 137; types: a1: table
    for k in pairs(a1.identifiedAds) do
        return true
    end

    return false
end

return {
    appendReportAnythingTags = function(a1, a2)
        -- Line: 144
        -- upvalues: HttpService (val), transformIdentifiedAvatars (val), GetFFlagReportAnythingEnableAdReport (val)
        -- upvalues: transformIdentifiedAds (val)
        -- types: a1: table, a2: table?
        if not a2 then
            return a1
        end

        local identificationResults = a2.identificationResults

        for k in pairs(identificationResults.identifiedAvatars) do
            if true then
                a1.IDENTIFIED_AVATARS = {
                    valueList = {
                        {
                            data = HttpService:JSONEncode((transformIdentifiedAvatars(identificationResults.identifiedAvatars))),
                        },
                    },
                }
            end

            if identificationResults.avatarIDStats then
                a1.AVATAR_ID_STATS = {
                    valueList = {{data = HttpService:JSONEncode(identificationResults.avatarIDStats)}},
                }
            end

            if GetFFlagReportAnythingEnableAdReport() then
                for k2 in pairs(identificationResults.identifiedAds) do
                    if true then
                        a1.IDENTIFIED_ADS = {
                            valueList = {
                                {
                                    data = HttpService:JSONEncode((transformIdentifiedAds(identificationResults.identifiedAds))),
                                },
                            },
                        }
                    end

                    if identificationResults.adIDStats then
                        a1.AD_ID_STATS = {
                            valueList = {
                                {
                                    data = HttpService:JSONEncode(identificationResults.adIDStats),
                                },
                            },
                        }
                    end

                    if #a2.screenshotId > 0 then
                        a1.SCREENSHOT_ID = {valueList = {{data = a2.screenshotId}}}
                    end

                    return a1
                end

                if false then
                    a1.IDENTIFIED_ADS = {
                        valueList = {
                            {
                                data = HttpService:JSONEncode((transformIdentifiedAds(identificationResults.identifiedAds))),
                            },
                        },
                    }
                end

                if identificationResults.adIDStats then
                    a1.AD_ID_STATS = {
                        valueList = {{data = HttpService:JSONEncode(identificationResults.adIDStats)}},
                    }
                end
            end

            if #a2.screenshotId > 0 then
                a1.SCREENSHOT_ID = {valueList = {{data = a2.screenshotId}}}
            end

            return a1
        end

        if false then
            a1.IDENTIFIED_AVATARS = {
                valueList = {
                    {
                        data = HttpService:JSONEncode((transformIdentifiedAvatars(identificationResults.identifiedAvatars))),
                    },
                },
            }
        end

        if identificationResults.avatarIDStats then
            a1.AVATAR_ID_STATS = {
                valueList = {{data = HttpService:JSONEncode(identificationResults.avatarIDStats)}},
            }
        end

        if GetFFlagReportAnythingEnableAdReport() then
            for k3 in pairs(identificationResults.identifiedAds) do
                if true then
                    a1.IDENTIFIED_ADS = {
                        valueList = {
                            {
                                data = HttpService:JSONEncode((transformIdentifiedAds(identificationResults.identifiedAds))),
                            },
                        },
                    }
                end

                if identificationResults.adIDStats then
                    a1.AD_ID_STATS = {
                        valueList = {{data = HttpService:JSONEncode(identificationResults.adIDStats)}},
                    }
                end

                if #a2.screenshotId > 0 then
                    a1.SCREENSHOT_ID = {valueList = {{data = a2.screenshotId}}}
                end

                return a1
            end

            if false then
                a1.IDENTIFIED_ADS = {
                    valueList = {
                        {
                            data = HttpService:JSONEncode((transformIdentifiedAds(identificationResults.identifiedAds))),
                        },
                    },
                }
            end

            if identificationResults.adIDStats then
                a1.AD_ID_STATS = {
                    valueList = {{data = HttpService:JSONEncode(identificationResults.adIDStats)}},
                }
            end
        end

        if #a2.screenshotId > 0 then
            a1.SCREENSHOT_ID = {valueList = {{data = a2.screenshotId}}}
        end

        return a1
    end,
}