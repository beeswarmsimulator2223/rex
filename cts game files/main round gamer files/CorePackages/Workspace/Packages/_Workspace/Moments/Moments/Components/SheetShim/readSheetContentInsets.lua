-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SheetShim.readSheetContentInsets
-- Decompile time: 1.59 ms

require(script.Parent.SheetShimTypes)
require(script.Parent.getSheetStructure)

return function(a1) -- Line: 7
    local sheet = a1.sheet
    local scroller = a1.scroller
    local container = a1.container

    if scroller ~= nil and container ~= nil then
        local v1 = scroller.CanvasSize.Y.Offset + container.Position.Y.Offset
        local Parent = sheet.Parent
        local Y = if Parent == nil then
            sheet.AbsoluteSize.Y
        else
            if not Parent:IsA("GuiBase2d") then
                sheet.AbsoluteSize.Y
            else
                Parent.AbsoluteSize.Y

        return {
            right = 0,
            bottom = math.clamp(scroller.CanvasPosition.Y - v1, 0, Y),
        }
    end

    if a1.kind == "side" then
        return {
            bottom = 0,
            right = math.clamp(-sheet.Position.X.Offset, 0, sheet.Size.X.Offset),
        }
    end

    return {bottom = 0, right = 0}
end