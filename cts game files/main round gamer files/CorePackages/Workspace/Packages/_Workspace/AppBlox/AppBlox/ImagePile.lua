-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ImagePile
-- Decompile time: 5.79 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Cryo = require(Parent.Cryo)
local Logger = (require(Parent.Loggers)).Logger
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Core = UIBlox.Core
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = Core.Style.useStyle
local u29 = Logger:new(script.Name)

return function(a1)
    -- Line: 22
    -- upvalues: useStyle (val), React (val), Cryo (val), u29 (val), ImageSetLabel (val)
    -- types: a1: table
    local Tokens = useStyle().Tokens
    local v1 = {Tokens}
    local u15 = Cryo.Dictionary.union(
        React.useMemo(
            function() -- Line: 26; upvalues: Tokens (val)
                return {
                    imageBorderColor = Tokens.Color.Extended.White.White_100.Color3,
                    imageBorderThickness = Tokens.Size.Size_50,
                }
            end,
            v1
        ),
        a1
    )
    local v2 = {Tokens}
    local u21 = React.useMemo(
        function() -- Line: 35; upvalues: Tokens (val)
            return {
                {
                    Attribute1 = {
                        ZIndex = 1,
                        AnchorPoint = Vector2.new(0, 0),
                        Position = UDim2.fromScale(0, 0),
                        Size = UDim2.fromOffset(Tokens.Size.Size_1000, Tokens.Size.Size_1000),
                    },
                },
                {
                    Attribute1 = {
                        ZIndex = 2,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.fromScale(0, 1),
                        Size = UDim2.fromOffset(Tokens.Size.Size_700, Tokens.Size.Size_700),
                    },
                    Attribute2 = {
                        ZIndex = 1,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.fromScale(1, 0),
                        Size = UDim2.fromOffset(Tokens.Size.Size_700, Tokens.Size.Size_700),
                    },
                },
            }
        end,
        v2
    )
    local v3 = {u21}
    local u27 = React.useCallback(
        function(a1, a2) -- Line: 62; upvalues: u21 (val); types: a1: number, a2: number
            return u21[math.min(a1, 2)]["Attribute" .. a2]
        end,
        v3
    )
    local useMemo_3 = React.useMemo
    local v4 = {u15.images}
    v2 = useMemo_3(
        function() -- Line: 67; upvalues: u15 (val), u29 (upval), u27 (val), React (upval), ImageSetLabel (upval)
            local createElement, v1, v2, v3, v4
            local v5 = {}

            for i, j in u15.images do
                if i > 2 then
                    u29:warning("More than 2 images provided but only the first 2 will be shown.")
                    return v5
                end

                v2 = u27(#u15.images, i)
                j.AnchorPoint = v2.AnchorPoint
                j.Position = v2.Position
                j.Size = v2.Size
                j.ZIndex = v2.ZIndex
                v3 = tostring(i)
                createElement = React.createElement
                v4 = ImageSetLabel
                v1 = {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                    UIStroke = React.createElement(
                        "UIStroke",
                        {
                            Transparency = 0,
                            Color = u15.imageBorderColor,
                            Thickness = u15.imageBorderThickness,
                        }
                    ),
                }
                v5[v3] = (createElement(v4, j, v1))
            end

            return v5
        end,
        v4
    )

    if #u15.images ~= 0 then
        return React.createElement(
            "Frame",
            {
                [React.Tag] = "data-testid=ImagePile",
                ["BackgroundTransparency"] = 1,
                ["Name"] = "ImagePile",
                ["Size"] = UDim2.fromOffset(Tokens.Size.Size_1000, Tokens.Size.Size_1000),
            },
            v2
        )
    end

    u29:warning("Cannot have empty list of images")

    return nil
end