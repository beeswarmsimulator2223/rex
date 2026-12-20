-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.CommonIcon
-- Decompile time: 3.39 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local Constants = require(Chrome.ChromeShared.Unibar.Constants)

require(Chrome.ChromeShared.Service.ChromeUtils)

local SubMenuContext = require(Chrome.ChromeShared.Unibar.SubMenuContext)
local IconVariant = Foundation.Enums.IconVariant
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local FFlagTokenizeUnibarConstantsWithStyleProvider = (require(Chrome.ChromeShared.Flags)).FFlagTokenizeUnibarConstantsWithStyleProvider
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local useMappedSignal = Chrome_2.Hooks.useMappedSignal
local UnibarStyle = Chrome_2.UnibarStyle

local function isFoundationIconName(a1) -- Line: 27; upvalues: IconName (val)
    return IconName[a1] ~= nil
end

function CommonIconComponent(a1)
    -- Line: 33
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: useMappedSignal (val), useStyle (val), React (val), SubMenuContext (val), IconName (val)
    -- upvalues: Foundation (val), IconSize (val), IconVariant (val), Images (val), ImageSetLabel (val)
    local v1
    local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.ICON_SIZE
    else
        UnibarStyle.use().ICON_SIZE
    local v2 = a1.activeSignalValue and useMappedSignal(a1.activeSignalValue) or false
    local icon = a1.icon

    if v2 and a1.iconOn then
        icon = a1.iconOn
    end

    local v3 = useStyle()
    local v4 = React.useContext(SubMenuContext)
    local Color = v3.Theme.IconEmphasis.Color
    local Transparency = v3.Theme.IconEmphasis.Transparency

    if not (IconName[a1.icon] ~= nil) then
        if typeof(icon) == "string" and icon:sub(1, 11) ~= "rbxasset://" then
            icon = Images[icon]
        end

        local createElement_2 = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            Image = icon,
            Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
            ImageColor3 = Color,
        }
        v1 = if not v4 then
            Transparency
        else
            v4:map(function(a1) -- Line: 87; upvalues: Transparency (val)
                return Transparency + (1 - Transparency) * (1 - a1)
            end)
        v5.ImageTransparency = v1

        return createElement_2(ImageSetLabel, v5)
    end

    local v6 = if not v4 then
        {Color3 = Color, Transparency = Transparency}
    else
        v4:map(function(a1) -- Line: 56; upvalues: Color (val), Transparency (val)
            return {Color3 = Color, Transparency = Transparency + (1 - Transparency) * (1 - a1)}
        end)
    local createElement = React.createElement
    local Icon = Foundation.Icon
    v1 = {name = IconName[a1.icon], size = IconSize.Large, style = v6}
    local Filled = if not v2 then IconVariant.Regular else IconVariant.Filled
    v1.variant = Filled

    return createElement(Icon, v1)
end

function CommonIcon(a1, a2, a3) -- Line: 94; upvalues: React (val)
    return React.createElement(
        CommonIconComponent,
        {icon = a1, iconOn = a2, activeSignalValue = a3}
    )
end

return CommonIcon