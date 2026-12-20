-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.VideoInfo.DebugInfo
-- Decompile time: 2.40 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local TextInput = Foundation.TextInput
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local useSignalState = SignalsReact.useSignalState

local function noop() -- Line: 26
end

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: GetMomentsPreferencesStore (val), useSignalState (val), MomentContext (val), React (val), View (val)
    -- upvalues: TextInput (val), noop (val), InputSize (val)
    -- types: a1: table
    local v1 = useSignalState((GetMomentsPreferencesStore(false)).getDebugModeEnabled)
    local v2 = MomentContext.useMoment()

    if not v1 then
        return nil
    end

    return React.createElement(
        View,
        {tag = "col align-x-left gap-small size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            DebugMomentId = React.createElement(
                TextInput,
                {
                    label = "momentId",
                    LayoutOrder = 1,
                    onChanged = noop,
                    size = InputSize.Medium,
                    text = v2.momentId,
                    width = UDim.new(1, 0),
                }
            ),
            DebugFeedItemId = React.createElement(
                TextInput,
                {
                    label = "feedItemId",
                    LayoutOrder = 2,
                    onChanged = noop,
                    size = InputSize.Medium,
                    text = v2.store.getData(false).feedItemId or "",
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
end)