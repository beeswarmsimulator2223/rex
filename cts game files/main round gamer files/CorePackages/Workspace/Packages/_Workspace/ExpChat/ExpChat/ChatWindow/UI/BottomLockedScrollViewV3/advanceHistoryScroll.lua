-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.BottomLockedScrollViewV3.advanceHistoryScroll
-- Decompile time: 0.77 ms

return function(a1, a2, a3) -- Line: 7; types: a1: table, a2: number, a3: number
    local canvasHeight = a1.canvasHeight
    local v1 = if not canvasHeight then 0 else a2 - canvasHeight
    local v2 = a1.historicalCount < a3
    a1.canvasHeight = a2
    a1.historicalCount = a3

    if v2 and v1 > 0 then
        return v1
    end

    return 0
end