-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.getCommentsVideoLift
-- Decompile time: 0.82 ms

local CommentsSheetSnapPoints = require(script.Parent.CommentsSheetSnapPoints)
return function(a1, a2) -- Line: 21; upvalues: CommentsSheetSnapPoints (val); types: a1: table, a2: table?
    if a1.sheetInset <= 0 then
        return nil
    end

    if a1.isKeyboardVisible and a2 ~= nil then
        return a2
    end

    local v1 = CommentsSheetSnapPoints[1] * a1.overlayHeight

    if v1 <= 0 then
        return nil
    end

    return {
        progress = math.min(a1.sheetInset / v1, 1),
        bandTop = a1.overlayTop,
        bandBottom = a1.overlayTop + a1.overlayHeight - v1,
    }
end