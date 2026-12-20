-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.FillCircle
-- Decompile time: 15.20 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent_3 = script.Parent.Parent.Parent
local Assets = require(Parent_3.Resources.Assets)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = (require(CorePackages.Packages.Foundation)).Image
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local u43 = Color3.fromRGB(98, 98, 99)
local u48 = Color3.fromRGB(255, 255, 255)
local u53 = Color3.fromRGB(196, 0, 1)
local v1 = Roact.PureComponent:extend("FillCircle")
v1.validateProps = t.strictInterface({
    Position = t.UDim2,
    AnchorPoint = t.Vector2,
    fillFraction = t.number,
    largerCircleFraction = t.number,
    popCircleFraction = t.number,
    shakeCircleFraction = t.number,
    BackgroundColor = t.Color3,
})

local function getFillRingZIndex(a1) -- Line: 42
    if a1 > 0.75 then
        return 8
    end

    if a1 > 0.5 then
        return 6
    end

    if a1 > 0.25 then
        return 4
    end

    if a1 > 0 then
        return 2
    end

    return 0
end

local function linearTween(a1, a2, a3) -- Line: 55
    local v1 = (a3 - a2) / 30
    return (a1 - a2 / 30) / v1
end

local function isBetweenFrames(a1, a2, a3) -- Line: 60
    local v1 = false

    if a2 / 30 <= a1 then
        v1 = a1 <= a3 / 30
    end

    return v1
end

local function largerCircleAnimation(a1, a2, a3, a4) -- Line: 64
    local v1

    if a3 then
        a1 = 0.26666666666666666 - a1
    end

    local v2 = false

    if a1 >= 0 then
        v2 = a1 <= 0.16666666666666666
    end

    if v2 then
        v1 = 16 + 6 * ((a1 - 0) / 0.16666666666666666)
        a2.size(UDim2.new(0, v1, 0, v1))

        return
    end

    v2 = false

    if a1 >= 0.16666666666666666 then
        v2 = a1 <= 0.26666666666666666
    end

    if v2 then
        v1 = 22 - 2 * ((a1 - 0.16666666666666666) / 0.1)
        a2.size(UDim2.new(0, v1, 0, v1))

        return
    end

    if a1 < 0 then
        a2.size(UDim2.new(0, 16, 0, 16))
        a4()

        return
    end

    a2.size(UDim2.new(0, 20, 0, 20))
    a4()
end

local function popCircleAnimation(a1, a2, a3, a4) -- Line: 92
    local v1
    local v2 = false

    if a1 >= 0 then
        v2 = a1 <= 0.1
    end

    if v2 then
        v1 = 20 + 4 * ((a1 - 0) / 0.1)
        a2.size(UDim2.new(0, v1, 0, v1))

        return
    end

    v2 = false

    if a1 >= 0.1 then
        v2 = a1 <= 0.2
    end

    if v2 then
        v1 = 24 - 4 * ((a1 - 0.1) / 0.1)
        a2.size(UDim2.new(0, v1, 0, v1))

        return
    end

    a2.size(UDim2.new(0, 20, 0, 20))
    a4()
end

local function shakeCircleAnimation(a1, a2, a3, a4) -- Line: 113
    local v1 = false

    if a1 >= 0 then
        v1 = a1 <= 0.1
    end

    if v1 then
        a2.positionOffset(UDim2.new(0, -4 * ((a1 - 0) / 0.1), 0, 0))
        return
    end

    v1 = false

    if a1 >= 0.1 then
        v1 = a1 <= 0.2
    end

    if v1 then
        a2.positionOffset(UDim2.new(0, -4 + 12 * ((a1 - 0.1) / 0.1), 0, 0))
        return
    end

    v1 = false

    if a1 >= 0.2 then
        v1 = a1 <= 0.26666666666666666
    end

    if v1 then
        a2.positionOffset(UDim2.new(0, 8 - 16 * ((a1 - 0.2) / 0.06666666666666667), 0, 0))
        return
    end

    v1 = false

    if a1 >= 0.26666666666666666 then
        v1 = a1 <= 0.3333333333333333
    end

    if v1 then
        a2.positionOffset(UDim2.new(0, -8 + 16 * ((a1 - 0.26666666666666666) / 0.06666666666666667), 0, 0))
        return
    end

    v1 = false

    if a1 >= 0.3333333333333333 then
        v1 = a1 <= 0.4
    end

    if v1 then
        a2.positionOffset(UDim2.new(0, 8 - 16 * ((a1 - 0.3333333333333333) / 0.06666666666666667), 0, 0))
        return
    end

    v1 = false

    if a1 >= 0.4 then
        v1 = a1 <= 0.4666666666666667
    end

    if v1 then
        a2.positionOffset(UDim2.new(0, -8 + 8 * ((a1 - 0.4) / 0.06666666666666667), 0, 0))
        return
    end

    a2.positionOffset(UDim2.new(0, 0, 0, 0))
    a4()
