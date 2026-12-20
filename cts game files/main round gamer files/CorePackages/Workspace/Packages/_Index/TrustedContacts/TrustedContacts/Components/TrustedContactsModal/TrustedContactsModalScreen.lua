-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.TrustedContactsModalScreen
-- Decompile time: 1.71 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local useOverlay = require(Parent.Foundation).Hooks.useOverlay
local TrustedFriendsCardWithActionsCheck = require(script.Parent.TrustedFriendsCardWithActionsCheck)

require(TrustedContacts.Common.Types)

return function(a1)
    -- Line: 14
    -- upvalues: useOverlay (val), ReactRoblox (val), React (val), TrustedFriendsCardWithActionsCheck (val)
    -- types: a1: table
    local modalProps = a1.screenProps.modalProps
    local externalNavigation = a1.screenProps.externalNavigation
    local v1 = useOverlay()

    if not v1 then
        return nil
    end

    return ReactRoblox.createPortal(
        React.createElement(
            TrustedFriendsCardWithActionsCheck,
            {
                userId = modalProps.userId,
                onRequestAccepted = modalProps.onRequestAccepted,
                onRequestSent = modalProps.onRequestSent,
                source = modalProps.source,
                modalVariantOverride = modalProps.modalVariantOverride,
                sentFromQrCode = modalProps.sentFromQrCode,
                tokens = modalProps.tokens,
                isVerticallyConstrained = modalProps.isVerticallyConstrained,
                onAcknowledged = modalProps.onAcknowledged,
                externalNavigation = externalNavigation,
            }
        ),
        v1
    )
end