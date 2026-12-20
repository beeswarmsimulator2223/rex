-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditBio.EditBioContainer
-- Decompile time: 4.43 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local EditBio = require(script.Parent.EditBio)
local Promise = require(Parent.Promise)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local EditProfileStore = require(EditProfile.Stores.EditProfileStore)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local AnalyticsServiceV2 = require(EditProfile.Analytics.AnalyticsServiceV2)

return function(a1)
    -- Line: 18
    -- upvalues: useLocalUserId (val), EditProfileStore (val), useSignalState (val), React (val)
    -- upvalues: AnalyticsServiceV2 (val), Promise (val), EditBio (val)
    -- types: a1: table
    local u2 = useLocalUserId()
    local u10 = useSignalState(EditProfileStore.getDescription(u2).data) or ""
    local u14, u15 = React.useState(u10)
    local v1, u20 = React.useState(nil)
    local v2 = React.useCallback(
        function(a1) -- Line: 26; upvalues: u15 (val), u20 (val)
            u15(a1)
            u20(nil)
        end,
        {}
    )
    local v3 = {u10}

    React.useEffect(
        function() -- Line: 31; upvalues: u15 (val), u10 (val)
            u15(u10)
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {a1.registerSaveHandler, u2, u14}

    useEffect_2(
        function()
            -- Line: 35
            -- upvalues: a1 (val), EditProfileStore (upval), u2 (val), u14 (val), u20 (val), AnalyticsServiceV2 (upval)
            -- upvalues: Promise (upval)
            a1.registerSaveHandler(function()
                -- Line: 36
                -- upvalues: EditProfileStore (upval), u2 (upval), u14 (upval), u20 (upval), AnalyticsServiceV2 (upval)
                -- upvalues: Promise (upval)
                return (EditProfileStore.updateDescription(u2, u14)):catch(function(a1)
                    -- Line: 37
                    -- upvalues: u20 (upval), AnalyticsServiceV2 (upval), Promise (upval)
                    if not a1 then
                        return
                    end

                    local code = nil

                    if not a1.errors then
                        if a1.statusCode then
                            code = a1.statusCode
                        end
                    elseif a1.errors[1] then
                        code = a1.errors[1].code
                    elseif a1.statusCode then
                        code = a1.statusCode
                    end

                    if code then
                        u20(code)
                        AnalyticsServiceV2.sendError(code)
                    end

                    return Promise.reject(a1)
                end)
            end)
        end,
        v3
    )

    return React.createElement(
        EditBio,
        {bioText = u14, onDataChange = v2, errorCode = v1, textBoxRef = a1.textBoxRef}
    )
end