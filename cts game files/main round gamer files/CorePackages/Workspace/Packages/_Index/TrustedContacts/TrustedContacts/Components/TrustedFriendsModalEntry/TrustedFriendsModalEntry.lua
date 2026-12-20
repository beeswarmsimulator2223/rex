-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedFriendsModalEntry.TrustedFriendsModalEntry
-- Decompile time: 3.08 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local TrustedFriendsModalNavigator = require(script.Parent.TrustedFriendsModalNavigator)
local useExternalNavigationSetUp = require(script.Parent.useExternalNavigationSetUp)

require(TrustedContacts.Common.Types)

local function TrustedFriendsModalEntry(a1)
    -- Line: 19
    -- upvalues: React (val), RoactNavigation (val), TrustedFriendsModalNavigator (val)
    -- upvalues: useExternalNavigationSetUp (val)
    local props
    local navigation = a1.navigation

    return React.createElement(
        if not navigation then
            (React.useMemo(
                function() -- Line: 22; upvalues: RoactNavigation (upval), TrustedFriendsModalNavigator (upval)
                    return RoactNavigation.createAppContainer(TrustedFriendsModalNavigator)
                end,
                {}
            ))
        else
            TrustedFriendsModalNavigator,
        {
            navigation = navigation,
            screenProps = {
                modalProps = {
                    userId = props.userId,
                    source = props.source,
                    isVerticallyConstrained = props.isVerticallyConstrained,
                    onRequestAccepted = props.onRequestAccepted,
                    onRequestSent = props.onRequestSent,
                    onAcknowledged = props.onAcknowledged,
                    modalVariantOverride = props.modalVariantOverride,
                    tokens = props.tokens,
                    sentFromQrCode = props.sentFromQrCode,
                },
                externalNavigation = useExternalNavigationSetUp({
                    navigation = navigation,
                    onClosed = (if not navigation then a1 else navigation.getParam("props")).onClosed,
                }),
            },
        }
    )
end

local v1 = React.PureComponent:extend("classWrapper")

function v1.render(a1) -- Line: 59; upvalues: React (val), TrustedFriendsModalEntry (val)
    return React.createElement(TrustedFriendsModalEntry, a1.props)
end

v1.router = TrustedFriendsModalNavigator.router

return v1