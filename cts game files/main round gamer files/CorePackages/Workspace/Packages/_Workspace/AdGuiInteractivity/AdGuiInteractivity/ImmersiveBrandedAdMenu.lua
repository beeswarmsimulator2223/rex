-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.ImmersiveBrandedAdMenu
-- Decompile time: 5.58 ms

local GuiService = game:GetService("GuiService")
local AdGuiInteractivity = script:FindFirstAncestor("AdGuiInteractivity")
local Parent = AdGuiInteractivity.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local ImmersiveBrandedAdWhyThisAdDialog = require(AdGuiInteractivity.ImmersiveBrandedAdWhyThisAdDialog)
local ImmersiveBrandedAdReportAdDialog = require(AdGuiInteractivity.ImmersiveBrandedAdReportAdDialog)
local AdsInteractivityTelemetry = require(AdGuiInteractivity.AdsInteractivityTelemetry)
local Menu = Foundation.Menu
local InputSize = Foundation.Enums.InputSize
local PopoverSide = Foundation.Enums.PopoverSide
local useLocalization = Localization.Hooks.useLocalization
local useMeasurableRef = Foundation.Hooks.useMeasurableRef

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), React (val), useMeasurableRef (val), GuiService (val)
    -- upvalues: AdsInteractivityTelemetry (val), ImmersiveBrandedAdWhyThisAdDialog (val)
    -- upvalues: ImmersiveBrandedAdReportAdDialog (val), Menu (val), InputSize (val), PopoverSide (val)
    -- types: a1: table
    local screenPosition = a1.screenPosition
    local u4 = useLocalization({WhyThisAdText = "CoreScripts.Ads.Label.WhyThisAd", ReportAdText = "CoreScripts.Ads.Label.ReportAd"})
    local v1, u9 = React.useState(nil)
    local v2 = useMeasurableRef(screenPosition)
    local useEffect = React.useEffect
    local v3 = {a1.onDismiss}

    useEffect(
        function() -- Line: 44; upvalues: GuiService (upval), a1 (val)
            local u5 = GuiService.MenuOpened:Connect(function() -- Line: 45; upvalues: a1 (upval)
                a1.onDismiss()
            end)
            return function() -- Line: 49; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v3
    )

    local useMemo = React.useMemo
    v3 = {u4.WhyThisAdText, u4.ReportAdText}
    local v4 = useMemo(
        function() -- Line: 54; upvalues: u4 (val)
            return {
                {id = "whyThisAd", icon = "icons/actions/info_small", text = u4.WhyThisAdText},
                {id = "reportAd", icon = "icons/actions/feedback", text = u4.ReportAdText},
            }
        end,
        v3
    )
    local v5 = React.useCallback(
        function(a1) -- Line: 69; upvalues: AdsInteractivityTelemetry (upval), u9 (val); types: a1: string
            if a1 == "whyThisAd" then
                AdsInteractivityTelemetry.logImmersiveBrandedAdButtonClickCounter("whyThisAd")
                u9("whyThisAd")

                return
            end

            if a1 == "reportAd" then
                AdsInteractivityTelemetry.logImmersiveBrandedAdButtonClickCounter("reportAd")
                u9("reportAd")
            end
        end,
        {}
    )

    if v1 == "whyThisAd" then
        return React.createElement(
            ImmersiveBrandedAdWhyThisAdDialog,
            {advertiserName = a1.advertiserName, onDismiss = a1.onDismiss}
        )
    end

    if v1 == "reportAd" then
        return React.createElement(
            ImmersiveBrandedAdReportAdDialog,
            {immersiveBrandedAdId = a1.immersiveBrandedAdId, onDismiss = a1.onDismiss}
        )
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            menu = React.createElement(
                Menu,
                {
                    isOpen = true,
                    items = v4,
                    size = InputSize.Small,
                    side = PopoverSide.Right,
                    onActivated = v5,
                    onPressedOutside = a1.onDismiss,
                    anchorRef = v2,
                }
            ),
            modal = React.createElement(
                "TextButton",
                {
                    Text = "",
                    BackgroundTransparency = 1,
                    Modal = true,
                    Size = UDim2.new(0, 0, 0, 0),
                }
            ),
        }
    )
end