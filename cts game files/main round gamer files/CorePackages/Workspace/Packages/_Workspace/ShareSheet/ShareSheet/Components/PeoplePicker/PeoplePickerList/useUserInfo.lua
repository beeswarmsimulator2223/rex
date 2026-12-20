-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.useUserInfo
-- Decompile time: 2.14 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfile = require(Parent.DataHydration.UserProfile)
local u21 = Signals.createSignal(nil)

return {
    useUserInfo = function(a1)
        -- Line: 19
        -- upvalues: React (val), UserProfile (val), SignalsReact (val), u21 (val)
        -- types: a1: string?
        local v1 = {a1 or ""}
        local v2 = React.useMemo(
            function() -- Line: 20; upvalues: a1 (val), UserProfile (upval)
                if a1 == nil then
                    return nil
                end

                return UserProfile.getAndFetchUserInfo(a1)
            end,
            v1
        )
        local v3 = SignalsReact.useSignalState(if v2 == nil then u21 else v2.info)
        v1 = SignalsReact.useSignalState(if v2 == nil then u21 else v2.status)

        if a1 == nil then
            return nil
        end

        return {
            displayName = if v3 == nil then "" else v3.displayName,
            username = if v3 == nil then "" else v3.username,
            isLoading = v1 == "NotReady",
        }
    end,
}