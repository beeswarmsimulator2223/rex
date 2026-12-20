-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.HorizontalNav.Utils
-- Decompile time: 0.70 ms

return {
    shouldShowGradientsForScrollingFrame = function(a1) -- Line: 11; types: a1: userdata
        local X = a1.AbsoluteSize.X
        local Offset = a1.CanvasSize.X.Offset
        local X_2 = a1.CanvasPosition.X

        return X < Offset, X_2 > 20, X_2 + X < Offset - 20
    end,
}