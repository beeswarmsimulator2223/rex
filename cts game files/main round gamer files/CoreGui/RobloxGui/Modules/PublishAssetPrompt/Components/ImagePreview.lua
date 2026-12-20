-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.ImagePreview
-- Decompile time: 7.50 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 17; upvalues: useTokens (val), React (val), View (val), Image (val); types: a1: table
    local createElement_4, id, v1, v2, v3
    local u187 = useTokens()
    local v4 = {u187}
    local u8 = React.useMemo(
        function() -- Line: 20; upvalues: u187 (val)
            return {
                {id = "Black", style = u187.Color.Extended.Black.Black_100},
                {id = "White", style = u187.Color.Extended.White.White_100},
                {
                    id = "Checkerboard",
                    image = "rbxassetid://6372755229",
                    style = u187.Color.Extended.White.White_0,
                },
            }
        end,
        v4
    )
    local u190, u192 = React.useState(1)
    local u194 = React.useRef(false)
    local u22 = if not a1.autoRotateSeconds then 0 else a1.autoRotateSeconds / #u8
    local v5 = {u22, u8}

    React.useEffect(
        function() -- Line: 33; upvalues: u22 (val), u8 (val), u194 (val), u192 (val)
            if u22 <= 0 then
                return function() -- Line: 35
                end
            end

            task.spawn(function() -- Line: 38; upvalues: u8 (upval), u22 (upval), u194 (upval), u192 (upval)
                local v1 = #u8

                for i = 2, v1 do
                    task.wait(u22)

                    if u194.current then
                        return
                    end

                    u192(function(a1) -- Line: 44; upvalues: u8 (upval)
                        return a1 % #u8 + 1
                    end)
                end
            end)

            return function() -- Line: 50; upvalues: u194 (upval)
                u194.current = true
            end
        end,
        v5
    )

    local u197, u39 = React.useBinding(u8[1].style)
    local Time_300 = u187.Time.Time_300
    local v6 = {u190, u8, Time_300, u197, u39}

    React.useEffect(
        function() -- Line: 58; upvalues: u197 (val), u8 (val), u190 (val), Time_300 (val), u39 (val)
            local u3 = u197:getValue()
            local style = u8[u190].style
            local u8_2 = false

            task.spawn(function()
                -- Line: 63
                -- upvalues: Time_300 (upval), u8_2 (ref), u39 (upval), u3 (val), style (val)
                local v1
                local v2 = 0

                while v2 < Time_300 do
                    v2 = v2 + task.wait()

                    if u8_2 then
                        return
                    end

                    v1 = math.min(v2 / Time_300, 1)
                    u39({
                        Color3 = u3.Color3:Lerp(style.Color3, v1),
                        Transparency = u3.Transparency + (style.Transparency - u3.Transparency) * v1,
                    })
                end
            end)

            return function() -- Line: 78; upvalues: u8_2 (ref)
                u8_2 = true
            end
        end,
        v6
    )

    local v7 = {}
    v6 = nil
    local v8 = nil

    for i, j in u8, v6, v8 do
        id = j.id
        createElement_4 = React.createElement
        v1 = {LayoutOrder = i}
        v1.tag = {
            ["size-350 radius-small"] = true,
            ["stroke-thick stroke-emphasis"] = i == u190,
            ["stroke-standard stroke-default"] = i ~= u190,
        }
        v1.backgroundStyle = j.style

        function v1.onActivated() -- Line: 93; upvalues: u194 (val), u192 (val), i (val)
            u194.current = true
            u192(i)
        end

        v1.testId = ("ImagePreviewBackgroundSwatch%*"):format(j.id)
        v2 = {}
        v3 = j.image
            and React.createElement(
                Image,
                {
                    tag = "size-full radius-small",
                    Image = j.image,
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.fromOffset(u187.Size.Size_150, u187.Size.Size_150),
                }
            )
            or nil
        v2.Checkerboard = v3
        v7[id] = (createElement_4(View, v1, v2))
    end

    return React.createElement(
        View,
        {tag = "col align-x-center gap-xsmall size-full"},
        {
            Preview = React.createElement(
                Image,
                {
                    LayoutOrder = 1,
                    tag = "size-full aspect-1-1 radius-small clip",
                    Image = "rbxassetid://6372755229",
                    testId = "ImagePreviewBackground",
                    backgroundStyle = u197,
                    imageStyle = u197:map(function(a1) -- Line: 115; upvalues: u187 (val)
                        return {
                            Color3 = u187.Color.Extended.White.White_100.Color3,
                            Transparency = 1 - a1.Transparency,
                        }
                    end),
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.fromOffset(u187.Size.Size_400, u187.Size.Size_400),
                },
                {
                    Asset = React.createElement(
                        Image,
                        {
                            tag = "size-full",
                            ZIndex = 2,
                            testId = "ImagePreviewAsset",
                            ImageContent = a1.imageContent,
                            ScaleType = Enum.ScaleType.Fit,
                        }
                    ),
                }
            ),
            Swatches = React.createElement(
                View,
                {tag = "row gap-xsmall auto-xy", LayoutOrder = 2, testId = "ImagePreviewSwatches"},
                v7
            ),
        }
    )
end