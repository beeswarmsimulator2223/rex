-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.RefreshScrollingFrame.Spinner
-- Decompile time: 4.00 ms

local RunService = game:GetService("RunService")
local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local t = dependencies.t
local Cryo = dependencies.Cryo
local withStyle = UIBlox.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ExternalEventConnection = require(script.Parent.ExternalEventConnection)
local u34 = Roact.PureComponent:extend("Spinner")
u34.defaultProps = {spinSpeed = 540, Size = UDim2.new(0, 20, 0, 20)}
u34.validateProps = t.interface({
    isSpinning = t.optional(t.boolean),
    spinSpeed = t.optional(t.number),
    Size = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
    AnchorPoint = t.optional(t.Vector2),
    ImageColor3 = t.optional(t.Color3),
    ImageTransparency = t.optional(t.number),
    forwardRef = t.optional(t.table),
})

function u34.init(a1) -- Line: 37
    function a1.renderSteppedCallback(a1_2) -- Line: 38; upvalues: a1 (val)
        local isSpinning = a1.props.isSpinning
        local spinSpeed = a1.props.spinSpeed

        if isSpinning and a1.ref.current then
            a1.ref.current.Rotation = a1.ref.current.Rotation + spinSpeed * a1_2
        end
    end
end

function u34.render(a1)
    -- Line: 48
    -- upvalues: Roact (val), withStyle (val), ImageSetLabel (val), Images (val), ExternalEventConnection (val)
    -- upvalues: RunService (val)
    local Size = a1.props.Size
    local Position = a1.props.Position
    local AnchorPoint = a1.props.AnchorPoint
    local ImageColor3 = a1.props.ImageColor3
    local ImageTransparency = a1.props.ImageTransparency
    local isSpinning = a1.props.isSpinning
    a1.ref = a1.props.forwardRef or a1.ref or Roact.createRef()

    return withStyle(function(a1_2)
        -- Line: 60
        -- upvalues: Roact (upval), ImageSetLabel (upval), Size (val), Position (val), AnchorPoint (val), Images (upval)
        -- upvalues: ImageColor3 (val), ImageTransparency (val), a1 (val), isSpinning (val)
        -- upvalues: ExternalEventConnection (upval), RunService (upval)
        local createElement = Roact.createElement
        local v1 = ImageSetLabel
        local v2 = {
            Size = Size,
            Position = Position,
            AnchorPoint = AnchorPoint,
            BackgroundTransparency = 1,
            Image = Images["icons/common/refresh"],
            ImageColor3 = ImageColor3 or a1_2.Theme.SystemPrimaryDefault.Color,
            ImageTransparency = ImageTransparency or a1_2.Theme.SystemPrimaryDefault.Transparency,
        }
        v2[Roact.Ref] = a1.ref

        return createElement(
            v1,
            v2,
            {
                renderStepped = isSpinning
                    and Roact.createElement(
                        ExternalEventConnection,
                        {
                            event = RunService.renderStepped,
                            callback = a1.renderSteppedCallback,
                        }
                    ),
            }
        )
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 79; upvalues: Roact (val), u34 (val), Cryo (val)
    return Roact.createElement(
        u34,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)