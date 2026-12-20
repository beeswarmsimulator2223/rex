-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Telemetry.useWorkshopSessionCounters
-- Decompile time: 3.46 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local Screens = require(AvatarWorkshop.Navigation.Screens)
local Telemetry = require(AvatarWorkshop.Constants.Telemetry)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local sendCounter = require(AvatarWorkshop.Telemetry.sendCounter)

return function(a1)
    -- Line: 17
    -- upvalues: useSignalState (val), getAvatarStateStore (val), React (val), sendCounter (val), Telemetry (val)
    -- upvalues: Screens (val)
    -- types: a1: string
    local u3 = useSignalState(getAvatarStateStore)
    local u7 = React.useRef(a1)
    local u11 = React.useRef(false)
    local v1 = {u3}

    React.useEffect(
        function() -- Line: 25; upvalues: sendCounter (upval), Telemetry (upval), u7 (val), Screens (upval), u3 (val)
            sendCounter(Telemetry.Counters.Opened)
            return function()
                -- Line: 27
                -- upvalues: sendCounter (upval), Telemetry (upval), u7 (upval), Screens (upval), u3 (upval)
                local v1 = sendCounter
                local Closed = Telemetry.Counters.Closed
                local v2 = {}
                local Customize = if u7.current ~= Screens.Workshop.Customize then
                    Telemetry.Views.YourAvatars
                else
                    Telemetry.Views.Customize
                v2.view = Customize
                v2.hasUnsavedChanges = tostring((u3.getHasChanges(false)))

                v1(Closed, v2)
            end
        end,
        v1
    )

    v1 = {a1}
    React.useEffect(
        function()
            -- Line: 39
            -- upvalues: u7 (val), a1 (val), Screens (upval), u11 (val), sendCounter (upval), Telemetry (upval)
            u7.current = a1

            if a1 == Screens.Workshop.Customize and not u11.current then
                u11.current = true
                sendCounter(Telemetry.Counters.ReachedCustomize)
            end
        end,
        v1
    )
end