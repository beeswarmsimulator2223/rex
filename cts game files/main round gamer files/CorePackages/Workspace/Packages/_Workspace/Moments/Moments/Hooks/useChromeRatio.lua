-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useChromeRatio
-- Decompile time: 2.30 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
local u19 = {dampingRatio = 1, frequency = 3, restingVelocityLimit = 0.1, restingPositionLimit = 0.1}

return function()
    -- Line: 29
    -- upvalues: GetImmersiveChromeStore (val), ReactOtter (val), React (val), Signals (val), u19 (val)
    local u2 = GetImmersiveChromeStore(false)
    local v1, u7 = ReactOtter.useAnimatedBinding(1)
    local v2 = {u2}

    React.useEffect(
        function() -- Line: 34; upvalues: Signals (upval), u2 (val), u7 (val), ReactOtter (upval), u19 (upval)
            return (Signals.createEffect(function(a1)
                -- Line: 35
                -- upvalues: u2 (upval), u7 (upval), ReactOtter (upval), u19 (upval)
                local v1 = if not (u2.getChromeVisible(a1)) then 0 else 1
                u7((ReactOtter.spring(v1, u19)))
            end))
        end,
        v2
    )

    return v1
end