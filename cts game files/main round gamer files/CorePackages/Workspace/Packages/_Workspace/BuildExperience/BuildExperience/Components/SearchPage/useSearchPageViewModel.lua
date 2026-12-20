-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchPage.useSearchPageViewModel
-- Decompile time: 1.70 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Cryo = require(Parent.Cryo)

require(Parent.Promise)

local React = require(Parent.React)
require(BuildExperience.Components.SearchBar.SearchBarContainer)
require(script.Parent.SearchPageView)

local u25 = {AutomaticCanvasSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}
u25.CanvasSize = UDim2.new(1, 0, 1, 1)
u25.LayoutOrder = 2
u25.ScrollBarThickness = 0
u25.ScrollingDirection = Enum.ScrollingDirection.Y
u25.Size = UDim2.fromScale(1, 1)
u25[React.Tag] = "fill"

return function(a1, a2) -- Line: 42; upvalues: React (val), Cryo (val), u25 (val)
    local useMemo = React.useMemo
    local v1 = {a1.scrollingElementProps}

    return {
        children = a1.children,
        createFooter = a1.createFooter,
        onBack = a1.onBack,
        onCanvasPositionChangedCallback = a1.onCanvasPositionChangedCallback,
        onCanvasSizeChangedCallback = a1.onCanvasSizeChangedCallback,
        refresh = a1.refresh,
        scrollingElementProps = useMemo(
            function() -- Line: 43; upvalues: Cryo (upval), u25 (upval), a1 (val)
                return Cryo.Dictionary.join(
                    u25,
                    a1.scrollingElementProps or {}
                )
            end,
            v1
        ),
        scrollingFrameRef = a2,
        searchBarProps = a1.searchBarProps,
        showEmptyState = a1.showEmptyState,
    }
end