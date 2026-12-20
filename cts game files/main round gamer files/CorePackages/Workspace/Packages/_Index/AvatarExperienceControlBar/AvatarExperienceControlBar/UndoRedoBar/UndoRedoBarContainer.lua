-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.UndoRedoBar.UndoRedoBarContainer
-- Decompile time: 0.94 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)

require(AvatarExperienceControlBar.ControlBarTypes)

local useUndoRedoBarViewModel = require(script.Parent.useUndoRedoBarViewModel)
local IconOnlyMenu = require(AvatarExperienceControlBar.Components.IconOnlyMenu)
local BaseControlBarContainer = require(AvatarExperienceControlBar.BaseControlBarContainer)
local FFlagAXResetAvatarButton = (require(Parent.AvatarExperienceFlags)).FFlagAXResetAvatarButton

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: useUndoRedoBarViewModel (val), FFlagAXResetAvatarButton (val), React (val)
    -- upvalues: BaseControlBarContainer (val), IconOnlyMenu (val)
    -- types: a1: table
    local v1 = useUndoRedoBarViewModel()

    if FFlagAXResetAvatarButton then
        return (React.createElement(
            BaseControlBarContainer,
            {
                config = v1.items,
                onActiveMenuItemChanged = function() -- Line: 24
                end,
                LayoutOrder = a1.LayoutOrder,
            }
        ))
    end

    return (React.createElement(
        IconOnlyMenu,
        {
            items = v1.items,
            direction = if not a1.direction then "horizontal" else a1.direction,
            LayoutOrder = a1.LayoutOrder,
        }
    ))
end)