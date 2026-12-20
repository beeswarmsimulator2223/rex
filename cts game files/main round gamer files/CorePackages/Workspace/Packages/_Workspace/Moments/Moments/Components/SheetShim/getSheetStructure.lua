-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SheetShim.getSheetStructure
-- Decompile time: 1.60 ms

local function findBackdrop(a1) -- Line: 16; types: a1: userdata?
    local Backdrop
    local Parent = a1

    for i = 1, 3 do
        if Parent ~= nil and not Parent:IsA("LayerCollector") then
            Backdrop = Parent:FindFirstChild("Backdrop")

            if Backdrop ~= nil and Backdrop:IsA("GuiObject") then
                return Backdrop
            end

            continue
        end

        return nil
    end

    return nil
end

return function(a1) -- Line: 31; upvalues: findBackdrop (val); types: a1: userdata
    local ScrollingFrame = a1:FindFirstChildOfClass("ScrollingFrame")
    local SheetContainer = if ScrollingFrame == nil then
        nil
    else
        ScrollingFrame:FindFirstChild("SheetContainer")

    if ScrollingFrame ~= nil and SheetContainer ~= nil and SheetContainer:IsA("GuiObject") then
        return {
            kind = "bottom",
            sheet = a1,
            scroller = ScrollingFrame,
            container = SheetContainer,
            backdrop = findBackdrop(ScrollingFrame),
        }
    end

    return {
        kind = if a1.Position.X.Scale ~= 1 then "center" else "side",
        sheet = a1,
        backdrop = findBackdrop(a1.Parent),
    }
end