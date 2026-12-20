-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiFeedItem
-- Decompile time: 2.89 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local useImpressionsTagger = require(Parent.Impressions).useImpressionsTagger
local FFlagAppPageShellScrollToTopFocus = (require(Parent.SharedFlags)).FFlagAppPageShellScrollToTopFocus

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: React (val), FFlagAppPageShellScrollToTopFocus (val), useImpressionsTagger (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1 = nil

    if FFlagAppPageShellScrollToTopFocus then
        local useCallback = React.useCallback
        local v2 = {a1.defaultFocusRef}
        v1 = useCallback(
            function(a1_2) -- Line: 24; upvalues: u4 (val), a1 (val); types: a1_2: userdata?
                u4.current = a1_2

                if type(a1.defaultFocusRef) == "function" then
                    a1.defaultFocusRef(a1_2)
                    return
                end

                if type(a1.defaultFocusRef) == "table" then
                    a1.defaultFocusRef.current = a1_2
                end
            end,
            v2
        )
    end

    useImpressionsTagger(u4, a1.impressionsTag, a1.index)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SelectionGroup = true,
            ref = if not FFlagAppPageShellScrollToTopFocus then u4 else v1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            SelectionBehaviorLeft = a1.selectionBehaviorLeft,
            SelectionBehaviorRight = a1.selectionBehaviorRight,
            LayoutOrder = a1.layoutOrder,
            ZIndex = a1.zIndex,
        },
        a1.children
    )
end)