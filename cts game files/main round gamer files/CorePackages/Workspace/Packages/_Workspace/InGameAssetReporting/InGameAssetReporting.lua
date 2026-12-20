-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting
-- Decompile time: 12.70 ms

local Parent = script.Parent
local CoreGui = game:GetService("CoreGui")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local FFlagHighlightModePreciseSelectionEnabled = (require(Parent.SharedFlags)).FFlagHighlightModePreciseSelectionEnabled
local MessageBusService = game:GetService("MessageBusService")
local MessageId = MessageBusService:GetMessageId("CaptureMode", "sceneSelectionExitReason")
local SceneAnalysis = require(script.Analysis.SceneAnalysis)
local InGameAssetReportMode = require(script.InGameAssetReportUI.Components.InGameAssetReportMode)
local InGameAssetReportModePreciseSelection = require(script.InGameAssetReportUI.Components.PreciseSelection.InGameAssetReportModePreciseSelection)
local getHighlightModeVariant = require(script.Utility.getHighlightModeVariant)
local HighlightModeVariants = require(script.InGameAssetReportUI.Resources.Constants).HighlightModeVariants
local u90 = {
    [HighlightModeVariants.Default] = InGameAssetReportMode,
    [HighlightModeVariants.NoPreview] = InGameAssetReportModePreciseSelection,
}

return {
    interpretAnnotation = SceneAnalysis.interpretAnnotation,
    extractItemsFromInterpretations = SceneAnalysis.extractItemsFromInterpretations,
    __setRandomGenerator = SceneAnalysis.__setRandomGenerator,
    initialize = function()
        -- Line: 41
        -- upvalues: InGameAssetReportMode (val), FFlagHighlightModePreciseSelectionEnabled (val)
        -- upvalues: getHighlightModeVariant (val), HighlightModeVariants (val), u90 (val), React (val)
        -- upvalues: LayerCollectorProvider (val), FoundationProvider (val), Roact (val), LocalizationProvider (val)
        -- upvalues: Localization (val), LocalizationService (val), StyleProviderWithDefaultTheme (val)
        -- upvalues: MessageBusService (val), MessageId (val), ExperienceStateCaptureService (val), CoreGui (val)
        local v1 = InGameAssetReportMode

        if FFlagHighlightModePreciseSelectionEnabled then
            local v2 = getHighlightModeVariant()

            if v2 ~= HighlightModeVariants.Default and u90[v2] ~= nil then
                local ExperienceStateCaptureService_2 = game:GetService("ExperienceStateCaptureService")
                ExperienceStateCaptureService_2.SelectionMode = Enum.ExperienceStateCaptureSelectionMode.SafetyHighlightMode
                v1 = u90[v2]
            end
        end

        local v3 = React.createElement(
            "ScreenGui",
            {
                IgnoreGuiInset = true,
                OnTopOfCoreBlur = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            },
            {
                LayerCollectorProvider = React.createElement(
                    LayerCollectorProvider,
                    {},
                    {
                        FoundationProvider = React.createElement(
                            FoundationProvider,
                            {colorMode = "Dark"},
                            {
                                LocalizationProvider = Roact.createElement(
                                    LocalizationProvider,
                                    {
                                        localization = Localization.new(LocalizationService.RobloxLocaleId),
                                    },
                                    {
                                        StyleProvider = React.createElement(
                                            StyleProviderWithDefaultTheme,
                                            {withDarkTheme = true},
                                            {
                                                InGameAssetReportUI = Roact.createElement(
                                                    v1,
                                                    {
                                                        backAction = function()
                                                            -- Line: 72
                                                            -- upvalues: MessageBusService (upval), MessageId (upval)
                                                            -- upvalues: ExperienceStateCaptureService (upval)
                                                            MessageBusService:Publish(
                                                                MessageId,
                                                                {reason = "back"}
                                                            )

                                                            ExperienceStateCaptureService:ToggleCaptureMode()
                                                        end,
                                                        onReportComplete = function()
                                                            -- Line: 76
                                                            -- upvalues: MessageBusService (upval), MessageId (upval)
                                                            -- upvalues: ExperienceStateCaptureService (upval)
                                                            MessageBusService:Publish(
                                                                MessageId,
                                                                {reason = "submit"}
                                                            )

                                                            ExperienceStateCaptureService:ToggleCaptureMode()
                                                        end,
                                                        getIsSmallPortraitMode = function(a1) -- Line: 80
                                                            local v1 = false

                                                            if a1.X < a1.Y then
                                                                v1 = a1.X < 800
                                                            end

                                                            return v1
                                                        end,
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )

        if game:GetEngineFeature("ExperienceStateCaptureHiddenSelection") then
            ExperienceStateCaptureService.HiddenSelectionEnabled = true
        end

        Roact.mount(v3, CoreGui, "InGameAssetReportMode")
    end,
    getHighlightModeVariant = getHighlightModeVariant,
    HighlightModeVariants = HighlightModeVariants,
    ["jest.config"] = script["jest.config"],
}