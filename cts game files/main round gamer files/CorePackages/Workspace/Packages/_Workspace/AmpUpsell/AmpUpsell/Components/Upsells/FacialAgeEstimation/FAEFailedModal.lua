-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.FacialAgeEstimation.FAEFailedModal
-- Decompile time: 3.41 ms

local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local React = require(Parent.React)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local authButtonClick = (require(Parent.AuthAnalytics)).Events.authButtonClick

return function(a1)
    -- Line: 24
    -- upvalues: useScreenSize (val), useLocalization (val), React (val), authButtonClick (val), InteractiveAlert (val)
    -- upvalues: ButtonType (val)
    -- types: a1: table
    local onClose = a1.onClose
    local onRetry = a1.onRetry
    local sessionId = a1.sessionId
    local entryPointEventCtx = a1.entryPointEventCtx
    local v1 = useScreenSize()
    local v2 = useLocalization({
        title = "Amp.FAEUpsell.Modal.Failed.Title",
        bodyText = "Amp.FAEUpsell.Modal.Failed.Text",
        closeBtn = "Amp.FAEUpsell.Modal.Failed.ButtonClose",
        retryBtn = "Amp.FAEUpsell.Modal.Failed.ButtonRetry",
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
                        props = {
                            buttonType = ButtonType.Secondary,
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 39
                                    -- upvalues: authButtonClick (upval), entryPointEventCtx (val), sessionId (val)
                                    -- upvalues: onClose (val)
                                    authButtonClick(entryPointEventCtx, "faeFailedClose", sessionId)
                                    onClose()
                                end,
                                {onClose, sessionId, entryPointEventCtx}
                            ),
                            text = v2.closeBtn,
                        },
                    },
                    {
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 44
                                    -- upvalues: authButtonClick (upval), entryPointEventCtx (val), sessionId (val)
                                    -- upvalues: onRetry (val)
                                    authButtonClick(entryPointEventCtx, "faeFailedRetry", sessionId)
                                    onRetry()
                                end,
                                {onRetry, sessionId, entryPointEventCtx}
                            ),
                            text = v2.retryBtn,
                        },
                    },
                },
            },
        }
    )
end