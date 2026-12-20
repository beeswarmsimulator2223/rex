-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.ErrorScreen
-- Decompile time: 3.12 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local AnalyticsService = require(AmpUpsell.Analytics.AnalyticsService)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local sendButtonClickEvent = require(AmpUpsell.Analytics.sendButtonClickEvent)

local function selectScreenSize(a1) -- Line: 19
    return a1.ScreenSize
end

return function(a1)
    -- Line: 23
    -- upvalues: useLocalization (val), AnalyticsService (val), useSelector (val), selectScreenSize (val), React (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val), sendButtonClickEvent (val)
    -- types: a1: table
    local onRetry = a1.onRetry
    local onCancel = a1.onCancel
    local featureName = a1.featureName
    local v1 = useLocalization({
        title = "Amp.ErrorScreen.Title",
        bodyText = "Amp.ErrorScreen.BodyText",
        buttonRetry = "Amp.ErrorScreen.Retry",
        buttonCancel = "Amp.ErrorScreen.Cancel",
    })
    local analyticsService = if not a1.analyticsService then
        AnalyticsService.EventStream
    else
        a1.analyticsService

    return React.createElement(
        InteractiveAlert,
        {
            anchorPoint = Vector2.new(0.5, 0.5),
            position = UDim2.new(0.5, 0, 0.5, 0),
            screenSize = useSelector(selectScreenSize),
            title = v1.title,
            bodyText = v1.bodyText,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {
                            isDisabled = false,
                            onActivated = function()
                                -- Line: 48
                                -- upvalues: sendButtonClickEvent (upval), analyticsService (val), featureName (val)
                                -- upvalues: onCancel (val)
                                sendButtonClickEvent(analyticsService, "AmpErrorScreen", featureName, "Cancel")
                                onCancel()
                            end,
                            text = v1.buttonCancel,
                        },
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            isDisabled = false,
                            onActivated = function()
                                -- Line: 59
                                -- upvalues: sendButtonClickEvent (upval), analyticsService (val), featureName (val)
                                -- upvalues: onRetry (val)
                                sendButtonClickEvent(analyticsService, "AmpErrorScreen", featureName, "Retry")
                                onRetry()
                            end,
                            text = v1.buttonRetry,
                        },
                    },
                },
            },
        }
    )
end