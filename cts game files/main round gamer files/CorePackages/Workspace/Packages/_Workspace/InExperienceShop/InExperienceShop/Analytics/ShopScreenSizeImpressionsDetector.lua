-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.ShopScreenSizeImpressionsDetector
-- Decompile time: 2.07 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)
local getShopImpressionsViewportBounds = (require(script.Parent.getShopViewportBounds)).getShopImpressionsViewportBounds
local ShopImpressionsDetector = require(script.Parent.ShopImpressionsDetector)
local u23 = Vector2.new(1920, 1080)

return function(a1)
    -- Line: 22
    -- upvalues: u23 (val), React (val), getShopImpressionsViewportBounds (val), ShopImpressionsDetector (val)
    -- types: a1: table
    local CurrentCamera = workspace.CurrentCamera
    local u9, u10 = React.useState(if not CurrentCamera then u23 else CurrentCamera.ViewportSize)

    React.useEffect(
        function() -- Line: 27; upvalues: u10 (val)
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera == nil then
                return function() -- Line: 30
                end
            end

            local u10_2 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 33
                -- upvalues: u10 (upval), CurrentCamera (val)
                u10(CurrentCamera.ViewportSize)
            end)

            return function() -- Line: 37; upvalues: u10_2 (val)
                u10_2:Disconnect()
            end
        end,
        {}
    )

    return React.createElement(
        ShopImpressionsDetector,
        {
            parentRef = a1.parentRef,
            onRequestImpressionsSignal = a1.onRequestImpressionsSignal,
            getViewPortBounds = React.useCallback(
                function() -- Line: 42; upvalues: a1 (val), getShopImpressionsViewportBounds (upval), u9 (val)
                    return getShopImpressionsViewportBounds(u9, if not a1.parentRef then nil else a1.parentRef.current)
                end,
                {a1.parentRef, u9}
            ),
            pageFilter = a1.pageFilter,
            collectObjectsFunc = a1.collectObjectsFunc,
            filterImpressionFunc = a1.filterImpressionFunc,
            onImpressionsDetected = a1.onImpressionsDetected,
            scanDebounceSeconds = a1.scanDebounceSeconds,
        }
    )
end