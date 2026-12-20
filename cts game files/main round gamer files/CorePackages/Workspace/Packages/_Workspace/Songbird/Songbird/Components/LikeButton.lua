-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.LikeButton
-- Decompile time: 0.85 ms

local Songbird = script:FindFirstAncestor("Songbird")
local constants = require(Songbird.constants)
local Cryo = require(Songbird.Parent.Cryo)
local React = require(Songbird.Parent.React)
local Foundation = require(Songbird.Parent.Foundation)
local u20 = {size = constants.ICON_SIZE}

return function(a1) -- Line: 20; upvalues: Cryo (val), u20 (val), React (val), Foundation (val); types: a1: table
    local v1 = Cryo.Dictionary.join(u20, a1)
    return React.createElement(
        Foundation.IconButton,
        {
            icon = if not v1.isFavorited then "icons/common/rating_medium" else "icons/common/ratingFilled_medium",
            size = Foundation.Enums.IconSize.Medium,
            onActivated = if not v1.onFavorite then
                function() -- Line: 26
                end
            else
                v1.onFavorite,
        }
    )
end