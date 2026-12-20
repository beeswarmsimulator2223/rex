-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialToast.SocialToast.useOpenToast
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("SocialToast").Parent
local NavigationRodux = require(Parent.NavigationRodux)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function()
    -- Line: 15
    -- upvalues: useDispatch (val), React (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    local u1 = useDispatch()
    return React.useCallback(
        function(a1)
            -- Line: 18
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u1 (val)
            -- upvalues: NavigateDown (upval)
            -- types: a1: table
            local v1 = {name = AppPage.SocialToast, extraProps = {toastContent = a1}}

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u1(NavigateDown(v1, nil))
        end,
        {}
    )
end