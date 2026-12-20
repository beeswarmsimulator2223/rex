-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.ScreenshotHighlighter
-- Decompile time: 4.74 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Parent = InGameAssetReporting.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images

return function(a1)
    -- Line: 25
    -- upvalues: RobloxGui (val), React (val), ImageSetButton (val), Images (val)
    -- types: a1: table
    local v1
    local AbsoluteSize = RobloxGui.AbsoluteSize
    local X = AbsoluteSize.X < AbsoluteSize.Y and AbsoluteSize.X or AbsoluteSize.Y
    local u9 = X / 5
    local u13, u14 = React.useState(false)

    local function u15(a1_2, a2) -- Line: 35; upvalues: u9 (val), a1 (val); types: a1_2: userdata, a2: vector
        local v1 = ((Vector2.new(a2.X, a2.Y)) - a1_2.AbsolutePosition)
            / a1_2.AbsoluteSize
        local X_2 = if not (a1_2.AbsoluteSize.Y < a1_2.AbsoluteSize.X) then
            a1_2.AbsoluteSize.Y
        else
            a1_2.AbsoluteSize.X

        a1.handleNewAnnotationPoint(v1, u9 * 0.5 / X_2)
    end

    local v2 = {}

    for i, v in ipairs(a1.annotationPoints) do
        v1 = "point" .. i
        v2[v1] = (React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(v.X, v.Y),
                Size = UDim2.fromOffset(u9, u9),
            },
            {
                Border = React.createElement(
                    ImageSetButton,
                    {
                        ImageTransparency = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(u9, u9),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = Images["component_assets/circle_49_stroke_1"],
                        ImageColor3 = Color3.fromHex("#3CF3E9"),
                    }
                ),
                Background = React.createElement(
                    ImageSetButton,
                    {
                        ImageTransparency = 0.6,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(u9, u9),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = Images["component_assets/circle_49"],
                        ImageColor3 = Color3.fromHex("#3CF3E9"),
                    }
                ),
            }
        ))
    end

    local createElement = React.createElement
    local v3 = {Active = false, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}

    v3[React.Event.InputBegan] = function(a1_2, a2)
        -- Line: 45
        -- upvalues: a1 (val), u14 (val), u15 (val)
        -- types: a1_2: userdata, a2: userdata
        local v1 = a2.UserInputState == Enum.UserInputState.Begin
        local v2 = a2.UserInputType == Enum.UserInputType.Touch
        local v3 = a2.UserInputType == Enum.UserInputType.MouseButton1

        if v1 then
            if not v2 and not v3 then
                return
            end

            if #a1.annotationPoints < 5 then
                u14(true)
                u15(a1_2, a2.Position)

                return
            end

            a1.onExceedMaxAnnotationLimit()
        end
    end

    v3[React.Event.InputChanged] = function(a1, a2) -- Line: 59; types: a1: userdata, a2: userdata
    end

    v3[React.Event.InputEnded] = function(a1, a2)
        -- Line: 71
        -- upvalues: u13 (val), u14 (val)
        -- types: a1: userdata, a2: userdata
        if u13 then
            u14(false)
        end
    end

    v3.ZIndex = 3

    return createElement("Frame", v3, v2)
end