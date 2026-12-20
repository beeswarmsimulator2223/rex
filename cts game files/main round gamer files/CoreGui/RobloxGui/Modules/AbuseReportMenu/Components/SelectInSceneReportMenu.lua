-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.SelectInSceneReportMenu
-- Decompile time: 5.27 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local useStyle = UIBlox.Core.Style.useStyle
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Cryo = require(CorePackages.Packages.Cryo)
local HighlightModeVariants = require(CorePackages.Workspace.Packages.InGameAssetReporting).HighlightModeVariants
local u66 = nil

if require(CorePackages.Workspace.Packages.SharedFlags).FFlagHighlightModePreciseSelectionEnabled then
    local LocalizationService = game:GetService("LocalizationService")
    u66 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
end

local function u67(a1, a2)
    -- Line: 30
    -- upvalues: RobloxTranslator (val), HighlightModeVariants (val), u66 (ref), Cryo (val), React (val)
    -- upvalues: StyledTextLabel (val)
    local v1 = {
        RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription1"),
        RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription2"),
        (RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription3")),
    }

    if a1 ~= HighlightModeVariants.Default then
        v1 = {
            u66:Format("Feature.ReportAbuse.Label.SelectInSceneDescriptionPrecise1"),
            RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription2"),
            (RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription3")),
        }
    end

    local v2 = Cryo.List.map(
        v1,
        function(a1, a2_2) -- Line: 45; upvalues: React (upval), StyledTextLabel (upval), a2 (val)
            return React.createElement(
                StyledTextLabel,
                {
                    text = "• " .. a1,
                    fontStyle = a2.Font.Body,
                    colorStyle = a2.Theme.TextEmphasis,
                    layoutOrder = a2_2,
                    automaticSize = Enum.AutomaticSize.XY,
                }
            )
        end
    )
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 30),
            }
        ),
    }

    for i, v in ipairs(v2) do
        v3["Subheading" .. i] = v
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Position = UDim2.new(0.5, 0, 0, 0),
            AnchorPoint = Vector2.new(0.5, 0),
        },
        v3
    )
end

return function(a1)
    -- Line: 73
    -- upvalues: useStyle (val), React (val), StyledTextLabel (val), RobloxTranslator (val), u67 (val), Button (val)
    -- upvalues: ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local v1 = useStyle()
    local createElement = React.createElement
    local v2 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 30),
            }
        ),
        Padding = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 15)}
        ),
        Title = React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 0,
                text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Heading.ReportUsingSelectInScene"),
                fontStyle = v1.Font.Header1,
                colorStyle = v1.Theme.TextEmphasis,
                automaticSize = Enum.AutomaticSize.XY,
            }
        ),
    }
    local v4 = if not a1.variant then
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                Position = UDim2.new(0.5, 0, 0, 0),
                AnchorPoint = Vector2.new(0.5, 0),
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 30),
                    }
                ),
                Subheading1 = React.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 0,
                        text = "• "
                            .. RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription1"),
                        fontStyle = v1.Font.Body,
                        colorStyle = v1.Theme.TextEmphasis,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                ),
                Subheading2 = React.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 1,
                        text = "• "
                            .. RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription2"),
                        fontStyle = v1.Font.Body,
                        colorStyle = v1.Theme.TextEmphasis,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                ),
                Subheading3 = React.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 2,
                        text = "• "
                            .. RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectInSceneDescription3"),
                        fontStyle = v1.Font.Body,
                        colorStyle = v1.Theme.TextEmphasis,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                ),
            }
        )
    else
        u67(a1.variant, v1)
    v3.SubheadingFrame = v4
    v3.EnterSelectInSceneButton = React.createElement(
        Button,
        {
            layoutOrder = 2,
            fitContent = true,
            text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.EnterSceneReporting"),
            buttonType = ButtonType.PrimarySystem,
            standardSize = StandardButtonSize.Small,
            position = UDim2.new(0.5, 0, 0, 0),
            anchorPoint = Vector2.new(0.5, 0),
            onActivated = function() -- Line: 144; upvalues: a1 (val)
                local SafetyService = game:GetService("SafetyService")
                local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")

                if game:GetEngineFeature("ExperienceStateCaptureIsInBackground") then
                    local u15 = nil
                    u15 = ((ExperienceStateCaptureService:GetPropertyChangedSignal("IsInBackground")):Connect(function()
                        -- Line: 151
                        -- upvalues: u15 (ref), ExperienceStateCaptureService (val), a1 (upval)
                        if not u15.Connected then
                            return
                        end

                        if not ExperienceStateCaptureService.IsInBackground then
                            a1.hideReportTab()
                            u15:Disconnect()
                        end
                    end))
                end

                SafetyService.IsCaptureModeForReport = true
                ExperienceStateCaptureService:ToggleCaptureMode()
            end,
        }
    )

    return createElement("Frame", v2, v3)
end