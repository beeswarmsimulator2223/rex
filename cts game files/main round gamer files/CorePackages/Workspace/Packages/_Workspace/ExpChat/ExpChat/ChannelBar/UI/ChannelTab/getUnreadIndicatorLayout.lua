-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChannelBar.UI.ChannelTab.getUnreadIndicatorLayout
-- Decompile time: 1.23 ms

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 9
    -- types: a1: boolean, a2: boolean, a3: number?, a4: number?, a5: number, a6: number, a7: number
    if a1 and not a2 and a3 ~= nil and a4 ~= nil then
        local v1
        local v2 = math.max(0, a3 - a5 * 2)
        local v3 = a6 + a7
        local v4 = if not (v2 < a4 + v3 * 2) then (a3 - a4) / 2 else a5 + v3

        return {
            isPinned = v1,
            textLeft = v4,
            textWidth = math.min(a4, if not v1 then v2 else math.max(0, v2 - v3)),
        }
    end

    return nil
end