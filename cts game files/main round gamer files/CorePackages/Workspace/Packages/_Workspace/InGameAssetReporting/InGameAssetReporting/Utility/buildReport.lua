-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.Utility.buildReport
-- Decompile time: 10.13 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local Parent = InGameAssetReporting.Parent

require(InGameAssetReporting.Analysis.SceneAnalysis)

local getHumanoidDescription = (require(Parent.GetHumanoidDescription)).getHumanoidDescription
local FFlagDropUnroutableMultiReportOptions = require(Parent.SharedFlags).FFlagDropUnroutableMultiReportOptions
local HttpService = game:GetService("HttpService")
local u23 = {Variant = {IGARv1 = "IGARv1", IGARv3 = "IGARv3"}}

function transformTargetPlayers(a1, a2)
    -- Line: 38
    -- upvalues: getHumanoidDescription (val)
    -- types: a1: table, a2: number
    local count, player, v1, v2
    local v3 = {}

    if a2 == 0 then
        a2 = 1
    end

    for i, v in ipairs(a1) do
        player = v.player
        count = v.count
        v1, v2 = getHumanoidDescription(player.UserId)

        table.insert(
            v3,
            {
                userId = player.UserId,
                hitCount = count,
                hitPercentage = count / a2,
                humanoidDescription = v1,
                humanoidDescriptionStatus = v2,
            }
        )
    end

    return v3
end

function serializeTargetPlayersIntoTagValues(a1) -- Line: 60; upvalues: HttpService (val); types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            {data = HttpService:JSONEncode(v)}
        )
    end

    return v1
end

local function u27(a1) -- Line: 70; types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        v1[#v1 + 1] = {v.X, v.Y}
    end

    return v1
end

local function v1(a1) -- Line: 78
    local extractedAssets = a1.extractedAssets
    local v1 = true

    if not (#extractedAssets.Image > 0) then
        v1 = true

        if not (#extractedAssets.Mesh > 0) then
            v1 = true

            if not (#extractedAssets.Model > 0) then
                v1 = true

                if not (#extractedAssets.Package > 0) then
                    v1 = #extractedAssets.Text > 0
                end
            end
        end
    end

    return v1
end

function buildReport(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 87
    -- upvalues: FFlagDropUnroutableMultiReportOptions (val), u23 (val), HttpService (val), u27 (val)
    -- types: a1: number, a2: string, a4: string, a5: string, a6: string, a7: table, a9: string?
    local v1 = {}
    local v2 = {
        ENTRY_POINT = {valueList = {{data = "in-experience"}}},
        SUBMITTER_USER_ID = {valueList = {{data = tostring(a1)}}},
    }
    v2.REPORTED_ABUSE_CATEGORY = {valueList = {{data = a4}}}
    v2.REPORTED_ABUSE_SURFACE = {valueList = {{data = a5}}}
    v2.PLACE_ID = {valueList = {{data = tostring(game.PlaceId)}}}
    v2.REPORTER_COMMENT = {valueList = {{data = a6}}}
    v2.REPORTED_ABUSE_VECTOR = {
        valueList = {
            {
                data = if FFlagDropUnroutableMultiReportOptions then
                    if a5 ~= "text" then
                        "multi"
                    else
                        if not game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
                            "multi"
                        else
                            "in-experience-text"
                else
                    if a5 ~= "username" then
                        if a5 ~= "text" then
                            "multi"
                        else
                            if not game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
                                "multi"
                            else
                                "in-experience-text"
                    else
                        "user_profile",
            },
        },
    }
    v2.VARIANT = {valueList = {{data = u23.Variant.IGARv1}}}
    v2.IGAR_REPORT_TARGET_ASSETS = {valueList = {{data = HttpService:JSONEncode(a3.extractedAssets)}}}
    v2.IGAR_EXTRACTION_STATS = {valueList = {{data = HttpService:JSONEncode(a3.stats)}}}
    local v3 = {valueList = {{data = HttpService:JSONEncode((u27(a7)))}}}
    v2.IGAR_ANNOTATION_COORDINATES = v3
    v1.tags = v2

    if game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport")
        and #a3.extractedAssets.Text > 0 then
        v1.tags.IGAR_REPORT_TARGET_IN_EXPERIENCE_TEXT = {valueList = {{data = HttpService:JSONEncode(a3.extractedAssets.Text)}}}
    end

    if game:GetEngineFeature("DeltaFactoryCloneJobId") then
        v1.tags.IGAR_REPORT_JOBID = {valueList = {{data = HttpService:JSONEncode(game.JobId)}}}
    end

    if a8 then
        local extractedAssets_3 = a8.extractedAssets
        v2 = true

        if not (#extractedAssets_3.Image > 0) then
            v2 = true

            if not (#extractedAssets_3.Mesh > 0) then
                v2 = true

                if not (#extractedAssets_3.Model > 0) then
                    v2 = true

                    if not (#extractedAssets_3.Package > 0) then
                        v2 = #extractedAssets_3.Text > 0
                    end
                end
            end
        end

        if v2 then
            v1.tags.IGAR_REPORT_TARGET_GUI_ASSETS = {valueList = {{data = HttpService:JSONEncode(a8.extractedAssets)}}}

            if game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
                v1.tags.IGAR_REPORT_TARGET_GUI_IN_EXPERIENCE_TEXT = {valueList = {{data = HttpService:JSONEncode(a8.extractedAssets.Text)}}}
            end

            v1.tags.IGAR_GUI_EXTRACTION_STATS = {valueList = {{data = HttpService:JSONEncode(a8.stats)}}}
        end
    end

    v2 = #a3.extractedPlayers

    if v2 > 0 then
        v2 = transformTargetPlayers(a3.extractedPlayers, a3.stats.raycastCompletedCount)
        v3 = serializeTargetPlayersIntoTagValues(v2)
        v1.tags.IGAR_REPORT_TARGET_PLAYERS = {valueList = v3}

        if not FFlagDropUnroutableMultiReportOptions and a5 == "username" then
            v1.tags.REPORT_TARGET_USER_ID = {valueList = {{data = tostring(v2[1].userId)}}}
        end
    end

    if a2 then
        v1.tags.SCREENSHOT_ID = {valueList = {{data = a2}}}
    end

    if a9 then
        v1.tags.VARIANT.valueList[1].data = u23.Variant.IGARv3 .. "-" .. a9
    end

    if not FFlagDropUnroutableMultiReportOptions and a5 == "username" and #a3.extractedPlayers == 0 then
        return nil
    end

    return HttpService:JSONEncode(v1)
end

return buildReport