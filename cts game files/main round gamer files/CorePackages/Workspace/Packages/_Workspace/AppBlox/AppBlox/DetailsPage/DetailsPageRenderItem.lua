-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageRenderItem
-- Decompile time: 4.36 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local UIBlox = require(Parent.UIBlox)
local GuiService = game:GetService("GuiService")
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind

require(script.Parent.Types)

local React = require(Parent.React)

local function onSelectionGained(a1) -- Line: 21; upvalues: GuiService (val); types: a1: userdata
    GuiService:Select(a1)
end

return function(a1)
    -- Line: 25
    -- upvalues: React (val), useSelectionCursor (val), CursorKind (val), onSelectionGained (val)
    -- types: a1: table
    local item = a1.item
    local safeArea = a1.safeArea
    local itemPadding = a1.itemPadding
    local useMemo = React.useMemo
    local v1 = {item.renderComponent}
    local v2 = useMemo(
        function() -- Line: 30; upvalues: item (val)
            return item.renderComponent()
        end,
        v1
    )
    local v3, u14 = React.useBinding(0)

    return React.createElement(
        "CanvasGroup",
        {
            key = item.key,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ref = React.useRef(nil),
            [React.Change.AbsolutePosition] = React.useCallback(
                function(a1)
                    -- Line: 37
                    -- upvalues: safeArea (val), itemPadding (val), u14 (val)
                    -- types: a1: userdata
                    local v1 = a1:FindFirstAncestorOfClass("ScrollingFrame")

                    if v1 == nil then
                        return nil
                    end

                    local v2 = a1.AbsolutePosition.Y - v1.AbsolutePosition.Y
                        - safeArea.Y
                    local v3 = -(a1.AbsoluteSize.Y + itemPadding)

                    if not (v2 < 1) or not (v3 < v2 + safeArea.Y + 1) then
                        u14(0)
                    else
                        u14(v2 / v3)
                    end

                    return nil
                end,
                {safeArea, itemPadding}
            ),
            ["GroupTransparency"] = v3,
            ["BackgroundTransparency"] = 1,
            ["Selectable"] = item.useSelectionBumper,
            ["SelectionImageObject"] = useSelectionCursor(CursorKind.Invisible),
            [React.Event.SelectionGained] = onSelectionGained,
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, safeArea.X),
                    PaddingRight = UDim.new(0, safeArea.X),
                }
            ),
            View = v2,
        }
    )
end