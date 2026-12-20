-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.OSA.OverlayHost
-- Decompile time: 2.36 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local GroupOSADialog = require(AppChat.Components.OSA.GroupOSADialog)
local GetOverlayStore = require(AppChat.Stores.GetOverlayStore)
local FFlagAppChatShowOSAOnPageEntry = (require(Parent.SharedFlags)).FFlagAppChatShowOSAOnPageEntry
local u33 = {GroupOSADialog = GroupOSADialog}

return function(a1)
    -- Line: 34
    -- upvalues: GetOverlayStore (val), SignalsReact (val), React (val), u33 (val), Cryo (val)
    -- upvalues: FFlagAppChatShowOSAOnPageEntry (val), ProviderContainer (val)
    -- types: a1: table
    local u3 = GetOverlayStore(false)
    local v1 = SignalsReact.useSignalState(u3.getCurrentOverlay)
    local v2 = SignalsReact.useSignalState(u3.getOverlayDefaultProps)
    local u16 = React.useCallback(
        function() -- Line: 40; upvalues: u3 (val)
            u3.dismissOverlay()
        end,
        {}
    )
    local overlayType = v1 and v1.overlayType
    local v3 = overlayType and u33[overlayType]

    if not v3 then
        return nil
    end

    local v4 = Cryo.Dictionary.union(
        v2 or {},
        v1.overlayProps or {}
    )

    if not FFlagAppChatShowOSAOnPageEntry then
        v4.onClose = u16
    else
        local onClose = v4.onClose

        function v4.onClose() -- Line: 54; upvalues: onClose (val), u16 (val)
            if onClose then
                onClose()
            end

            u16()
        end
    end

    v4.hasBackdrop = true
    v4.disablePortal = false
    local v5 = React.createElement(v3, v4)

    if a1.providers and #a1.providers > 0 then
        return React.createElement(
            ProviderContainer,
            {providers = a1.providers},
            {Overlay = v5}
        )
    end

    return v5
end