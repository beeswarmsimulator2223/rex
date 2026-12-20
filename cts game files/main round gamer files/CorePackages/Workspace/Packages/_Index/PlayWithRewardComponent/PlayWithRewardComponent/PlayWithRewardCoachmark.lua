-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.PlayWithRewardCoachmark
-- Decompile time: 3.22 ms

local PlayWithRewardComponent = script:FindFirstAncestor("PlayWithRewardComponent")
local Parent = PlayWithRewardComponent.Parent
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local PlayWithRewardCoachmarkStorage = require(PlayWithRewardComponent.PlayWithRewardCoachmarkStorage)
local PlayWithRewardTelemetry = require(PlayWithRewardComponent.PlayWithRewardTelemetry)
local useEarlyIsFocused = Navigation.useEarlyIsFocused
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Coachmark = Foundation.Coachmark
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local FFlagPlayWithRewardCoachmarkOverlayFix = SharedFlags.FFlagPlayWithRewardCoachmarkOverlayFix

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: React (val), FFlagPlayWithRewardCoachmarkOverlayFix (val), useEarlyIsFocused (val), useSelector (val)
    -- upvalues: PlayWithRewardCoachmarkStorage (val), PlayWithRewardTelemetry (val), Coachmark (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local u11 = nil
    local u15 = nil

    if FFlagPlayWithRewardCoachmarkOverlayFix then
        u11 = useEarlyIsFocused()
        u15 = useSelector(function(a1) -- Line: 47
            return a1.CentralOverlay.OverlayType ~= nil
        end)
    end

    local useEffect = React.useEffect
    local v2 = {a1.flowId, a1.localUserId, a1.productId, a1.universeId}

    useEffect(
        function()
            -- Line: 52
            -- upvalues: u5 (val), a1 (val), PlayWithRewardCoachmarkStorage (upval), PlayWithRewardTelemetry (upval)
            u5(false)

            if a1.localUserId <= 0 then
                return
            end

            if PlayWithRewardCoachmarkStorage.consumeImpressionIfEligible(a1.localUserId) then
                u5(true)
                PlayWithRewardTelemetry.logPlayWithRewardCoachmark("shown", a1.flowId, a1.universeId, a1.productId)
            end
        end,
        v2
    )

    if FFlagPlayWithRewardCoachmarkOverlayFix then
        v2 = {u11, u15}
        React.useEffect(
            function() -- Line: 66; upvalues: u11 (ref), u15 (ref), u5 (val)
                if not u11 or u15 then
                    u5(false)
                end
            end,
            v2
        )
    end

    return (React.createElement(
        Coachmark,
        {
            title = a1.title,
            text = a1.text,
            isOpen = v1,
            side = PopoverSide.Bottom,
            align = PopoverAlign.Center,
            anchorRef = a1.anchorRef,
            onClose = React.useCallback(
                function()
                    -- Line: 73
                    -- upvalues: PlayWithRewardCoachmarkStorage (upval), a1 (val), PlayWithRewardTelemetry (upval)
                    -- upvalues: u5 (val)
                    PlayWithRewardCoachmarkStorage.dismissCurrentWindow(a1.localUserId)
                    PlayWithRewardTelemetry.logPlayWithRewardCoachmark("dismissed", a1.flowId, a1.universeId, a1.productId)
                    u5(false)
                end,
                {a1.flowId, a1.universeId, a1.productId, a1.localUserId}
            ),
        }
    ))
end)