-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.MenuButtonsWrapper
-- Decompile time: 1.90 ms

local MenuButtons_2 = (game:GetService("CoreGui"):WaitForChild("RobloxGui"):WaitForChild("Modules"):WaitForChild("Settings"):WaitForChild("Components")):WaitForChild("MenuButtons")
local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useSignalState = SignalsReact.useSignalState
local MenuButtons = require(MenuButtons_2:WaitForChild("MenuButtons"))

return function()
    -- Line: 27
    -- upvalues: React (val), PeopleService (val), useSignalState (val), View (val), MenuButtons (val)
    local u4 = React.useMemo(
        function() -- Line: 28; upvalues: PeopleService (upval)
            return PeopleService.getService("SettingsHubService")
        end,
        {}
    )
    local v1 = useSignalState(u4.showMenuButtonsContainer)
    local v2 = React.useMemo(
        function() -- Line: 34; upvalues: u4 (val)
            local v1 = u4.hubRef()

            if v1 then
                return v1:GetExperienceControlStore()
            end

            return nil
        end,
        {}
    )

    if v2 and v1 then
        return React.createElement(
            View,
            {LayoutOrder = -1, tag = "size-full-1000"},
            {
                MenuButtonsContainer = React.createElement(
                    MenuButtons,
                    {
                        onLeaveGame = v2.onLeaveGame,
                        onRespawn = v2.onRespawn,
                        onResume = v2.onResume,
                        setAddMenuKeyBindings = function() -- Line: 54
                        end,
                        setRemoveMenuKeyBindings = function() -- Line: 55
                        end,
                        getVisibility = function() -- Line: 56
                            return true
                        end,
                        getCanRespawn = v2.getCanRespawn,
                    }
                ),
            }
        )
    end

    return nil
end