-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditDisplayName.EditDisplayNameContainer
-- Decompile time: 3.42 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local EditDisplayName = require(script.Parent.EditDisplayName)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local u27 = (require(Parent.UserProfiles)).Stores.UserProfileStore.get()
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local updateUserDisplayName = require(EditProfile.Stores.Requests.updateUserDisplayName)
local validateUserDisplayName = require(EditProfile.Stores.Requests.validateUserDisplayName)
local AnalyticsServiceV2 = require(EditProfile.Analytics.AnalyticsServiceV2)
local FFlagEditProfileSkipUnchangedDisplayNameSave = require(EditProfile.Flags.FFlagEditProfileSkipUnchangedDisplayNameSave)

return function(a1)
    -- Line: 24
    -- upvalues: useLocalUserId (val), React (val), u27 (val), useSignalState (val), AnalyticsServiceV2 (val)
    -- upvalues: FFlagEditProfileSkipUnchangedDisplayNameSave (val), Promise (val), updateUserDisplayName (val)
    -- upvalues: validateUserDisplayName (val), EditDisplayName (val)
    -- types: a1: table
    local u2 = useLocalUserId()
    local v1 = {u2}
    local u11 = useSignalState(
        (React.useMemo(
            function() -- Line: 26; upvalues: u27 (upval), u2 (val)
                return u27.fetchNamesByUserIds({(tostring(u2))})
            end,
            v1
        ))
    )
    local v2 = {u11}
    local u17 = React.useMemo(
        function() -- Line: 31; upvalues: u11 (val)
            if u11 and u11.status == "success" and u11.data and #u11.data > 0 then
                return u11.data[1].names.getDisplayName(false) or ""
            end

            return ""
        end,
        v2
    )
    local u21, u22 = React.useState(u17)
    local v3 = React.useCallback(
        function(a1) -- Line: 39; upvalues: u22 (val)
            u22(a1)
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 43; upvalues: AnalyticsServiceV2 (upval)
            AnalyticsServiceV2.sendDisplayNameModalLoaded()
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v4 = {
        a1.registerSaveHandler,
        u2,
        u21,
        u11,
        if not FFlagEditProfileSkipUnchangedDisplayNameSave then nil else u17,
    }

    useEffect_2(
        function()
            -- Line: 48
            -- upvalues: a1 (val), FFlagEditProfileSkipUnchangedDisplayNameSave (upval), u21 (val), u17 (val)
            -- upvalues: Promise (upval), updateUserDisplayName (upval), u2 (val), AnalyticsServiceV2 (upval), u11 (val)
            a1.registerSaveHandler(function()
                -- Line: 49
                -- upvalues: FFlagEditProfileSkipUnchangedDisplayNameSave (upval), u21 (upval), u17 (upval)
                -- upvalues: Promise (upval), updateUserDisplayName (upval), u2 (upval), AnalyticsServiceV2 (upval)
                -- upvalues: u11 (upval)
                if FFlagEditProfileSkipUnchangedDisplayNameSave and u21 == u17 then
                    return Promise.resolve()
                end

                return (updateUserDisplayName(tostring(u2), u21)):andThen(function(a1)
                    -- Line: 53
                    -- upvalues: AnalyticsServiceV2 (upval), u21 (upval), u11 (upval)
                    AnalyticsServiceV2.sendDisplayNameSaved(u21)

                    if u11 and u11.data then
                        local v1 = #u11.data

                        if v1 > 0 then
                            v1 = u11.data[1]

                            if v1.names.setDisplayName then
                                v1.names.setDisplayName(a1)
                            end
                        end
                    end
                end)
            end)
        end,
        v4
    )

    return React.createElement(
        EditDisplayName,
        {
            initialDisplayName = u17,
            onDataChange = v3,
            validateDisplayName = function(a1) -- Line: 73; upvalues: validateUserDisplayName (upval), u2 (val); types: a1: string
                return validateUserDisplayName(tostring(u2), a1)
            end,
            updateErrorState = a1.updateErrorState,
            textBoxRef = a1.textBoxRef,
        }
    )
end