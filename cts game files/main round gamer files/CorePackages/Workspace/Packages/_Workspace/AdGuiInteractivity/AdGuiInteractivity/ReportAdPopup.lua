-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.ReportAdPopup
-- Decompile time: 11.48 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local AdsDisplayOrder = require(Parent_2.AdsDisplayOrder)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local LocalizationService = game:GetService("LocalizationService")
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local DefaultTwoStepReportFlow = require(Parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local Players = game:GetService("Players")
local ScreenshotManager = require(Parent.Screenshot).ScreenshotManager
local HttpService = game:GetService("HttpService")
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local ReportAdFooter = require(Parent_2.ReportAdFooter)
local Flags = require(script.Parent.Flags)
local u66 = Flags.GetEnableHideReportAdModalDuringScreenshot()
local AdsInteractivityTelemetry = require(Parent_2.AdsInteractivityTelemetry)
local u70 = {{localizationKey = "CoreScripts.Ads.Label.InappropriateAd", value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"}}

function buildReport(a1, a2, a3, a4, a5)
    -- Line: 54
    -- upvalues: HttpService (val)
    -- types: a1: number, a2: string, a3: string, a4: string, a5: string
    return HttpService:JSONEncode({
        tags = {
            ENTRY_POINT = {valueList = {{data = "in-experience"}}},
            SUBMITTER_USER_ID = {valueList = {{data = tostring(a1)}}},
            REPORTED_ABUSE_CATEGORY = {valueList = {{data = a3}}},
            PLACE_ID = {valueList = {{data = tostring(game.PlaceId)}}},
            REPORTER_COMMENT = {valueList = {{data = a4}}},
            REPORTED_ABUSE_VECTOR = {valueList = {{data = "ad"}}},
            SCREENSHOT_ID = {valueList = {{data = a2}}},
            IDENTIFIED_ADS = {valueList = {{data = a5}}},
        },
    })
end

function ReportAdPopup(a1)
    -- Line: 109
    -- upvalues: HttpService (val), getAppFeaturePolicies (val), default (val), LoggingProtocol (val), Flags (val)
    -- upvalues: React (val), u66 (val), ScreenshotManager (val), Players (val), AdsInteractivityTelemetry (val)
    -- upvalues: Roact (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: AppStyleProvider (val), DefaultTwoStepReportFlow (val), u70 (val), ReportAdFooter (val)
    -- upvalues: AdsDisplayOrder (val)
    -- types: a1: table
    local u1 = ""
    local u2 = {}
    u2[1] = table.clone(a1.adInfo)
    local u10 = HttpService:JSONEncode(u2)
    local u11 = true
    local v1 = getAppFeaturePolicies()

    if v1 == nil then
        default:logRobloxTelemetryEvent(
            {
                eventName = "UniversalAppPolicyCallFailed",
                description = "Call to UniversalAppPolicy (GUAC) failed in Report Ad popup",
                backends = {LoggingProtocol.TelemetryBackends.Points},
                throttlingPercentage = Flags.GetFIntUniversalAppPolicyFailureTelemetryThrottleHundredthsPercent(),
                lastUpdated = {24, 8, 22},
            },
            nil,
            {
                assetId = u2[1].assetId,
                encryptedAdTrackingData = u2[1].encryptedAdTrackingData,
                encryptionMetadata = u2[1].encryptionMetadata,
            }
        )
    else
        local v2 = v1.getShowIllegalContentReportingUI()
        local v3 = false

        if v2 ~= nil then
            v3 = v2
        end

        u11 = v3
    end

    return (Roact.createElement(
        "ScreenGui",
        {
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            AutoLocalize = false,
            DisplayOrder = AdsDisplayOrder.Modal,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            Enabled = a1.showReportAdPopup,
        },
        (Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 0, 0),
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.new(1, 0, 1, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            {
                Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.new(0.8, 0, 0.6, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        (Roact.createElement(
                            LocalizationProvider,
                            {
                                localization = Localization.new(LocalizationService.RobloxLocaleId),
                            },
                            {
                                Roact.createElement(
                                    "UIPadding",
                                    {PaddingBottom = UDim.new(0, 20)}
                                ),
                                (Roact.createElement(
                                    AppStyleProvider,
                                    {style = {themeName = "Dark", fontName = "Gotham"}},
                                    {
                                        AbuseReportFlow = Roact.createElement(
                                            DefaultTwoStepReportFlow,
                                            {
                                                analyticsContext = "Ad",
                                                isReportCategoryReadonly = true,
                                                onCloseProps = {
                                                    hasPreviousSteps = false,
                                                    onAbandon = function()
                                                        -- Line: 175
                                                        -- upvalues: AdsInteractivityTelemetry (upval), a1 (val)
                                                        AdsInteractivityTelemetry.logReportAdEvent("close")
                                                        a1.onClose()
                                                    end,
                                                },
                                                onSubmitProps = {hasNextSteps = false, onSubmit = React.useCallback(
                                                    function(a1_2, a2)
                                                        -- Line: 139
                                                        -- upvalues: u66 (upval), a1 (val), ScreenshotManager (upval)
                                                        -- upvalues: Players (upval), u1 (ref), u10 (val)
                                                        -- upvalues: AdsInteractivityTelemetry (upval)
                                                        if u66 then
                                                            a1.onClose()
                                                        end

                                                        ScreenshotManager:TakeScreenshotWithCallback(
                                                            function(a1)
                                                                -- Line: 143
                                                                -- upvalues: Players (upval), u1 (upval), a1_2 (val)
                                                                -- upvalues: a2 (val), u10 (upval)
                                                                -- upvalues: AdsInteractivityTelemetry (upval)
                                                                local LocalPlayer = Players.LocalPlayer

                                                                if LocalPlayer ~= nil then
                                                                    u1 = buildReport(LocalPlayer.UserId, a1, a1_2, a2, u10)
                                                                    Players:ReportAbuseV3(LocalPlayer, u1)
                                                                    AdsInteractivityTelemetry.logReportAdEvent("submit")
                                                                end
                                                            end,
                                                            nil
                                                        )

                                                        if u66 and a1.onOpen then
                                                            a1.onOpen()
                                                        end

                                                        return true
                                                    end,
                                                    {}
                                                )},
                                                onComplete = a1.onClose,
                                                reportCategories = u70,
                                                reportCategoryDefaultKey = u70[1].value,
                                                localizationKeys = {formTitle = "CoreScripts.Ads.Label.ReportAd", completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou", completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete"},
                                                scaleDialog = {X = 0.8, Y = 1},
                                                footerContent = function()
                                                    -- Line: 198
                                                    -- upvalues: u11 (ref), Roact (upval), ReportAdFooter (upval)
                                                    -- upvalues: u2 (val)
                                                    if u11 then
                                                        return Roact.createElement(
                                                            ReportAdFooter,
                                                            {assetId = u2[1].assetId}
                                                        )
                                                    end

                                                    return nil
                                                end,
                                            }
                                        ),
                                    }
                                )),
                            }
                        )),
                    }
                ),
            }
        ))
    ))
end

return ReportAdPopup