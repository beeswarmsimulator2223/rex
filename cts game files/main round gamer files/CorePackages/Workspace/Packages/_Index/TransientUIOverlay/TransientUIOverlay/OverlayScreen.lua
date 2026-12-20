-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TransientUIOverlay.TransientUIOverlay.OverlayScreen
-- Decompile time: 5.92 ms

local TransientUIOverlay = script:FindFirstAncestor("TransientUIOverlay")
local Parent = TransientUIOverlay.Parent

require(Parent.Foundation)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetTransientUIOverlayStore = require(TransientUIOverlay.Stores.GetTransientUIOverlayStore)
local TransientDialog = require(TransientUIOverlay.Components.TransientDialog)
local TransientSnackbar = require(TransientUIOverlay.Components.TransientSnackbar)

return function(a1)
    -- Line: 21
    -- upvalues: GetTransientUIOverlayStore (val), SignalsReact (val), React (val), TransientSnackbar (val)
    -- upvalues: TransientDialog (val)
    -- types: a1: table
    local v1
    local u3 = GetTransientUIOverlayStore(false)
    local v2 = SignalsReact.useSignalState(u3.currentSnackbar)
    local v3 = SignalsReact.useSignalState(u3.currentDialog)
    local v4 = ("Dialog-%*"):format((SignalsReact.useSignalState(u3.dialogPresentationId)))
    local v5 = nil

    if v2 ~= nil then
        v1 = table.clone(v2)
        v1.device = a1.device
        v5 = v1
    end

    v1 = nil

    if v3 ~= nil then
        local v6 = table.clone(v3)
        v6.device = a1.device
        v1 = v6
    end

    local v7 = {u3}
    React.useEffect(
        function() -- Line: 43; upvalues: u3 (val)
            return function() -- Line: 44; upvalues: u3 (upval)
                u3.clearSnackbar()
                u3.clearDialog()
            end
        end,
        v7
    )

    local createElement = React.createElement
    v7 = {
        [React.Tag] = "data-testid=transient-ui-overlay",
        ["DisplayOrder"] = a1.displayOrder or 202,
        ["IgnoreGuiInset"] = true,
        ["Name"] = "TransientUIOverlay",
        ["ResetOnSpawn"] = false,
        ["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling,
    }
    local v8 = {Snackbar = if v5 == nil then nil else React.createElement(TransientSnackbar, v5)}
    v8[v4] = if v1 == nil then nil else React.createElement(TransientDialog, v1)

    return createElement("ScreenGui", v7, v8)
end