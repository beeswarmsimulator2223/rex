-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.openViewGroupPage
-- Decompile time: 4.55 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local navigateToGroupPage = require(ProfilePlatform.Utils.navigateToGroupPage)

return function(a1, a2)
    -- Line: 18
    -- upvalues: FFlagEnableGroupSidebarSdui (val), AppPage (val), navigateToGroupPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- types: a2: function
    if FFlagEnableGroupSidebarSdui and a1.name == AppPage.Groups then
        navigateToGroupPage(a1, a2)
        return
    end

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(a1))
        return
    end

    a2(NavigateDown(a1))
end