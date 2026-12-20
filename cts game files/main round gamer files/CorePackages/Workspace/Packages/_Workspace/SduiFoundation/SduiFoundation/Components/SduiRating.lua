-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiRating
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ChipSize = Foundation.Enums.ChipSize
local Rating = Foundation.Rating
local RatingValue = Foundation.Enums.RatingValue

local function noop() -- Line: 31
end

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: React (val), Rating (val), ChipSize (val), RatingValue (val), noop (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        text = a1.text or "",
        size = if not a1.size then nil else ChipSize[a1.size],
    }
    local value = a1.value or RatingValue.None
    v1.value = value
    local onThumbUp = a1.onThumbUp or noop
    v1.onThumbUp = onThumbUp
    local onThumbDown = a1.onThumbDown or noop
    v1.onThumbDown = onThumbDown
    v1.Selectable = a1.selectable
    v1.testId = a1.testId
    v1.AnchorPoint = a1.anchorPoint
    v1.LayoutOrder = a1.layoutOrder
    v1.Position = a1.position
    v1.Visible = a1.visible
    v1.ZIndex = a1.zIndex

    return createElement(Rating, v1)
end)