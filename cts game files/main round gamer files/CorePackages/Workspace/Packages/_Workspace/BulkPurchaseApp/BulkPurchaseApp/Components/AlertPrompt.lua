-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.AlertPrompt
-- Decompile time: 1.21 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local InteractiveAlert = require(Parent.UIBlox).App.Dialog.Alert.InteractiveAlert
local useScreenSize = require(Parent.EconomyCommonCoreScriptHooks).useScreenSize
local useCloseOnEscapeEffect = require(BulkPurchaseApp.Hooks.useCloseOnEscapeEffect)
local FFlagBulkPurchaseCloseOnEscape = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseCloseOnEscape)
local Scrim = require(script.Parent.Scrim)

return function(a1)
    -- Line: 22
    -- upvalues: FFlagBulkPurchaseCloseOnEscape (val), useCloseOnEscapeEffect (val), useScreenSize (val), React (val)
    -- upvalues: Scrim (val), InteractiveAlert (val)
    -- types: a1: table
    if FFlagBulkPurchaseCloseOnEscape then
        useCloseOnEscapeEffect("BulkPurchaseCloseAlertPrompt", a1.onDismiss)
    end

    return React.createElement(
        Scrim,
        {},
        React.createElement(
            InteractiveAlert,
            {
                title = a1.title,
                bodyText = a1.bodyText,
                buttonStackInfo = {
                    buttons = {
                        {
                            isDefaultChild = true,
                            props = {onActivated = a1.onDismiss, text = a1.dismissCTA},
                        },
                    },
                },
                position = UDim2.fromScale(0.5, 0.5),
                screenSize = useScreenSize(),
                middleContent = a1.middleContent,
            }
        )
    )
end