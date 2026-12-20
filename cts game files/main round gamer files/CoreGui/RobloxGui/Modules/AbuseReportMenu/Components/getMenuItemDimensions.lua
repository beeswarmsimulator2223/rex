-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.getMenuItemDimensions
-- Decompile time: 0.78 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)
local useStyle = require(CorePackages.Packages.UIBlox).Core.Style.useStyle

function getMenuItemDimensions(a1) -- Line: 9; upvalues: useStyle (val), Constants (val)
    local v1 = useStyle()

    if a1 < Constants.SmallLayoutThreshold then
        return {
            LeftWidth = Constants.LeftContainerWidthSmall,
            RightWidth = Constants.RightContainerWidthSmall,
            TextSize = Constants.FieldLabelSizeSmall,
        }
    end

    return {
        LeftWidth = v1.Tokens.Size.Size_2000 * 3,
        RightWidth = v1.Tokens.Size.Size_2000 * 4,
        TextSize = v1.Tokens.FontSize.FontSize_400,
    }
end

return getMenuItemDimensions