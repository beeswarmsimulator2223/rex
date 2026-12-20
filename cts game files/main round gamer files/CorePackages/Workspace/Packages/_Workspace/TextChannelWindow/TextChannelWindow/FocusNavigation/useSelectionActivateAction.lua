-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.FocusNavigation.useSelectionActivateAction
-- Decompile time: 1.27 ms

local useCoreActionBind = require(script.Parent.useCoreActionBind)
local SelectionInputs = require(script.Parent.SelectionInputs)

return function(a1) -- Line: 22; upvalues: useCoreActionBind (val), SelectionInputs (val); types: a1: table
    useCoreActionBind({
        enabled = a1.enabled,
        active = a1.active,
        actionNamePrefix = a1.actionNamePrefix,
        inputs = SelectionInputs.Activate,
        onAction = a1.onAction,
        shouldBind = a1.shouldBind,
        rebindSignal = a1.rebindSignal,
        contextActionService = a1.contextActionService,
    })
end