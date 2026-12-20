-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.AvatarCircle.AvatarOneToOne
-- Decompile time: 2.38 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Frame = require(AppChat.Components.Common.Frame)
local AvatarThumbnail = require(script.Parent.AvatarThumbnail)
local CircleMask = require(script.Parent.CircleMask)
local ImageSetLabel = (require(Parent.UIBlox)).Core.ImageSet.ImageSetLabel

return function(a1)
    -- Line: 30
    -- upvalues: React (val), ImageSetLabel (val), CircleMask (val), Frame (val), AvatarThumbnail (val)
    -- types: a1: table
    return React.createElement(
        CircleMask,
        {
            circleColor3 = a1.circleColor3,
            circleTransparency = a1.circleTransparency,
            circleInteriorBackgroundColor3 = a1.circleInteriorBackgroundColor3,
            circleInteriorBackgroundTransparency = a1.circleInteriorBackgroundTransparency,
            circleDividerColor3 = a1.circleDividerColor3,
            circleDividerTransparency = a1.circleDividerTransparency,
            overlaySize = a1.overlaySize,
            renderAboveMask = React.createElement(
                Frame,
                {},
                {
                    layout = React.createElement(
                        "UIListLayout",
                        {
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            VerticalAlignment = Enum.VerticalAlignment.Bottom,
                        }
                    ),
                    presenceIndicator = if not a1.showNewPresenceImage then
                        React.createElement(
                            "ImageLabel",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, a1.presenceIndicatorSize, 0, a1.presenceIndicatorSize),
                                Image = a1.presenceImage,
                            }
                        )
                    else
                        React.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromOffset(a1.presenceIndicatorSize, a1.presenceIndicatorSize),
                                Image = a1.presenceImage,
                                ImageColor3 = a1.presenceImageColor3,
                                ImageTransparency = a1.presenceImageTransparency,
                            }
                        ),
                }
            ),
            onActivated = a1.onActivated,
            selectable = a1.selectable,
        },
        {
            uiCorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            avatar = React.createElement(
                AvatarThumbnail,
                {thumbnail = a1.thumbnail, cornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end