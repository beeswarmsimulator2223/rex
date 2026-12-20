-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TrustedFriendsUpsell.TrustedFriendsUpsellScreen
-- Decompile time: 10.47 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local u16 = (require(AppChat.Logger)):new(script.Name)
local EnumScreens = require(AppChat.EnumScreens)
local useNavigation = require(Parent.Navigation).useNavigation
local TrustedFriendsUpsellContainer = require(script.Parent.TrustedFriendsUpsellContainer)

return function(a1)
    -- Line: 15
    -- upvalues: useNavigation (val), React (val), EnumScreens (val), u16 (val), TrustedFriendsUpsellContainer (val)
    -- types: a1: table
    local u2 = useNavigation()
    local v1 = u2 and u2.getParam("userId", nil)
    local v2 = u2 and u2.getParam("conversationId", nil)
    local v3 = u2 and u2.getParam("modalVariant", nil)
    local v4 = u2 and u2.getParam("source", nil)
    local v5 = u2 and u2.getParam("modalVariantOverride", nil)
    local v6 = u2 and u2.getParam("onRequestSent", nil)
    local v7 = u2 and u2.getParam("onRequestAccepted", nil)
    local v8 = u2 and u2.getParam("onAcknowledged", nil)
    local v9 = {u2}
    local v10 = React.useCallback(
        function() -- Line: 26; upvalues: u2 (val), EnumScreens (upval)
            if u2 and u2.state.routeName == EnumScreens.TrustedConnectionsUpsell then
                u2.goBack(u2.state.key)
            end
        end,
        v9
    )

    if v1 then
        return React.createElement(
            TrustedFriendsUpsellContainer,
            {
                userId = v1,
                dismissModal = v10,
                source = v4,
                conversationId = v2,
                analyticsModalVariant = v3,
                modalVariantOverride = v5,
                onRequestSent = v6,
                onRequestAccepted = v7,
                onAcknowledged = v8,
            }
        )
    end

    u16:error(
        "TrustedFriendsUpsellScreen: Missing required userId param",
        {conversationId = v2, modalVariant = v3}
    )

    if u2 then
        u2.goBack()
    end

    return nil
end