-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.getSharedVariants
-- Decompile time: 4.57 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Constants = require(Foundation.Constants)
local Dash = require(Parent.Dash)

require(Foundation.Components.Types)

local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)

require(Foundation.Enums.StateLayerMode)
require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local InputSize = require(Foundation.Enums.InputSize)

local function toStroke(a1) -- Line: 40
    return {Color = a1.Color3, Transparency = a1.Transparency}
end

local function createButtonVariantStyles(a1, a2, a3)
    -- Line: 48
    -- upvalues: ColorNamespace (val), Dash (val), Constants (val)
    -- types: a3: boolean?
    local Border, v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for i in ColorNamespace, v7, v8 do
        v5 = v9[i]
        v1 = if type(v10) ~= "table" then v5[v10] else {Foreground = Dash.get(v5, v10)}
        v2 = {}
        v3 = {style = v1.Background}

        if not v1.Border then
            v4 = nil
        else
            Border = v1.Border
            v4 = {Color = Border.Color3, Transparency = Border.Transparency}
        end

        v3.stroke = v4
        v3.stateLayer = {mode = Constants.COLOR_NAMESPACE_TO_STATE_LAYER_MODE[v11 or false][i]}
        v2.container = v3
        v2.content = {style = v1.Foreground}
        v6[i] = v2
    end

    return v6
end

local function getButtonTypes(a1) -- Line: 89; upvalues: ButtonVariant (val), createButtonVariantStyles (val)
    local v1 = {}
    v1[ButtonVariant.Utility] = (createButtonVariantStyles(a1, "ActionUtility"))
    v1[ButtonVariant.Standard] = (createButtonVariantStyles(a1, "ActionStandard"))
    v1[ButtonVariant.Emphasis] = (createButtonVariantStyles(a1, "ActionEmphasis"))
    v1[ButtonVariant.Alert] = (createButtonVariantStyles(a1, "ActionAlert"))
    v1[ButtonVariant.SubEmphasis] = (createButtonVariantStyles(a1, "ActionSubEmphasis", true))
    v1[ButtonVariant.SoftEmphasis] = (createButtonVariantStyles(a1, "ActionSoftEmphasis"))
    v1[ButtonVariant.Subtle] = (createButtonVariantStyles(a1, "ActionSubtle"))
    v1[ButtonVariant.Text] = (createButtonVariantStyles(
        a1,
        {"Content", "Emphasis"}
    ))
    v1[ButtonVariant.Link] = (createButtonVariantStyles(
        a1,
        {"Content", "Link"}
    ))
    v1[ButtonVariant.OverMedia] = (createButtonVariantStyles(a1, "ActionOverMedia", true))

    return v1
end

local function getSizes(a1) -- Line: 106; upvalues: InputSize (val)
    local v1 = {}
    v1[InputSize.XSmall] = {container = {radius = a1.Radius.Small, height = a1.Size.Size_600}}
    v1[InputSize.Small] = {container = {radius = a1.Radius.Medium, height = a1.Size.Size_800}}
    v1[InputSize.Medium] = {container = {radius = a1.Radius.Medium, height = a1.Size.Size_1000}}
    v1[InputSize.Large] = {container = {radius = a1.Radius.Medium, height = a1.Size.Size_1200}}

    return v1
end

return function(a1) -- Line: 123; upvalues: getSizes (val), getButtonTypes (val)
    return {sizes = getSizes(a1), types = getButtonTypes(a1)}
end