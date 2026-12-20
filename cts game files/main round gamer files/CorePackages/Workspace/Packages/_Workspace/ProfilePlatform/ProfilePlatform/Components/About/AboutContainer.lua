-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.AboutContainer
-- Decompile time: 6.59 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local NavigationRodux = require(Parent.NavigationRodux)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtils = require(Parent.RoactUtils)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useAboutSections = require(ProfilePlatform.Hooks.useAboutSections)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local Description = require(ProfilePlatform.Components.Description)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local parseSectionsFromData = require(script.Parent.parseSectionsFromData)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SharedFlags = require(Parent.SharedFlags)
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagProfileAboutDetailsUseSheet = SharedFlags.FFlagProfileAboutDetailsUseSheet
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 31
    -- upvalues: useDispatch (val), FFlagProfilePlatformNewProfileHeader (val), useAboutSections (val)
    -- upvalues: useProfileWrapperContext (val), useProfileJsonComponent (val), Enums (val), React (val)
    -- upvalues: parseSectionsFromData (val), FFlagProfileAboutDetailsUseSheet (val), useLocalization (val)
    -- upvalues: TextKeys (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), Description (val)
    -- types: a1: table
    local aboutDetails, aboutSections
    local u2 = useDispatch()

    if not FFlagProfilePlatformNewProfileHeader then
        local profileType = useProfileWrapperContext().profileType
        aboutDetails = useProfileJsonComponent(Enums.Components.About)
        local useMemo = React.useMemo
        local v1 = {aboutDetails, profileType, aboutDetails.name}
        aboutSections = useMemo(
            function()
                -- Line: 43
                -- upvalues: parseSectionsFromData (upval), aboutDetails (ref), profileType (val), Enums (upval)
                return parseSectionsFromData(aboutDetails, profileType, if profileType ~= Enums.ProfileTypes.User then aboutDetails.name else ("@%*"):format(aboutDetails.name))
            end,
            v1
        )
    else
        local v2 = useAboutSections()
        aboutDetails = v2.aboutDetails
        aboutSections = v2.aboutSections
    end

    local name = if not FFlagProfileAboutDetailsUseSheet then
        nil
    else
        if useProfileWrapperContext().profileType ~= Enums.ProfileTypes.User then
            aboutDetails.name
        else
            ("@%*"):format(aboutDetails.name)
    local description = aboutDetails.description
    local v3 = useLocalization({noBioYet = TextKeys.NoBioYet})

    if description == nil or description == "" then
        description = if not FFlagProfilePlatformNewProfileHeader then v3.noBioYet else nil
    end

    return (React.createElement(
        Description,
        {
            description = description,
            layoutOrder = a1.layoutOrder,
            onActivateMoreButton = React.useCallback(
                function()
                    -- Line: 69
                    -- upvalues: AppPage (upval), aboutSections (ref), name (val), FFlagSignalsNavP3Dispatch (upval)
                    -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval)
                    local v1 = {
                        name = AppPage.AboutDetailsSheet,
                        extraProps = {sections = aboutSections, profileName = name},
                    }

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    u2(NavigateDown(v1))
                end,
                {u2, aboutSections, name}
            ),
        }
    ))
end