-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.DetailsDescription
-- Decompile time: 2.96 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Parent = script.Parent.Parent
local Colors = require(Parent.Colors)
local UtilityFunctions = require(Parent.UtilityFunctions)
local v1 = Roact.PureComponent:extend("DetailsDescription")

function v1:setText() -- Line: 18; upvalues: UtilityFunctions (val)
    local assetInfo = self.props.assetInfo or {}
    local v1 = assetInfo.parentBundleId ~= nil
    local bundleInfo = self.props.bundleInfo or {}

    if not v1 then
        if assetInfo then
            self.description = assetInfo.description or ""
        end

        return
    end

    local v2 = UtilityFunctions.getBundleId(assetInfo)

    if not bundleInfo[v2] then
        return
    end

    self.description = bundleInfo[v2].description or ""
end

function v1.init(a1) -- Line: 34; upvalues: Roact (val)
    a1.description = ""
    a1.descriptionRef = Roact.createRef()
end

function v1.render(a1) -- Line: 39; upvalues: Roact (val), AppFonts (val), Colors (val)
    a1:setText()

    local v1 = a1:calculateSize()
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.new(1, -20, 0, v1),
        Text = a1.description or "",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextSize = 16,
        TextWrapped = true,
        Font = AppFonts.default:getDefault(),
        TextColor3 = Colors.White,
    }
    v2[Roact.Ref] = a1.descriptionRef

    return createElement("TextLabel", v2)
end

function v1:calculateSize() -- Line: 58; upvalues: TextService (val), AppFonts (val)
    if self.descriptionRef.current and self.props.assetInfo then
        return TextService:GetTextSize(self.description, 16, AppFonts.default:getDefault(), (Vector2.new(self.descriptionRef.current.AbsoluteSize.X, 5000))).Y
    end
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 70
    return {
        view = a1.view,
        assetInfo = a1.assets[a1.detailsInformation.assetId],
        detailsInformation = a1.detailsInformation,
        bundleInfo = a1.bundles,
    }
end)(v1)