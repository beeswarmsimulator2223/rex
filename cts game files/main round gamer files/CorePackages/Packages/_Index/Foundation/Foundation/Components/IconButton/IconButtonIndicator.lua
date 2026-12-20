-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.IconButton.IconButtonIndicator
-- Decompile time: 4.52 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local StatusIndicator = require(Foundation.Components.StatusIndicator)

require(Foundation.Components.Types)

local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local getStatusIndicatorMaskWidth = require(Foundation.Components.StatusIndicator.getStatusIndicatorMaskWidth)
local getStatusIndicatorSize = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local joinBindables = require(Foundation.Utility.joinBindables)
local useIconButtonIndicatorVariants = require(script.Parent.useIconButtonIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)

require(Foundation.Enums.ControlState)

local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.StateLayerMode)

local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)

return React.memo(function(a1)
    -- Line: 59
    -- upvalues: useTokens (val), ButtonVariant (val), IconButtonIndicatorType (val), InputSize (val)
    -- upvalues: useIconButtonIndicatorVariants (val), getStatusIndicatorSize (val), getStatusIndicatorMaskWidth (val)
    -- upvalues: React (val), joinBindables (val), blendColors (val), getStateLayerStyle (val), StatusIndicator (val)
    -- upvalues: StatusIndicatorVariant (val)
    -- types: a1: table
    local mask, value
    local u2 = useTokens()
    local indicator = a1.indicator
    local v1 = a1.buttonVariant ~= ButtonVariant.Utility
    local isOverMedia = if indicator.isOverMedia == nil then
        a1.buttonVariant == ButtonVariant.OverMedia
    else
        indicator.isOverMedia
    local type = indicator.type or IconButtonIndicatorType.Activity
    local v2 = useIconButtonIndicatorVariants(u2, a1.buttonSize, v1, a1.isCircular, type, (if type ~= IconButtonIndicatorType.Activity then nil else if a1.buttonSize == InputSize.Medium then indicator.value else if a1.buttonSize ~= InputSize.Large then nil else indicator.value) ~= nil, isOverMedia)
    local v3 = math.round(v2.offset)
    local size = v2.size
    local v4 = getStatusIndicatorSize(u2, size, value ~= nil) / 2
        + getStatusIndicatorMaskWidth(u2)
    local v5 = math.min(a1.buttonRadius, a1.buttonHalfSize)
    local v6 = (a1.buttonHalfSize - v5) * 1.4142135623730951 + v5
    local v7 = false

    if v3 + v4 <= a1.buttonHalfSize then
        v7 = v3 * 1.4142135623730951 + v4 <= v6
    end

    local controlState = if v1 then nil else if not v7 then nil else a1.controlState

    if not isOverMedia then
        mask = indicator.mask

        if not mask then
            mask = u2.Color.Surface.Surface_0
        end
    else
        mask = nil
    end

    local useMemo = React.useMemo
    local v8 = {u2, mask, controlState, a1.stateLayerMode}
    local v9 = useMemo(
        function()
            -- Line: 98
            -- upvalues: mask (val), controlState (val), joinBindables (upval), a1 (val), blendColors (upval)
            -- upvalues: getStateLayerStyle (upval), u2 (val)
            if mask ~= nil and controlState ~= nil then
                return joinBindables(
                    {mask = mask, state = controlState, mode = a1.stateLayerMode},
                    function(a1) -- Line: 104; upvalues: blendColors (upval), getStateLayerStyle (upval), u2 (upval)
                        return blendColors(a1.mask, getStateLayerStyle(u2, a1.mode, a1.state))
                    end
                )
            end

            return mask
        end,
        v8
    )
    local v10 = Vector2.new(0.5, 0.5)
    v8 = UDim2.new(0.5, v3, 0.5, v3 * v2.verticalDirection)
    local v11 = ("%*--indicator"):format(a1.testId)

    if value ~= nil then
        return (React.createElement(
            StatusIndicator,
            {
                ZIndex = 2,
                value = value,
                max = indicator.max,
                variant = StatusIndicatorVariant.Emphasis,
                size = v2.size,
                mask = v9,
                AnchorPoint = v10,
                Position = v8,
                testId = v11,
            }
        ))
    end

    return (React.createElement(
        StatusIndicator,
        {
            ZIndex = 2,
            variant = StatusIndicatorVariant.Emphasis,
            size = v2.size,
            mask = v9,
            AnchorPoint = v10,
            Position = v8,
            testId = v11,
        }
    ))
end)