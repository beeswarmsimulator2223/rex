-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedFriendsModalEntry.TrustedFriendsModalNavigator
-- Decompile time: 1.53 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local v1 = {}
local v2 = {}
v2[AppPage.TrustedFriendsUserModal] = {
    getScreen = function() -- Line: 15; upvalues: TrustedContacts (val)
        return require(TrustedContacts.Components.TrustedContactsModal).Screen
    end,
    navigationOptions = {renderUnderlyingPage = true, disableBackButton = true, overlayEnabled = true},
}
local v3 = {}
v3[AppPage.TrustedFriendsVPCPrologue] = {
    getScreen = function() -- Line: 27; upvalues: TrustedContacts (val)
        return require(TrustedContacts.Components.TrustedFriendsVPCPrologue).Screen
    end,
    navigationOptions = {renderUnderlyingPage = true, disableBackButton = true, overlayEnabled = true},
}
v1[1] = v2
v1[2] = v3

return (RoactNavigation.createRobloxStackNavigator(
    v1,
    {
        keepVisitedScreensMounted = false,
        initialRouteName = AppPage.TrustedFriendsUserModal,
        backBehavior = RoactNavigation.BackBehavior.History,
    }
))