-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.AvatarCircle
-- Decompile time: 2.16 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local AvatarOneToOne = require(script.AvatarOneToOne)
local AvatarGroup = require(script.AvatarGroup)
local u20 = {presenceIndicatorSize = 14}

return function(a1)
    -- Line: 32
    -- upvalues: Cryo (val), u20 (val), React (val), AvatarOneToOne (val), AvatarGroup (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(a1, u20)

    if #v1.thumbnails == 1 then
        return React.createElement(
            AvatarOneToOne,
            {
                circleColor3 = v1.circleColor3,
                circleDividerColor3 = v1.circleDividerColor3,
                circleDividerTransparency = v1.circleDividerTransparency,
                circleInteriorBackgroundColor3 = v1.circleInteriorBackgroundColor3,
                circleInteriorBackgroundTransparency = v1.circleInteriorBackgroundTransparency,
                circleTransparency = v1.circleTransparency,
                onActivated = v1.onActivated,
                overlaySize = v1.overlaySize,
                presenceImage = v1.presenceImage,
                presenceImageColor3 = v1.presenceImageColor3,
                presenceImageTransparency = v1.presenceImageTransparency,
                presenceIndicatorSize = v1.presenceIndicatorSize,
                selectable = v1.selectable,
                showNewPresenceImage = v1.showNewPresenceImage,
                thumbnail = v1.thumbnails[1],
            }
        )
    end

    return React.createElement(
        AvatarGroup,
        {
            circleColor3 = v1.circleColor3,
            circleDividerColor3 = v1.circleDividerColor3,
            circleDividerTransparency = v1.circleDividerTransparency,
            circleInteriorBackgroundColor3 = v1.circleInteriorBackgroundColor3,
            circleInteriorBackgroundTransparency = v1.circleInteriorBackgroundTransparency,
            circleTransparency = v1.circleTransparency,
            onActivated = v1.onActivated,
            overlaySize = v1.overlaySize,
            selectable = v1.selectable,
            thumbnails = v1.thumbnails,
        }
    )
end