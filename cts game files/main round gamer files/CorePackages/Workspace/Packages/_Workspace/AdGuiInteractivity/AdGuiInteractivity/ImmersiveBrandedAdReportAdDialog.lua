-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.ImmersiveBrandedAdReportAdDialog
-- Decompile time: 19.72 ms

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local AdGuiInteractivity = script:FindFirstAncestor("AdGuiInteractivity")
local Parent = AdGuiInteractivity.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local LinkingProtocol = require(Parent.LinkingProtocol)
local Foundation = require(Parent.Foundation)
local ColorMode = Foundation.Enums.ColorMode
local Localization = require(Parent.Localization)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local Http = require(Parent.Http)
local RoactServices = require(Parent.RoactServices)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Screenshot = require(Parent.Screenshot)
local LoggingProtocol = require(Parent.LoggingProtocol)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AdsInteractivityTelemetry = require(AdGuiInteractivity.AdsInteractivityTelemetry)
local useRoactService = RobloxAppHooks.useRoactService
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Constants = UIBlox.App.Style.Constants
local DefaultTwoStepReportFlow = require(Parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local default = LinkingProtocol.LinkingProtocol.default
local default_2 = LoggingProtocol.default
local Url = Http.Url
local u85 = {{localizationKey = "CoreScripts.Ads.Label.InappropriateAd", value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"}}
local u90 = UrlBuilder.new({path = "illegal-content-reporting", base = Url.BASE_URL})
local u94 = UrlBuilder.new({path = "store/asset/{assetId}", base = Url.CREATOR_HUB_URL})
local u98 = UrlBuilder.new({path = "abuse-reporting/v1/abuse-report", base = Url.APIS_URL})
local u99 = {
    eventName = "ReportImmersiveBrandedAdTotalCounter",
    description = "This event is fired when the user initiates submitting an immersive branded ad abuse report (before success or failure is known).",
}
u99.backends = {LoggingProtocol.TelemetryBackends.Counter}
u99.lastUpdated = {26, 3, 11}
local u107 = {
    eventName = "ReportImmersiveBrandedAdSuccessCounter",
    description = "This event is fired when an immersive branded ad abuse report is successfully submitted to the server.",
}
u107.backends = {LoggingProtocol.TelemetryBackends.Counter}
u107.lastUpdated = {26, 3, 11}
local u115 = {
    eventName = "ReportImmersiveBrandedAdFailureCounter",
    description = "This event is fired when submitting an immersive branded ad abuse report fails.",
}
u115.backends = {LoggingProtocol.TelemetryBackends.Counter}
u115.lastUpdated = {26, 3, 11}
local u123 = {
    eventName = "ReportImmersiveBrandedAdHttpFaulreEvent",
    description = "This event is fired when the HTTP request to submit an immersive branded ad abuse report fails.",
}
u123.backends = {LoggingProtocol.TelemetryBackends.Points}
u123.throttlingPercentage = game:DefineFastInt("ReportImmersiveBrandedAdHttpFaulreEventThrottleHundredthsPercent", 0)
u123.lastUpdated = {26, 11, 3}

local function logReportImmersiveBrandedAdTotalCounter() -- Line: 93; upvalues: default_2 (val), u99 (val)
    default_2:logRobloxTelemetryCounter(u99)
end

local function logReportImmersiveBrandedAdSuccessCounter() -- Line: 97; upvalues: default_2 (val), u107 (val)
    default_2:logRobloxTelemetryCounter(u107)
end

local function logReportImmersiveBrandedAdFailureCounter(a1)
    -- Line: 101
    -- upvalues: default_2 (val), u115 (val)
    -- types: a1: string
    default_2:logRobloxTelemetryCounter(
        u115,
        1,
        {reason = a1}
    )
end

local function logReportImmersiveBrandedAdHttpFailureEvent(a1) -- Line: 107; upvalues: default_2 (val), u123 (val)
    local v1 = {}

    if type(a1) == "string" then
        v1.error = a1:sub(1, 500)
    elseif type(a1) == "table" then
        if a1.Body and type(a1.Body) == "string" then
            v1.body = a1.Body:sub(1, 500)
        end

        if a1.StatusCode and type(a1.StatusCode) == "number" then
            v1.statusCode = tostring(a1.StatusCode)
        end
    end

    default_2:logRobloxTelemetryEvent(u123, nil, v1)
end

local function sendImmersiveBrandedAdAbuseReport(a1, a2)
    -- Line: 132
    -- upvalues: HttpService (val), default_2 (val), u115 (val), u98 (val), u107 (val)
    -- upvalues: logReportImmersiveBrandedAdHttpFailureEvent (val)
    -- types: a2: table
    local u2 = {
        abuseVector = "ad_v2",
        targetType = "ad_v2",
        category = a2.reason,
        comment = a2.comment,
    }
    u2.custom = {SCREENSHOT_ID = a2.screenshotId, PLACE_ID = a2.placeId}
    u2.submitterId = a2.userId
    u2.targetIdStr = ("immersiveBrandedAd/%*"):format(a2.immersiveBrandedAdId)
    local success, err = pcall(function() -- Line: 146; upvalues: HttpService (upval), u2 (val)
        return HttpService:JSONEncode(u2)
    end)

    if not success then
        default_2:logRobloxTelemetryCounter(
            u115,
            1,
            {reason = "jsonEncode"}
        )
        return false
    end

    task.spawn(function()
        -- Line: 154
        -- upvalues: u98 (upval), a1 (val), err (val), default_2 (upval), u107 (upval), u115 (upval)
        -- upvalues: logReportImmersiveBrandedAdHttpFailureEvent (upval)
        (a1(
            u98(),
            "POST",
            {postBody = err}
        )):andThen(
            function(a1) -- Line: 156; upvalues: default_2 (upval), u107 (upval)
                default_2:logRobloxTelemetryCounter(u107)
            end,
            function(a1)
                -- Line: 158
                -- upvalues: default_2 (upval), u115 (upval), logReportImmersiveBrandedAdHttpFailureEvent (upval)
                default_2:logRobloxTelemetryCounter(
                    u115,
                    1,
                    {reason = "http"}
                )

                logReportImmersiveBrandedAdHttpFailureEvent(a1)
            end
        )
    end)

    return true
end

local function ImmersiveBrandedAdReportAdDialog(a1)
    -- Line: 172
    -- upvalues: useRoactService (val), RoactServiceTags (val), React (val), useLocalization (val), useAppPolicy (val)
    -- upvalues: u94 (val), UrlBuilder (val), u90 (val), default (val), AdsInteractivityTelemetry (val), View (val)
    -- upvalues: Button (val), ButtonVariant (val), InputSize (val), RunService (val), default_2 (val), u99 (val)
    -- upvalues: u115 (val), sendImmersiveBrandedAdAbuseReport (val), Screenshot (val), DefaultTwoStepReportFlow (val)
    -- upvalues: u85 (val)
    -- types: a1: table
    local immersiveBrandedAdId = a1.immersiveBrandedAdId
    local u5 = useRoactService(RoactServiceTags.RoactNetworking)
    local u9 = React.useRef(nil)
    local v1, u14 = React.useState(false)
    local u17 = useLocalization({LinkText = "CoreScripts.Ads.Label.IllegalContentReportingLink"})
    local v2 = useAppPolicy(function(a1) -- Line: 182
        return a1.getShowIllegalContentReportingUI()
    end)
    local useCallback = React.useCallback
    local v3 = {immersiveBrandedAdId, a1.onDismiss}
    local u27 = useCallback(
        function()
            -- Line: 186
            -- upvalues: u94 (upval), immersiveBrandedAdId (val), UrlBuilder (upval), u90 (upval), default (upval)
            -- upvalues: AdsInteractivityTelemetry (upval), a1 (val)
            local v1 = u94({assetId = immersiveBrandedAdId})
            local v2 = UrlBuilder.addQueryString(
                u90(),
                {contentURL = v1}
            )

            ;(default:openURL(v2)):catch(function(a1_2)
                -- Line: 192
                -- upvalues: AdsInteractivityTelemetry (upval), a1 (upval)
                AdsInteractivityTelemetry.logImmersiveBrandedAdLinkingFailedCounter("reportAd.eudsaIllegalContent")
                a1.onDismiss()
            end)
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {u27, u17.LinkText}
    local v5 = useCallback_2(
        function()
            -- Line: 198
            -- upvalues: React (upval), View (upval), Button (upval), u17 (val), ButtonVariant (upval), u27 (val)
            -- upvalues: InputSize (upval)
            return React.createElement(
                View,
                {tag = "col margin-x-medium padding-top-medium size-full-0 auto-y"},
                {
                    linkButton = React.createElement(
                        Button,
                        {
                            icon = "icons/navigation/externallink",
                            text = u17.LinkText,
                            variant = ButtonVariant.Link,
                            onActivated = u27,
                            size = InputSize.Small,
                        }
                    ),
                }
            )
        end,
        v4
    )
    local v6 = {immersiveBrandedAdId, u5}
    v3 = React.useCallback(
        function(a1, a2)
            -- Line: 212
            -- upvalues: RunService (upval), default_2 (upval), u99 (upval), u115 (upval), u9 (val)
            -- upvalues: sendImmersiveBrandedAdAbuseReport (upval), u5 (val), immersiveBrandedAdId (val)
            if not RunService:IsStudio()
                and not _G.__TESTEZ_RUNNING_TEST__
                and not _G.__TEST_SUITE_PACKAGE__ then
                default_2:logRobloxTelemetryCounter(u99)

                local LocalPlayer = game:GetService("Players").LocalPlayer

                if not LocalPlayer then
                    default_2:logRobloxTelemetryCounter(
                        u115,
                        1,
                        {reason = "noPlayer"}
                    )
                    return false
                end

                if u9.current then
                    return (sendImmersiveBrandedAdAbuseReport(
                        u5,
                        {
                            reason = a1,
                            comment = a2,
                            immersiveBrandedAdId = immersiveBrandedAdId,
                            screenshotId = u9.current,
                            userId = LocalPlayer.UserId,
                            placeId = game.PlaceId,
                        }
                    ))
                end

                default_2:logRobloxTelemetryCounter(
                    u115,
                    1,
                    {reason = "noScreenshot"}
                )

                return false
            end

            return true
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 241; upvalues: RunService (upval), Screenshot (upval), u9 (val), u14 (val)
            if not RunService:IsStudio()
                and not _G.__TESTEZ_RUNNING_TEST__
                and not _G.__TEST_SUITE_PACKAGE__ then
                Screenshot.ScreenshotManager:TakeScreenshotWithCallback(
                    function(a1) -- Line: 244; upvalues: u9 (upval)
                        u9.current = a1
                    end,
                    nil
                )
            end

            task.defer(function() -- Line: 250; upvalues: u14 (upval)
                u14(true)
            end)
        end,
        {}
    )

    if not v1 then
        return nil
    end

    return React.createElement(
        React.Fragment,
        {},
        {
            modal = React.createElement(
                "TextButton",
                {
                    Text = "",
                    BackgroundTransparency = 1,
                    Modal = true,
                    Size = UDim2.new(0, 0, 0, 0),
                }
            ),
            abuseReportFlow = React.createElement(
                DefaultTwoStepReportFlow,
                {
                    analyticsContext = "Ad",
                    isReportCategoryReadonly = true,
                    onCloseProps = {hasPreviousSteps = false, onAbandon = a1.onDismiss},
                    onSubmitProps = {hasNextSteps = false, onSubmit = v3},
                    onComplete = a1.onDismiss,
                    reportCategories = u85,
                    reportCategoryDefaultKey = u85[1].value,
                    localizationKeys = {
                        formTitle = "CoreScripts.Ads.Label.ReportAd",
                        completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
                        completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete",
                    },
                    footerContent = if not v2 then nil else v5,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 291
    -- upvalues: React (val), RoactServices (val), RoactServiceTags (val), Http (val), HttpService (val)
    -- upvalues: UniversalAppPolicy (val), AppStyleProvider (val), ColorMode (val), Constants (val)
    -- upvalues: ImmersiveBrandedAdReportAdDialog (val)
    -- types: a1: table
    local createElement = React.createElement
    local ServiceProvider = RoactServices.RoactServices.ServiceProvider
    local v1 = {}
    local v2 = {}
    v2[RoactServiceTags.RoactNetworking] = (Http.NetworkLayers.requestInternalWrapper(HttpService))
    v1.services = v2

    return createElement(
        ServiceProvider,
        v1,
        {
            policyProvider = React.createElement(
                UniversalAppPolicy.RoactAppPolicy.Provider,
                {policy = {UniversalAppPolicy.AppFeaturePolicies}},
                {
                    appStyleProvider = React.createElement(
                        AppStyleProvider,
                        {
                            style = {
                                themeName = ColorMode.Dark,
                                fontName = Constants.FontName.Gotham,
                            },
                        },
                        {
                            resizeFrame = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Size = UDim2.fromScale(1, 0.6),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                },
                                {
                                    reportAdDialog = React.createElement(ImmersiveBrandedAdReportAdDialog, a1),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end