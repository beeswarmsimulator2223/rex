-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.BadgeOver12
-- Decompile time: 2.63 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local useStyle = require(CorePackages.Packages.UIBlox).Core.Style.useStyle
local DataHydration = require(CorePackages.Workspace.Packages.DataHydration)
local getAgeRecommendationStore = DataHydration.Game.getAgeRecommendationStore
local DataStatus = DataHydration.DataHydrationTypes.DataStatus
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)

return function()
    -- Line: 17
    -- upvalues: useStyle (val), isSideSheetEnabled (val), React (val), getAgeRecommendationStore (val)
    -- upvalues: DataStatus (val), SignalsReact (val), AppFonts (val)
    local v1 = useStyle()
    local v2 = if not isSideSheetEnabled then
        UDim2.fromOffset(0, 2)
    else
        UDim2.fromOffset(-6, -2)
    local u15 = tostring(game.GameId)
    local v3 = {u15}
    local v4 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 24; upvalues: getAgeRecommendationStore (upval), u15 (val), DataStatus (upval)
                local v1 = getAgeRecommendationStore(a1).getAndFetchAgeRecommendation(u15)
                local v2 = v1.status(a1)

                if v2 == DataStatus.Failed then
                    return "12+"
                end

                if v2 == DataStatus.NotReady then
                    return nil
                end

                local v3 = v1.data(a1)
                local minimumAgeDisplay = v3 and v3.minimumAgeDisplay

                if minimumAgeDisplay then
                    return minimumAgeDisplay
                end

                return "12+"
            end,
            v3
        ))
    )

    if v4 == nil then
        return nil
    end

    return React.createElement(
        "TextLabel",
        {
            TextSize = 12,
            BackgroundTransparency = 0,
            LineHeight = 1.25,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = v2,
            Text = v4 or "12+",
            Font = AppFonts.default:getBold(),
            TextColor3 = v1.Theme.TextEmphasis.Color,
            BackgroundColor3 = v1.Theme.BackgroundUIContrast.Color,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 2),
                    PaddingBottom = UDim.new(0, 2),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                }
            ),
            Shape = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
        }
    )
end