-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutNavigationList
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FlyoutNavigationItem = require(script.Parent.FlyoutNavigationItem)

return function(a1)
    -- Line: 16
    -- upvalues: useTokens (val), React (val), FlyoutNavigationItem (val)
    -- types: a1: table
    local u2 = useTokens()
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        },
        (React.useMemo(
            function() -- Line: 18; upvalues: React (upval), u2 (val), a1 (val), FlyoutNavigationItem (upval)
                local v1 = {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, u2.Gap.Small),
                        }
                    ),
                }

                for i, v in ipairs(a1.navigationItems) do
                    if v and v.textKey then
                        v1[v.itemType] = (React.createElement(
                            FlyoutNavigationItem,
                            {
                                item = v,
                                layoutOrder = i,
                                closeDrawer = a1.closeDrawer,
                                buildCreatorWebNavUrl = a1.buildCreatorWebNavUrl,
                            }
                        ))
                    end
                end

                return v1
            end,
            {
                a1.navigationItems,
                a1.buildCreatorWebNavUrl,
                a1.closeDrawer,
                u2.Gap.Small,
            }
        ))
    )
end