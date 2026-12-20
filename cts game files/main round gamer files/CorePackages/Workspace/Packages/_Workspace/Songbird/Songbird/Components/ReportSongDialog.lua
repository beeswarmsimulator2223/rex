-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.ReportSongDialog
-- Decompile time: 9.68 ms

local Songbird = script:FindFirstAncestor("Songbird")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AssetFavorites = require(Songbird.Parent.AssetFavorites)
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local FocusNavigationUtils = require(Songbird.Parent.FocusNavigationUtils)
local logger = require(Songbird.logger)

require(Songbird.types)

local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local DefaultTwoStepReportFlow = require(Songbird.Parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local AbuseCategory = require(Songbird.Parent.GenericAbuseReporting.AbuseCategory)
local AbuseEntrypoint = require(Songbird.Parent.GenericAbuseReporting.AbuseEntrypoint)
local useCallback = React.useCallback
local useLocalUserId = AssetFavorites.useLocalUserId
local u56 = {
    {localizationKey = "Feature.SongDetails.Label.InappropriateAudio", value = "InappropriateAudio"},
    {
        localizationKey = "Feature.SongDetails.Label.InappropriateThumbnail",
        value = "InappropriateThumbnail",
    },
}

local function buildReport(a1)
    -- Line: 57
    -- upvalues: AbuseEntrypoint (val), AbuseCategory (val), HttpService (val)
    -- types: a1: table
    local u1 = {}
    u1.tags = {
        ENTRY_POINT = {valueList = {{data = AbuseEntrypoint.APP}}},
        SUBMITTER_USER_ID = {valueList = {{data = tostring(a1.userId)}}},
        REPORTED_ABUSE_CATEGORY = {valueList = {{data = AbuseCategory.ABUSE_CATEGORY_INAPT_CONTENT}}},
        REPORTER_COMMENT = {valueList = {{data = a1.comment}}},
        REPORT_TARGET_ASSET_ID = {valueList = {{data = a1.assetId}}},
        REPORTED_ABUSE_VECTOR = {valueList = {{data = a1.abuseVector}}},
        VARIANT = {valueList = {{data = a1.variant}}},
    }
    local success, err = pcall(function() -- Line: 110; upvalues: HttpService (upval), u1 (val)
        return HttpService:JSONEncode(u1)
    end)

    if success then
        return err
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 117
    -- upvalues: useLocalUserId (val), useCallback (val), u56 (val), buildReport (val), Players (val), logger (val)
    -- upvalues: React (val), Foundation (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: DefaultTwoStepReportFlow (val)
    -- types: a1: table
    local u2 = useLocalUserId()
    local v1 = {a1.onClose}
    local v2 = useCallback(
        function() -- Line: 120; upvalues: a1 (val)
            if a1.onClose then
                a1.onClose()
            end
        end,
        v1
    )

    return React.createElement(
        Foundation.View,
        {tag = "size-full-0 auto-y", selectionGroup = true},
        {
            FocusRoot = React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {
                    AbuseReportFlow = React.createElement(
                        DefaultTwoStepReportFlow,
                        {
                            analyticsContext = a1.analyticsSource,
                            onCloseProps = {hasPreviousSteps = false, onAbandon = v2},
                            onSubmitProps = {
                                hasNextSteps = false,
                                onSubmit = useCallback(
                                    function(a1_2, a2)
                                        -- Line: 126
                                        -- upvalues: u56 (upval), a1 (val), buildReport (upval), u2 (val)
                                        -- upvalues: Players (upval), logger (upval)
                                        -- types: a1_2: string, a2: string
                                        local assetId = if not (a1_2 == u56[1].value) then
                                            a1.audio.thumbnailAssetId
                                        else
                                            a1.audio.assetId

                                        if assetId then
                                            local v1
                                            local u28 = buildReport({
                                                userId = u2,
                                                comment = a2,
                                                assetId = assetId,
                                                abuseVector = if not v1 then "image" else "audio",
                                                variant = a1.analyticsSource,
                                            })

                                            if u28 then
                                                local LocalPlayer = Players.LocalPlayer

                                                if LocalPlayer then
                                                    local success, err = pcall(function()
                                                        -- Line: 142
                                                        -- upvalues: Players (upval), LocalPlayer (val), u28 (val)
                                                        Players:ReportAbuseV3(LocalPlayer, u28)
                                                    end)

                                                    if not success then
                                                        logger:warning((("Failed to submit abuse report for asset %*: %*"):format(assetId, err)))
                                                    else
                                                        logger:info((("Abuse report sent for asset [%*] with reason [%*] and comment [%*]"):format(assetId, a1_2, a2)))
                                                    end
                                                end
                                            end
                                        end

                                        return true
                                    end,
                                    {
                                        a1.analyticsSource,
                                        a1.audio.assetId,
                                        a1.audio.thumbnailAssetId,
                                        u2,
                                    }
                                ),
                            },
                            onComplete = v2,
                            reportCategories = u56,
                            reportCategoryDefaultKey = u56[1].value,
                            localizationKeys = {formTitle = "Feature.SongDetails.Action.ReportAudio"},
                        }
                    ),
                }
            ),
        }
    )
end)