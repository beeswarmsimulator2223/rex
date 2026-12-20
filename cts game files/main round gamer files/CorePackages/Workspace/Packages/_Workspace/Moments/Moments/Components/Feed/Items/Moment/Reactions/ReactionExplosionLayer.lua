-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.ReactionExplosionLayer
-- Decompile time: 3.11 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useSignalState = SignalsReact.useSignalState
local ReactionEffectsContext = require(script.Parent.ReactionEffectsContext)
local reactionsConstants = require(script.Parent.reactionsConstants)
local ReactionExplosion = if not require(Moments.Flags.FFlagMomentsUseSharedReactions) then
    require(script.Parent.ReactionExplosion)
else
    require(Parent.Reactions.ReactionExplosion)
local useReactionEffects = ReactionEffectsContext.useReactionEffects
local EXPLOSION_LAYER_ZINDEX = reactionsConstants.EXPLOSION_LAYER_ZINDEX
local u50 = Signals.createSignal({})

return React.memo(function()
    -- Line: 36
    -- upvalues: useReactionEffects (val), u50 (val), useSignalState (val), React (val), ReactionExplosion (val)
    -- upvalues: View (val), EXPLOSION_LAYER_ZINDEX (val)
    local v1
    local u1 = useReactionEffects()
    local v2 = {}

    for i, j in (useSignalState(if u1 == nil then u50 else u1.getExplosions)) do
        v1 = ("explosion_%*"):format(j.id)
        v2[v1] = (React.createElement(
            ReactionExplosion,
            {
                reactionType = j.reactionType,
                position = UDim2.fromOffset(j.originLocal.X, j.originLocal.Y),
                onComplete = function() -- Line: 46; upvalues: u1 (val), j (val)
                    if u1 ~= nil then
                        u1.onExplosionComplete(j.id)
                    end
                end,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "size-full",
            BackgroundTransparency = 1,
            ref = if u1 == nil then nil else u1.layerRef,
            ZIndex = EXPLOSION_LAYER_ZINDEX,
        },
        v2
    )
end)