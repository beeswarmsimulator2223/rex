-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Components.StudioCTAIcon
-- Decompile time: 6.48 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local UIBlox = require(Parent_2.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Localization = require(Parent_2.Localization)
local Promise = require(Parent_2.Promise)
local RobloxAppHooks = require(Parent_2.RobloxAppHooks)
local RoactUtils = require(Parent_2.RoactUtils)
local RoactServiceTags = require(Parent_2.RoactServiceTags)
local ControlState = UIBlox.Core.Control.Enum.ControlState
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local Image = require(Parent_2.Foundation).Image
local FFlagCoreUiMigrateUIBloxToFoundation = require(Parent_2.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local useLocalization = Localization.Hooks.useLocalization
local useRoactService = RobloxAppHooks.useRoactService
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local Constants = require(Parent.Constants)
local u69 = if not FFlagCoreUiMigrateUIBloxToFoundation then
    Images["icons/logo/studiologo"]
else
    "icons/logo/studiologo"
local EngineFeature = game:GetEngineFeature("WebViewRedesignEnabled")

return function(a1)
    -- Line: 48
    -- upvalues: useStyle (val), React (val), useRoactService (val), AppEventIngestService (val), useLocalization (val)
    -- upvalues: useEffectOnce (val), Constants (val), ControlState (val), Promise (val), TooltipOrientation (val)
    -- upvalues: CoreGui (val), EngineFeature (val), withTooltip (val), FFlagCoreUiMigrateUIBloxToFoundation (val)
    -- upvalues: Image (val), u69 (val), ImageSetLabel (val)
    -- types: a1: table
    local Theme = useStyle().Theme
    local v1, u11 = React.useState(false)
    local u14 = useRoactService(AppEventIngestService)
    local v2 = useLocalization({
        titleText = "CommonUI.Features.StudioCTA.Tooltip.Title",
        bodyText = "CommonUI.Features.StudioCTA.Tooltip.Body",
    })
    local u21 = React.useRef(nil)

    useEffectOnce(
        function() -- Line: 63; upvalues: u14 (val), Constants (upval)
            u14:setRBXEventStream(Constants.STUDIO_CTA_EVENT_CONTEXT, Constants.STUDIO_CTA_EVENT_NAME_MOUNT)
        end,
        {}
    )

    if a1.controlState == ControlState.Hover then
        if not u21.current then
            u21.current = (Promise.delay(0.4)):andThenCall(function() -- Line: 71; upvalues: u21 (val), u11 (val)
                u21.current = nil
                u11(true)
            end)
        end
    elseif a1.controlState ~= ControlState.Selected then
        if u21.current then
            u21.current:cancel()

            u21.current = nil
        end

        if v1 then
            u11(false)
        end
    elseif not u21.current then
        u21.current = (Promise.delay(0.4)):andThenCall(function() -- Line: 71; upvalues: u21 (val), u11 (val)
            u21.current = nil
            u11(true)
        end)
    end

    return (withTooltip(
        {headerText = v2.titleText, bodyText = v2.bodyText},
        {
            DisplayOrder = 10,
            preferredOrientation = TooltipOrientation.Top,
            guiTarget = CoreGui,
            active = if not EngineFeature then v1 else a1.showTooltip and v1,
        },
        function(a1)
            -- Line: 99
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), React (upval), Image (upval), u69 (upval)
            -- upvalues: Theme (ref), ImageSetLabel (upval)
            if FFlagCoreUiMigrateUIBloxToFoundation then
                return React.createElement(
                    Image,
                    {
                        Size = UDim2.fromScale(1, 1),
                        Image = u69,
                        ScaleType = Enum.ScaleType.Fit,
                        imageStyle = {Transparency = 0, Color3 = Theme.IconEmphasis.Color},
                        onAbsoluteSizeChanged = a1,
                        onAbsolutePositionChanged = a1,
                    }
                )
            end

            return React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    Image = u69,
                    ScaleType = Enum.ScaleType.Fit,
                    ImageColor3 = Theme.IconEmphasis.Color,
                    [React.Change.AbsoluteSize] = a1,
                    [React.Change.AbsolutePosition] = a1,
                }
            )
        end
    ))
end