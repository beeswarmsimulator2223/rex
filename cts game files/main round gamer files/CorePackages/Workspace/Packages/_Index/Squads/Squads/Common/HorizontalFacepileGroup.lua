-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Common.HorizontalFacepileGroup
-- Decompile time: 9.06 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local Cryo = require(Parent.Cryo)
local dependencies = require(Squads.dependencies)
local Foundation = dependencies.Foundation
local React = dependencies.React
local useTokens = Foundation.Hooks.useTokens
local Image = Foundation.Image
local View = Foundation.View

function HorizontalFacepileGroup(a1)
    -- Line: 26
    -- upvalues: useTokens (val), Cryo (val), React (val), Image (val), View (val)
    -- types: a1: table
    local u2 = useTokens()
    local u23 = Cryo.Dictionary.union(
        {
            avatarSize = 0,
            layoutOrder = 1,
            images = {},
            imageBorderStyle = {
                Color = u2.Color.Extended.Green.Green_800.Color3,
                Transparency = u2.Color.Extended.Green.Green_800.Transparency,
            },
        },
        a1
    )

    return (React.createElement(
        View,
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(
                React.useMemo(
                    function() -- Line: 44; upvalues: u23 (ref)
                        local v1 = #u23.images

                        if v1 <= 0 then
                            return 0
                        end

                        local avatarSize = u23.avatarSize

                        for i = 2, v1 do
                            avatarSize = avatarSize + (u23.avatarSize - 4)
                        end

                        return avatarSize
                    end,
                    {#u23.images, u23.avatarSize}
                ),
                u23.avatarSize
            ),
            LayoutOrder = if not u23.layoutOrder then nil else u23.layoutOrder,
            testId = u23.testId,
        },
        {
            (React.useMemo(
                function() -- Line: 59; upvalues: u23 (ref), React (upval), Image (upval), u2 (val)
                    local Color, Transparency, createElement, createElement_2, v1, v2, v3, v4
                    local v5 = #u23.images
                    local v6 = {}

                    for i, v in ipairs(u23.images) do
                        v4 = if i ~= 1 then 4 else 0
                        createElement = React.createElement
                        v1 = {
                            tag = "anchor-center-left bg-surface-100 radius-circle",
                            Image = v,
                            backgroundStyle = if not u23.imageBackgroundStyle then nil else u23.imageBackgroundStyle,
                            Size = UDim2.fromOffset(u23.avatarSize, u23.avatarSize),
                            Position = UDim2.new(0, u23.avatarSize * (i - 1) - v4 * (i - 1), 0.5, 0),
                            ZIndex = v5 - i + 1,
                            testId = if not u23.testId then nil else ("%*--image-%*"):format(u23.testId, i),
                        }
                        v2 = {}
                        createElement_2 = React.createElement
                        v3 = {}
                        Color = if not u23.imageBorderStyle then
                            u2.Color.Extended.Green.Green_800.Color3
                        else
                            u23.imageBorderStyle.Color
                        v3.Color = Color
                        Transparency = if not u23.imageBorderStyle then
                            u2.Color.Extended.Green.Green_800.Transparency
                        else
                            u23.imageBorderStyle.Transparency
                        v3.Transparency = Transparency
                        v3.Thickness = u2.Stroke.Thick
                        v2.UIStroke = createElement_2("UIStroke", v3)

                        table.insert(v6, (createElement(Image, v1, v2)))
                    end

                    return v6
                end,
                {
                    u23.avatarSize,
                    u23.images,
                    u23.imageBackgroundStyle,
                    u23.imageBorderStyle,
                    u23.testId,
                }
            )),
        }
    ))
end

return HorizontalFacepileGroup