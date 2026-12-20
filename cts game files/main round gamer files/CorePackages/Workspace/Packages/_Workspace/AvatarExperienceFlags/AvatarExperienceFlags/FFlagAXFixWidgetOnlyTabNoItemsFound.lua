-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXFixWidgetOnlyTabNoItemsFound
-- Decompile time: 1.39 ms

local FFlagAXRootRFYMigration = require(script.Parent.FFlagAXRootRFYMigration)
local FFlagAXMoveAllTabToWidgetOnly = require(script.Parent.FFlagAXMoveAllTabToWidgetOnly)

return FFlagAXRootRFYMigration
    and FFlagAXMoveAllTabToWidgetOnly and game:DefineFastFlag("AXFixWidgetOnlyTabNoItemsFound", false)