end

function v1.init(a1) -- Line: 148; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(UDim2.new(0, 16, 0, 16))
    a1.sizeBinding = v1
    a1.sizeBindingUpdate = v2
    a1.largerSizeBinding = a1.sizeBinding:map(function(a1) -- Line: 151
        return a1 + UDim2.new(0, 2, 0, 2)
    end)
    v1, v2 = Roact.createBinding(UDim2.new(0, 0, 0, 0))
    a1.positionOffsetBinding = v1
    a1.positionOffsetBindingUpdate = v2
    a1.updateBindings = {size = a1.sizeBindingUpdate, positionOffset = a1.positionOffsetBindingUpdate}
    a1.animationStartTime = nil
    a1.animationFunction = nil
    a1.reverseAnimation = false
    a1.renderSteppedConnection = nil
end

function v1.render(a1)
    -- Line: 167
    -- upvalues: u53 (val), u48 (val), Roact (val), u43 (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val)
    -- upvalues: Assets (val), ImageSetLabel (val)
    local props = a1.props
    local v1 = 1 <= props.fillFraction and u53 or u48
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        Size = a1.sizeBinding,
        Position = props.Position,
        AnchorPoint = props.AnchorPoint,
    }
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        BorderSizePixel = 0,
        Position = a1.positionOffsetBinding,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = u43,
    }
    local v5 = {}
    local v6 = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                ZIndex = 10,
                Image = Assets.Images.CircleCutout,
                Size = UDim2.new(1, 0, 1, 0),
                ImageColor3 = props.BackgroundColor,
            }
        )
    else
        Roact.createElement(
            Image,
            {
                ZIndex = 10,
                Image = Assets.Images.CircleCutout,
                Size = UDim2.new(1, 0, 1, 0),
                imageStyle = {Transparency = 0, Color3 = props.BackgroundColor},
            }
        )
    v5.OuterRing = v6
    v6 = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                ZIndex = 10,
                Image = Assets.Images.Circle,
                Size = UDim2.new(1, -4, 1, -4),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageColor3 = props.BackgroundColor,
            }
        )
    else
        Roact.createElement(
            Image,
            {
                ZIndex = 10,
                Image = Assets.Images.Circle,
                Size = UDim2.new(1, -4, 1, -4),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                imageStyle = {Transparency = 0, Color3 = props.BackgroundColor},
            }
        )
    v5.InnerRing = v6
    local createElement_7 = Roact.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Rotation = props.fillFraction * 360,
    }
    local fillFraction = props.fillFraction
    v7.ZIndex = if not (fillFraction > 0.75) then
        if not (fillFraction > 0.5) then
            if not (fillFraction > 0.25) then if not (fillFraction > 0) then 0 else 2 else 4
        else
            6
    else
        8
    local v8 = {}
    local v9 = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                Image = Assets.Images.QuarterCircle,
                Size = a1.largerSizeBinding,
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageColor3 = v1,
            }
        )
    else
        Roact.createElement(
            Image,
            {
                Image = Assets.Images.QuarterCircle,
                Size = a1.largerSizeBinding,
                AnchorPoint = Vector2.new(0.5, 0.5),
                imageStyle = {Transparency = 0, Color3 = v1},
            }
        )
    v8.FillRing = v9
    v5.FillRingRotationFrame = createElement_7("Frame", v7, v8)
    v5.EdgeBlockers = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 10, Size = UDim2.new(1, 0, 1, 0)},
        {
            Top = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 0, 0),
                    Size = UDim2.new(1, 4, 0, 2),
                    BackgroundColor3 = props.BackgroundColor,
                }
            ),
            Right = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.new(0, 2, 1, 4),
                    BackgroundColor3 = props.BackgroundColor,
                }
            ),
            Bottom = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 1, 0),
                    Size = UDim2.new(1, 4, 0, 2),
                    BackgroundColor3 = props.BackgroundColor,
                }
            ),
            Left = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(0, 2, 1, 4),
                    BackgroundColor3 = props.BackgroundColor,
                }
            ),
        }
    )
    local createElement_15 = Roact.createElement
    v7 = {BorderSizePixel = 0, Size = UDim2.new(0.5, 0, 0.5, 0)}
    v7.BackgroundColor3 = 1 <= props.fillFraction and v1 or u43
    v7.ZIndex = if not (1 <= props.fillFraction) then 7 else 9
    v5.TopLeftFill = createElement_15("Frame", v7)
    local createElement_16 = Roact.createElement
    v7 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0.5, 0, 0.5, 0),
        Position = UDim2.new(0, 0, 0.5, 0),
    }
    v7.BackgroundColor3 = 0.75 <= props.fillFraction and v1 or u43
    v7.ZIndex = if not (0.75 <= props.fillFraction) then 5 else 9
    v5.BottomLeftFill = createElement_16("Frame", v7)
    local createElement_17 = Roact.createElement
    v7 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0.5, 0, 0.5, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
    }
    v7.BackgroundColor3 = 0.5 <= props.fillFraction and v1 or u43
    v7.ZIndex = if not (0.5 <= props.fillFraction) then 3 else 9
    v5.BottomRightFill = createElement_17("Frame", v7)
    local createElement_18 = Roact.createElement
    v7 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0.5, 0, 0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
    }
    v7.BackgroundColor3 = 0.25 <= props.fillFraction and v1 or u43
    v7.ZIndex = if not (0.25 <= props.fillFraction) then 1 else 9
    v5.TopRightFill = createElement_18("Frame", v7)
    v3.PositionOffsetFrame = createElement_2("Frame", v4, v5)

    return createElement("Frame", v2, v3)
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 313
    -- upvalues: largerCircleAnimation (val), popCircleAnimation (val), shakeCircleAnimation (val)
    local v1 = a2.largerCircleFraction <= a2.fillFraction
    local v2 = a1.props.largerCircleFraction <= a1.props.fillFraction

    if v1 ~= v2 then
        a1:playAnimation(largerCircleAnimation, not v2)
    end

    local v3 = a2.popCircleFraction <= a2.fillFraction

    if a1.props.popCircleFraction <= a1.props.fillFraction and not v3 then
        a1:playAnimation(popCircleAnimation, false)
    end

    local v4 = a2.shakeCircleFraction <= a2.fillFraction

    if a1.props.shakeCircleFraction <= a1.props.fillFraction and not v4 then
        a1:playAnimation(shakeCircleAnimation, false)
    end
end

function v1:playAnimation(a2, a3) -- Line: 333; upvalues: RunService (val)
    if self.animationFunction then
        self.animationFunction(
            100,
            self.updateBindings,
            self.reverseAnimation,
            function() -- Line: 336
            end
        )
    end

    self.animationStartTime = tick()
    self.animationFunction = a2
    self.reverseAnimation = a3

    if not self.renderSteppedConnection then
        self.renderSteppedConnection = RunService.RenderStepped:Connect(function() -- Line: 342; upvalues: self (val)
            self.animationFunction(
                tick() - self.animationStartTime,
                self.updateBindings,
                self.reverseAnimation,
                function() -- Line: 347; upvalues: self (upval)
                    self:stopAnimation()
                end
            )
        end)
    end
end

function v1:stopAnimation() -- Line: 355
    if self.renderSteppedConnection then
        self.renderSteppedConnection:Disconnect()

        self.renderSteppedConnection = nil
    end
end

function v1.willUnmount(a1) -- Line: 362
    a1:stopAnimation()
end

return v1