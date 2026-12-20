-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi.getSafeAreaSize
-- Decompile time: 2.82 ms

local Parent = script.Parent.Parent
local ArgCheck = require(Parent.ArgCheck)
local Display = require(Parent.Display)
local FFlagExtendScrollingFramesBySafeInsets = (require(Parent.SharedFlags)).FFlagExtendScrollingFramesBySafeInsets

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: ArgCheck (val), FFlagExtendScrollingFramesBySafeInsets (val), Display (val)
    -- types: a3: boolean?
    assert(typeof(a1) == "Vector2", "getSafeAreaSize expects screenSize to be a Vector2")
    assert(type(a2) == "table", "getSafeAreaSize expects guiInset to be a table")
    ArgCheck.isNonNegativeNumber(a2.left, "getSafeAreaSize: guiInset.left")
    ArgCheck.isNonNegativeNumber(a2.right, "getSafeAreaSize: guiInset.right")
    ArgCheck.isNonNegativeNumber(a2.top, "getSafeAreaSize: guiInset.top")
    ArgCheck.isNonNegativeNumber(a2.bottom, "getSafeAreaSize: guiInset.bottom")

    local v1 = a1.X - a2.left - a2.right
    local v2 = a1.Y - a2.top - a2.bottom

    if a3 then
        ArgCheck.isNonNegativeNumber(v1, "getSafeAreaSize: safeAreaWidth")
        ArgCheck.isNonNegativeNumber(v2, "getSafeAreaSize: safeAreaHeight")

        return UDim2.new(0, v1, 0, v2)
    end

    if FFlagExtendScrollingFramesBySafeInsets then
        local v3 = Display.GetDisplayStore().getDeviceSafePadding()
        v1 = v1 - (v3.left + v3.right)
        v2 = v2 - (v3.top + v3.bottom)
    end

    ArgCheck.isNonNegativeNumber(v1, "getSafeAreaSize: safeAreaWidth")
    ArgCheck.isNonNegativeNumber(v2, "getSafeAreaSize: safeAreaHeight")

    return UDim2.new(0, v1, 0, v2)
end