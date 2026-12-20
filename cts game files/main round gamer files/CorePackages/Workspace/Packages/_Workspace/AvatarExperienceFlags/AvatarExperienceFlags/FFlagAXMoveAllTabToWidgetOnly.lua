-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXMoveAllTabToWidgetOnly
-- Decompile time: 0.35 ms

local FFlagAXRootRFYMigration = require(script.Parent.FFlagAXRootRFYMigration)
local FFlagAXPassScreenSizeToWidgetApi = require(script.Parent.FFlagAXPassScreenSizeToWidgetApi)

return FFlagAXRootRFYMigration
    and FFlagAXPassScreenSizeToWidgetApi and game:DefineFastFlag("AXMoveAllTabToWidgetOnly5", false)