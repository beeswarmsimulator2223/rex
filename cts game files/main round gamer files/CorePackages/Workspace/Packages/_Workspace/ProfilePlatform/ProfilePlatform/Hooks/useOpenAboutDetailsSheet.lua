-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useOpenAboutDetailsSheet
-- Decompile time: 2.56 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useAboutSections = require(ProfilePlatform.Hooks.useAboutSections)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagProfileAboutDetailsUseSheet = SharedFlags.FFlagProfileAboutDetailsUseSheet
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function()
    -- Line: 16
    -- upvalues: useDispatch (val), useAboutSections (val), React (val), AppPage (val)
    -- upvalues: FFlagProfileAboutDetailsUseSheet (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val)
    local u1 = useDispatch()
    local u3 = useAboutSections()

    return React.useCallback(
        function()
            -- Line: 20
            -- upvalues: AppPage (upval), u3 (val), FFlagProfileAboutDetailsUseSheet (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u1 (val), NavigateDown (upval)
            local v1 = {
                name = AppPage.AboutDetailsSheet,
                extraProps = {
                    sections = u3.aboutSections,
                    profileName = if not FFlagProfileAboutDetailsUseSheet then nil else u3.profileName,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u1(NavigateDown(v1))
        end,
        {u1, u3.aboutSections, u3.profileName}
    )
end