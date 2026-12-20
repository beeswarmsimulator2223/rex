-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Watermark.WatermarkComponent
-- Decompile time: 5.93 ms

local CorePackages = game:GetService("CorePackages")
game:GetService("CoreGui")

local RunService = game:GetService("RunService")
local Roact = require(CorePackages.Packages.Roact)

require(CorePackages.Packages.RoactRodux)

local Images = require(CorePackages.Packages.UIBlox).App.ImageSet.Images
local v1 = Roact.PureComponent:extend("WatermarkComponent")
local PolicyService = game:GetService("PolicyService")

function v1.init(a1) -- Line: 17; upvalues: RunService (val), PolicyService (val)
    local function UpdateWatermarkVisibility()
        -- Line: 18
        -- upvalues: a1 (val), RunService (upval), PolicyService (upval)
        local v1 = {}
        local v2 = not RunService:IsStudio()

        if v2 then
            v2 = false

            if PolicyService.IsLuobuServer == Enum.TriStateBoolean.True then
                v2 = PolicyService.LuobuWhitelisted == Enum.TriStateBoolean.False
            end
        end

        v1.watermarkVisible = v2
        a1:setState(v1)
    end

    ;(PolicyService:GetPropertyChangedSignal("IsLuobuServer")):connect(function()
        -- Line: 26
        -- upvalues: UpdateWatermarkVisibility (val)
        UpdateWatermarkVisibility()
    end)

    ;(PolicyService:GetPropertyChangedSignal("LuobuWhitelisted")):connect(function()
        -- Line: 30
        -- upvalues: UpdateWatermarkVisibility (val)
        UpdateWatermarkVisibility()
    end)

    a1:setState({watermarkVisible = false, absoluteSize = Vector2.new(0, 0)})

    function a1.onAbsoluteSizeChange(a1_2) -- Line: 39; upvalues: a1 (val)
        a1:setState({absoluteSize = a1_2.AbsoluteSize})
    end

    UpdateWatermarkVisibility()
end

function v1.render(a1) -- Line: 48; upvalues: Roact (val)
    local v1

    local function CalculateRotatedFrameWidth() -- Line: 49; upvalues: a1 (val)
        return a1.state.absoluteSize.X * 0.9681476403781077
            + a1.state.absoluteSize.Y * 0.25038000405444144
    end

    local function CalculateRotatedFrameHeight() -- Line: 54; upvalues: a1 (val)
        return a1.state.absoluteSize.Y * 0.9681476403781077
            + a1.state.absoluteSize.X * 0.25038000405444144
    end

    local function CreateGridItems() -- Line: 59; upvalues: a1 (val), Roact (upval)
        local v1
        local v2 = math.ceil((a1.state.absoluteSize.X * 0.9681476403781077 + a1.state.absoluteSize.Y * 0.25038000405444144) / 450)
        local v3 = a1.state.absoluteSize.Y * 0.9681476403781077
        local v4 = {}
        local v5 = (math.ceil((v3 + a1.state.absoluteSize.X * 0.25038000405444144) / 450))
            - 1

        for i = 0, v5 do
            v1 = v2 - 1

            for j = 0, v1 do
                table.insert(
                    v4,
                    (Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextTransparency = 0.75,
                            Text = "仅用于测试，\n非正式发表。",
                            TextSize = 30,
                            TextColor3 = Color3.new(1, 1, 1),
                            Size = UDim2.new(0, 225, 0, 225),
                            Position = UDim2.new(0, j * 450, 0, i * 450),
                        }
                    ))
                )

                table.insert(
                    v4,
                    (Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextTransparency = 0.91,
                            Text = "仅用于测试，\n非正式发表。",
                            TextSize = 30,
                            TextColor3 = Color3.new(0, 0, 0),
                            Size = UDim2.new(0, 225, 0, 225),
                            Position = UDim2.new(0, j * 450 + 1, 0, i * 450 + 1),
                        }
                    ))
                )

                table.insert(
                    v4,
                    (Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextTransparency = 0.75,
                            Text = "仅用于测试，\n非正式发表。",
                            TextSize = 30,
                            TextColor3 = Color3.new(1, 1, 1),
                            Size = UDim2.new(0, 225, 0, 225),
                            Position = UDim2.new(0, j * 450 + 225, 0, i * 450 + 225),
                        }
                    ))
                )

                table.insert(
                    v4,
                    (Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextTransparency = 0.91,
                            Text = "仅用于测试，\n非正式发表。",
                            TextSize = 30,
                            TextColor3 = Color3.new(0, 0, 0),
                            Size = UDim2.new(0, 225, 0, 225),
                            Position = UDim2.new(0, j * 450 + 226, 0, i * 450 + 226),
                        }
                    ))
                )
            end
        end

        return v4
    end

    if not a1.state.watermarkVisible then
        v1 = nil
    else
        local createElement = Roact.createElement
        local v2 = {
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            AutoLocalize = false,
            DisplayOrder = 10,
        }
        v2[Roact.Change.AbsoluteSize] = a1.onAbsoluteSizeChange
        v1 = createElement(
            "ScreenGui",
            v2,
            {
                FullScreenFrame = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Rotation = 14.5,
                        Size = UDim2.new(0, a1.state.absoluteSize.X * 0.9681476403781077 + a1.state.absoluteSize.Y * 0.25038000405444144, 0, a1.state.absoluteSize.Y * 0.9681476403781077 + a1.state.absoluteSize.X * 0.25038000405444144),
                        Position = UDim2.new(0, (a1.state.absoluteSize.X - (a1.state.absoluteSize.X * 0.9681476403781077 + a1.state.absoluteSize.Y * 0.25038000405444144)) * 0.5, 0, (a1.state.absoluteSize.Y - (a1.state.absoluteSize.Y * 0.9681476403781077 + a1.state.absoluteSize.X * 0.25038000405444144)) * 0.5),
                    },
                    (CreateGridItems())
                ),
            }
        )
            or nil
    end

    return v1
end

return v1