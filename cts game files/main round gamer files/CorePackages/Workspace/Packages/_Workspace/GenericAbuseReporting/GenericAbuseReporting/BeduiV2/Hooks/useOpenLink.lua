-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.useOpenLink
-- Decompile time: 4.86 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local VRService = game:GetService("VRService")
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local NavigationRodux = require(Parent.NavigationRodux)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local AppPage = RobloxAppEnums.AppPage
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local usePreferredInput = Responsive.usePreferredInput
local useRoactService = RobloxAppHooks.useRoactService
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function()
    -- Line: 30
    -- upvalues: useDispatch (val), useRoactService (val), AppLinking (val), usePreferredInput (val), Responsive (val)
    -- upvalues: React (val), VRService (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), default (val)
    local u1 = useDispatch()
    local u4 = useRoactService(AppLinking)
    local u11 = usePreferredInput() == Responsive.Input.Directional

    return React.useCallback(
        function(a1, a2)
            -- Line: 35
            -- upvalues: u4 (val), u11 (val), VRService (upval), AppPage (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u1 (val), NavigateDown (upval), default (upval)
            -- types: a1: string, a2: string?
            if a2 then
                if u4 then
                    if not u11 and not VRService.VREnabled then
                        local v1 = {
                            name = AppPage.GenericWebPage,
                            detail = a2,
                            extraProps = {title = a1},
                        }

                        if FFlagSignalsNavP3Dispatch then
                            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                            return
                        end

                        u1(NavigateDown(v1))

                        return
                    end

                    u4:openURL(a2)

                    return
                end

                default:openURL(a2)
            end
        end,
        {u4, u1, u11}
    )
end