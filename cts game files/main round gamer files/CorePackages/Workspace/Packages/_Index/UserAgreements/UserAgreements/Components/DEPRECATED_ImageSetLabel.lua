-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAgreements.UserAgreements.Components.DEPRECATED_ImageSetLabel
-- Decompile time: 4.89 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local GuiService = game:GetService("GuiService")
local Roact = dependencies.Roact
local AppCommonLib = dependencies.AppCommonLib
local RobloxAppAssets = dependencies.RobloxAppAssets
local Cryo = dependencies.Cryo
local Immutable = AppCommonLib.Immutable
local GetImageSetData = RobloxAppAssets.GetImageSetData
local GetImageSetPathPattern = RobloxAppAssets.GetImageSetPathPattern
local u22 = Roact.PureComponent:extend("ImageSetLabel")

function u22.render(a1)
    -- Line: 17
    -- upvalues: GetImageSetData (val), GuiService (val), Immutable (val), Roact (val), GetImageSetPathPattern (val)
    local v1
    local v2, v3 = GetImageSetData(GuiService:GetResolutionScale())
    local v4 = v2[a1.props.Image]

    if not v4 then
        local forwardRef = a1.props.forwardRef
        v1 = Immutable.RemoveFromDictionary(a1.props, "forwardRef")
        v1[Roact.Ref] = forwardRef

        return Roact.createElement("ImageLabel", v1)
    end

    local forwardRef_2 = a1.props.forwardRef
    v1 = Immutable.RemoveFromDictionary(a1.props, "Image", "ImageRectOffset", "ImageRectSize", "SliceCenter", "forwardRef")
    v1[Roact.Ref] = forwardRef_2

    if a1.props.Image then
        v1.Image = GetImageSetPathPattern(v4.ImageSet)
    end

    if not a1.props.ImageRectOffset then
        v1.ImageRectOffset = v4.ImageRectOffset
    else
        v1.ImageRectOffset = Vector2.new(v4.ImageRectOffset.X + a1.props.ImageRectOffset.X * v3, v4.ImageRectOffset.Y + a1.props.ImageRectOffset.Y * v3)
    end

    if not a1.props.ImageRectSize then
        v1.ImageRectSize = v4.ImageRectSize
    else
        v1.ImageRectSize = Vector2.new(a1.props.ImageRectSize.X * v3, a1.props.ImageRectSize.Y * v3)
    end

    if a1.props.SliceCenter then
        v1.SliceCenter = Rect.new(a1.props.SliceCenter.Min.X * v3, a1.props.SliceCenter.Min.Y * v3, a1.props.SliceCenter.Max.X * v3, a1.props.SliceCenter.Max.Y * v3)

        if not a1.props.SliceScale then
            v1.SliceScale = 1 / v3
        else
            v1.SliceScale = a1.props.SliceScale / v3
        end
    end

    return Roact.createElement("ImageLabel", v1)
end

return Roact.forwardRef(function(a1, a2) -- Line: 77; upvalues: Roact (val), u22 (val), Cryo (val)
    return Roact.createElement(
        u22,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)