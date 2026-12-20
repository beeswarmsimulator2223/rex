-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Components.DSAReportLink
-- Decompile time: 6.96 ms

local DsaIllegalContentReporting = script:FindFirstAncestor("DsaIllegalContentReporting")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local Constants = require(DsaIllegalContentReporting.Utility.Constants)
local Parent = DsaIllegalContentReporting.Parent
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local StyleProviderWithDefaultTheme = require(Parent.Style).StyleProviderWithDefaultTheme
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local isInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local LinkButton = UIBlox.App.Button.LinkButton
local useStyle = UIBlox.Core.Style.useStyle

function DSAReportLink()
    -- Line: 26
    -- upvalues: useStyle (val), usePreferredInput (val), Responsive (val), isInExperienceUIVREnabled (val)
    -- upvalues: useLocalization (val), React (val), StyledTextLabel (val), LinkButton (val), HttpService (val)
    -- upvalues: Constants (val), GuiService (val)
    local v1 = useStyle()
    local v2 = usePreferredInput() == Responsive.Input.Directional
    local v3 = false

    if isInExperienceUIVREnabled then
        v3 = Responsive.useIsSpatial()
    end

    local v4 = useLocalization({
        reportLinkText = "Feature.ReportAbuse.DSAIllegal.ReportLink",
        readonlyLinkText = "Feature.DynamicUI.Translation.Reporting.IllegalContentEUBody",
    })

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 16)}
            ),
            Divider = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = 0,
                    BackgroundColor3 = v1.Theme.Divider.Color,
                    BackgroundTransparency = v1.Theme.Divider.Transparency,
                    Size = UDim2.new(1, 0, 0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    AnchorPoint = Vector2.new(0, 1),
                }
            ),
            Link = if not v2 and not (if not isInExperienceUIVREnabled then false else v3) then
                React.createElement(
                    LinkButton,
                    {
                        layoutOrder = 2,
                        fontStyle = if not v2 then "Footer" else "CaptionBody",
                        size = UDim2.new(0, 100, 0, 20),
                        text = v4.reportLinkText,
                        onActivated = function() -- Line: 59; upvalues: HttpService (upval), Constants (upval), GuiService (upval)
                            local v1 = HttpService:JSONEncode({
                                visible = true,
                                title = Constants.HELP_PAGE_TITLE,
                                url = Constants.DSA_REPORT_LINK,
                            })
                            GuiService:BroadcastNotification(v1, 20)
                        end,
                    }
                )
            else
                React.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 2,
                        lineHeight = 1,
                        fluidSizing = true,
                        richText = false,
                        size = UDim2.new(0, 500, 0, 60),
                        text = v4.readonlyLinkText,
                        textXAlignment = Enum.TextXAlignment.Center,
                        textYAlignment = Enum.TextYAlignment.Center,
                        fontStyle = v1.Font.Body,
                        colorStyle = v1.Theme.TextEmphasis,
                    }
                ),
        }
    )
end

function WrapperContainer() -- Line: 95; upvalues: React (val), StyleProviderWithDefaultTheme (val)
    return React.createElement(
        StyleProviderWithDefaultTheme,
        {withDarkTheme = true},
        {Button = React.createElement(DSAReportLink)}
    )
end

return WrapperContainer