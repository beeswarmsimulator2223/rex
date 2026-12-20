-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextOverlayTrashZone
-- Decompile time: 3.37 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Icon = Foundation.Icon
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local FFlagMomentsTextOverlayDragToDeleteRefinement = require(MomentsCreation.Flags.FFlagMomentsTextOverlayDragToDeleteRefinement)
local u26 = Color3.fromHex("121215")
local u27 = {Transparency = 0.2}
u27.Color3 = Color3.new(1, 1, 1)

return React.forwardRef(function(a1, a2)
    -- Line: 51
    -- upvalues: FFlagMomentsTextOverlayDragToDeleteRefinement (val), useTokens (val), React (val), View (val)
    -- upvalues: Text (val), Foundation (val), Icon (val), BuilderIcons (val), u26 (val), u27 (val)
    -- types: a1: table
    if not FFlagMomentsTextOverlayDragToDeleteRefinement then
        return React.createElement(
            View,
            {
                Active = false,
                tag = "position-bottom-center anchor-bottom-center auto-xy padding-large",
                testId = "moments-text-overlay-trash-zone",
                ref = a2,
                Visible = if a1.visible ~= nil then a1.visible else true,
                ZIndex = a1.ZIndex or 20,
            },
            {
                ButtonScale = React.createElement(
                    View,
                    {
                        Active = false,
                        tag = "row align-x-center align-y-center radius-circle",
                        testId = "moments-text-overlay-trash",
                        backgroundStyle = {Transparency = 0.35, Color3 = u26},
                        scale = a1.highlightScale or 1,
                        Size = UDim2.fromOffset(40, 40),
                        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                    },
                    {
                        Icon = React.createElement(
                            Icon,
                            {
                                name = BuilderIcons.Icon.TrashCan,
                                size = Foundation.Enums.IconSize.Small,
                                style = u27,
                            }
                        ),
                    }
                ),
            }
        )
    end

    local v1 = useTokens()

    return React.createElement(
        View,
        {
            Active = false,
            tag = "position-bottom-center anchor-bottom-center auto-xy padding-large",
            testId = "moments-text-overlay-trash-zone",
            ref = a2,
            Visible = if a1.visible ~= nil then a1.visible else true,
            ZIndex = a1.ZIndex or 20,
        },
        {
            ButtonScale = React.createElement(
                View,
                {
                    Active = false,
                    tag = "col align-x-center gap-small auto-xy",
                    scale = a1.highlightScale or 1,
                },
                {
                    Label = if not a1.label then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-title-small",
                                Text = a1.label,
                                textStyle = v1.Color.ActionEmphasis.Foreground,
                            }
                        ),
                    Circle = React.createElement(
                        View,
                        {
                            Active = false,
                            LayoutOrder = 2,
                            tag = "row align-x-center align-y-center radius-circle bg-over-media-0",
                            testId = "moments-text-overlay-trash",
                            ref = a1.circleRef,
                            Size = UDim2.fromOffset(40, 40),
                            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    name = BuilderIcons.Icon.TrashCan,
                                    size = Foundation.Enums.IconSize.Small,
                                    style = v1.Color.ActionEmphasis.Foreground,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)