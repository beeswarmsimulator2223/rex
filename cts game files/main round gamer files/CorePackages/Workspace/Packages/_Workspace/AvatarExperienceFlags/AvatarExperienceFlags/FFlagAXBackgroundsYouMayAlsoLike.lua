-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundsYouMayAlsoLike
-- Decompile time: 0.90 ms

local FFlagAXBackgroundsCustomizeHydration = require(script.Parent.FFlagAXBackgroundsCustomizeHydration)
local FFlagAXCatalogBackgroundsSupport = require(script.Parent.FFlagAXCatalogBackgroundsSupport)
local FFlagAXBackgroundsEndTryOnOnSelect = require(script.Parent.FFlagAXBackgroundsEndTryOnOnSelect)
local FFlagAXSlotsScrollAwayOnlyWithSlots = require(script.Parent.FFlagAXSlotsScrollAwayOnlyWithSlots)
local v1 = game:DefineFastFlag("AXBackgroundsYouMayAlsoLike", false)

return FFlagAXBackgroundsCustomizeHydration
    and FFlagAXCatalogBackgroundsSupport
        and FFlagAXBackgroundsEndTryOnOnSelect and FFlagAXSlotsScrollAwayOnlyWithSlots and v1