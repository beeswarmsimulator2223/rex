-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ContactDescription.ContactDescriptionContainer
-- Decompile time: 4.23 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local parseSectionsFromData = require(ProfilePlatform.Components.About).parseSectionsFromData
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Description = require(ProfilePlatform.Components.Description)
local NavigationRodux = require(Parent.NavigationRodux)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 32
    -- upvalues: useDispatch (val), useProfileJsonComponent (val), Enums (val), useLocalization (val), TextKeys (val)
    -- upvalues: React (val), parseSectionsFromData (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), Description (val)
    -- types: a1: table
    local u2 = useDispatch()
    local contactsProfileDescription = useLocalization({
        contactsProfileDescription = {
            TextKeys.ContactsProfileBody,
            contactName = (useProfileJsonComponent(Enums.Components.ContactDescription)).contactName,
        },
    }).contactsProfileDescription
    local v1 = {contactsProfileDescription}
    local u21 = React.useMemo(
        function()
            -- Line: 40
            -- upvalues: parseSectionsFromData (upval), contactsProfileDescription (val), Enums (upval)
            return parseSectionsFromData(
                {description = contactsProfileDescription},
                Enums.ProfileTypes.Contact
            )
        end,
        v1
    )

    return React.createElement(
        Description,
        {
            description = contactsProfileDescription,
            layoutOrder = a1.layoutOrder,
            onActivateMoreButton = React.useCallback(
                function()
                    -- Line: 44
                    -- upvalues: AppPage (upval), u21 (val), FFlagSignalsNavP3Dispatch (upval)
                    -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval)
                    local v1 = {name = AppPage.AboutDetailsSheet, extraProps = {sections = u21}}

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    u2(NavigateDown(v1))
                end,
                {u2, u21}
            ),
        }
    )
end