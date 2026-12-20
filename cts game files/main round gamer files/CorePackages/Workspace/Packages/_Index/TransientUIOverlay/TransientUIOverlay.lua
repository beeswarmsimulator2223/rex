-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TransientUIOverlay.TransientUIOverlay
-- Decompile time: 2.07 ms

local GetTransientUIOverlayStore = require(script.Stores.GetTransientUIOverlayStore)
require(script.Types)

return {
    ["jest.config"] = script["jest.config"],
    GetTransientUIOverlayStore = GetTransientUIOverlayStore,
    OverlayScreen = require(script.OverlayScreen),
    displayDialog = function(a1) -- Line: 8; upvalues: GetTransientUIOverlayStore (val)
        GetTransientUIOverlayStore(false).displayDialog(a1)
    end,
    displaySnackbar = function(a1, a2) -- Line: 4; upvalues: GetTransientUIOverlayStore (val); types: a2: number
        GetTransientUIOverlayStore(false).displaySnackbar(a1, a2)
    end,
    clearDialog = function() -- Line: 16; upvalues: GetTransientUIOverlayStore (val)
        GetTransientUIOverlayStore(false).clearDialog()
    end,
    clearSnackbar = function() -- Line: 12; upvalues: GetTransientUIOverlayStore (val)
        GetTransientUIOverlayStore(false).clearSnackbar()
    end,
}