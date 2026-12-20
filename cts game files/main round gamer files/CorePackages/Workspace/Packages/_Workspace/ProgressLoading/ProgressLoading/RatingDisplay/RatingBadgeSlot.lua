-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.RatingBadgeSlot
-- Decompile time: 5.55 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RatingBadgeView = require(script.Parent.RatingBadgeView)

require(script.Parent.RatingDisplayTypes)

local useRatingBadgeViewModel = require(script.Parent.useRatingBadgeViewModel)

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: SignalsReact (val), useRatingBadgeViewModel (val), React (val), RatingBadgeView (val)
    -- types: a1: table
    local ratingDisplay = a1.ratingDisplay
    local controller = ratingDisplay.controller
    local v1 = SignalsReact.useSignalState(controller.getPhase)
    local v2 = SignalsReact.useSignalState(ratingDisplay.getCompact)
    local v3 = useRatingBadgeViewModel(controller)
    local registerSlot = ratingDisplay.registerSlot
    local variant = a1.variant
    local rootRef = a1.rootRef
    local v4 = {registerSlot, variant, rootRef}
    local v5 = React.useCallback(
        function(a1) -- Line: 30; upvalues: registerSlot (val), variant (val), rootRef (val); types: a1: userdata?
            registerSlot(
                if not a1 then nil else {instance = a1, variant = variant}
            )

            if type(rootRef) == "function" then
                rootRef(a1)
                return
            end

            if rootRef then
                rootRef.current = a1
            end
        end,
        v4
    )
    local content = v3.content

    if content and v1 ~= "Resolving" and v1 ~= "Suppressed" and v1 ~= "Aborted" then
        return React.createElement(
            RatingBadgeView,
            {
                hidden = true,
                variant = variant,
                compact = v2,
                content = content,
                rootRef = v5,
                LayoutOrder = a1.LayoutOrder,
                AnchorPoint = a1.AnchorPoint,
                Position = a1.Position,
            }
        )
    end

    return nil
end)