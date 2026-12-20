-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Hooks.useEditProfileScreenConfig
-- Decompile time: 3.93 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Enums = require(EditProfile.Common.Enums)
local EditDisplayName = require(EditProfile.Components.EditDisplayName)
local EditBio = require(EditProfile.Components.EditBio)
local TextKeys = require(EditProfile.Common.TextKeys)
local FFlagEditProfileAlignBioTranslationKeys = require(EditProfile.Flags.FFlagEditProfileAlignBioTranslationKeys)
local useRealNamesInDisplayNamesEnabled = require(EditProfile.Hooks.useRealNamesInDisplayNamesEnabled)
local useNavigation = require(Parent.Navigation).useNavigation
local Promise = require(Parent.Promise)
local ProfileRefreshSignal = require(Parent.ProfilePlatformCommon).Signals.ProfileRefreshSignal
local u45 = {}
u45[Enums.Screens.EditDisplayName] = {component = EditDisplayName, titleKey = TextKeys.EditDisplayName}
local EditBio_2 = Enums.Screens.EditBio
local v1 = {component = EditBio}
local EditBio_3 = if not FFlagEditProfileAlignBioTranslationKeys then
    TextKeys.About
else
    TextKeys.EditBio
v1.titleKey = EditBio_3
u45[EditBio_2] = v1

return function(a1)
    -- Line: 39
    -- upvalues: u45 (val), useNavigation (val), useRealNamesInDisplayNamesEnabled (val), React (val)
    -- upvalues: ProfileRefreshSignal (val), Promise (val), Enums (val), TextKeys (val)
    local v1 = u45[a1]
    local u4 = useNavigation()
    local v2 = useRealNamesInDisplayNamesEnabled()
    local u10 = React.useRef(nil)
    local v3, u15 = React.useState(false)
    local u19, u20 = React.useState(false)
    local v4 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u20 (val); types: a1: boolean
            u20(a1)
        end,
        {}
    )
    local v5 = {u4}
    local u31 = React.useCallback(
        function() -- Line: 52; upvalues: ProfileRefreshSignal (upval), u4 (val)
            ProfileRefreshSignal.notifyProfileRefresh()
            u4.goBack()
        end,
        v5
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 57; upvalues: u10 (val); types: a1: function
            u10.current = a1
        end,
        {}
    )
    local v7 = {u19}
    v5 = React.useCallback(
        function() -- Line: 61; upvalues: u10 (val), u19 (val), u15 (val), Promise (upval), u31 (val)
            if u10.current and not u19 then
                u15(true)

                ;((Promise.resolve((u10.current()))):andThen(function() -- Line: 65; upvalues: u15 (upval), u31 (upval)
                    u15(false)
                    u31()
                end)):catch(function(a1) -- Line: 69; upvalues: u15 (upval)
                    u15(false)
                end)
            end
        end,
        v7
    )
    local EditAgedUpDisplayName = if a1 ~= Enums.Screens.EditDisplayName then
        v1.titleKey
    else
        if not v2 then TextKeys.EditDisplayName else TextKeys.EditAgedUpDisplayName

    return {
        component = v1.component,
        titleKey = EditAgedUpDisplayName,
        saveKey = TextKeys.SaveButtonText,
        onClose = u31,
        onSave = v5,
        isLoading = v3,
        registerSaveHandler = v6,
        updateErrorState = v4,
        hasError = u19,
    }
end