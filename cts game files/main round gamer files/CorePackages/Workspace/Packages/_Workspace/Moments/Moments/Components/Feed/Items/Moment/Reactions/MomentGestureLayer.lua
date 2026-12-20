-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.MomentGestureLayer
-- Decompile time: 2.24 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useSignalState = SignalsReact.useSignalState
local MomentContext = require(script.Parent.Parent.MomentContext)
local useMomentGestures = require(script.Parent.useMomentGestures)
local useReactionCommit = require(script.Parent.useReactionCommit)

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: MomentContext (val), useReactionCommit (val), useSignalState (val), React (val)
    -- upvalues: useMomentGestures (val), View (val)
    -- types: a1: table
    local v1 = MomentContext.useMoment()
    local controller = v1.controller
    local store = v1.store
    local u7 = useReactionCommit()

    return React.createElement(
        View,
        {
            tag = "size-full",
            Active = true,
            BackgroundTransparency = 1,
            ref = (useMomentGestures(
                not (useSignalState(store.getIsModerated)) and not (useSignalState(store.getIsScrubbing)),
                {
                    onSingleTapConfirmed = React.useCallback(
                        function() -- Line: 49; upvalues: controller (val)
                            if controller ~= nil then
                                controller.toggle()
                            end
                        end,
                        {controller}
                    ),
                    onDoubleTap = React.useCallback(
                        function(a1) -- Line: 55; upvalues: u7 (val); types: a1: userdata
                            u7("doubleTap", a1, nil)
                        end,
                        {u7}
                    ),
                }
            )).ref,
            ZIndex = a1.ZIndex,
        }
    )
end)