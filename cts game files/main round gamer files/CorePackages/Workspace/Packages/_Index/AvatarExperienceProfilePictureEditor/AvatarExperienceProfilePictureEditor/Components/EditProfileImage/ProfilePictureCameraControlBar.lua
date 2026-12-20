-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.ProfilePictureCameraControlBar
-- Decompile time: 1.70 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconOnlyMenu = require(Parent.AvatarExperienceControlBar.IconOnlyMenu)

require(Parent.AvatarExperienceControlBar.ControlBarTypes)

local View = Foundation.View
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), React (val), IconName (val), View (val), IconOnlyMenu (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u10 = React.useBinding(UDim2.fromOffset(0, 0))
    local onZoomIn = a1.onZoomIn
    local onZoomOut = a1.onZoomOut
    local onRotateLeft = a1.onRotateLeft
    local onRotateRight = a1.onRotateRight

    return React.createElement(
        View,
        {
            tag = "position-top-left auto-xy",
            testId = "profile-picture-camera-control-bar",
            padding = {
                top = UDim.new(0, a1.topOffset or 0),
                left = UDim.new(0, v1.Padding.XLarge),
            },
            ZIndex = a1.zIndex,
        },
        {
            Rail = React.createElement(
                View,
                {
                    tag = "no-clip",
                    Size = v2,
                    selectionGroup = {
                        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                    },
                },
                {
                    Menu = React.createElement(
                        IconOnlyMenu,
                        {
                            activeItemId = "",
                            items = React.useMemo(
                                function()
                                    -- Line: 38
                                    -- upvalues: IconName (upval), onZoomIn (val), onZoomOut (val), onRotateLeft (val)
                                    -- upvalues: onRotateRight (val)
                                    return {
                                        {
                                            type = "icon",
                                            id = "zoom-in",
                                            isActive = false,
                                            icon = IconName.PlusLarge,
                                            onActivated = onZoomIn,
                                        },
                                        {
                                            type = "icon",
                                            id = "zoom-out",
                                            isActive = false,
                                            icon = IconName.Minus,
                                            onActivated = onZoomOut,
                                        },
                                        {type = "divider", id = "zoom-rotate-divider"},
                                        {
                                            type = "icon",
                                            id = "rotate-left",
                                            isActive = false,
                                            icon = IconName.ArrowSpinCounterClockwise,
                                            onActivated = onRotateLeft,
                                        },
                                        {
                                            type = "icon",
                                            id = "rotate-right",
                                            isActive = false,
                                            icon = IconName.ArrowSpinClockwise,
                                            onActivated = onRotateRight,
                                        },
                                    }
                                end,
                                {onZoomIn, onZoomOut, onRotateLeft, onRotateRight}
                            ),
                            onAbsoluteSizeChanged = function(a1) -- Line: 103; upvalues: u10 (val); types: a1: userdata
                                u10(UDim2.fromOffset(a1.AbsoluteSize.X, a1.AbsoluteSize.Y))
                            end,
                        }
                    ),
                }
            ),
        }
    )
end