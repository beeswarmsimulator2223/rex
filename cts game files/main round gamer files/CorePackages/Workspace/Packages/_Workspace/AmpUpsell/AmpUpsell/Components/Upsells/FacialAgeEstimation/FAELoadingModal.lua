-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.FacialAgeEstimation.FAELoadingModal
-- Decompile time: 3.55 ms

local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local React = require(Parent.React)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local authButtonClick = (require(Parent.AuthAnalytics)).Events.authButtonClick

return function(a1)
    -- Line: 27
    -- upvalues: useScreenSize (val), useLocalization (val), React (val), authButtonClick (val), Loading (val)
    -- upvalues: IconSize (val), InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local onCancel = a1.onCancel
    local sessionId = a1.sessionId
    local entryPointEventCtx = a1.entryPointEventCtx
    local v1 = useScreenSize()
    local v2 = useLocalization({
        title = "Amp.FAEUpsell.Modal.Loading.Title",
        bodyText = "Amp.FAEUpsell.Modal.Loading.Text",
        cancelBtn = "Amp.FAEUpsell.Modal.Loading.ButtonCancel",
    })

    return React.createElement(
        InteractiveAlert,
        {
            screenSize = v1,
            title = v2.title,
            bodyText = v2.bodyText,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 40
                                    -- upvalues: authButtonClick (upval), entryPointEventCtx (val), sessionId (val)
                                    -- upvalues: onCancel (val)
                                    authButtonClick(entryPointEventCtx, "faeLoadingCancel", sessionId)
                                    onCancel()
                                end,
                                {onCancel, sessionId, entryPointEventCtx}
                            ),
                            text = v2.cancelBtn,
                        },
                    },
                },
            },
            middleContent = React.useCallback(
                function() -- Line: 45; upvalues: React (upval), Loading (upval), IconSize (upval)
                    return React.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 80)},
                        {
                            Spinner = React.createElement(
                                Loading,
                                {
                                    size = IconSize.Medium,
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                }
                            ),
                        }
                    )
                end,
                {}
            ),
        }
    )
end