-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagLuaAppEdpMediaGalleryRedesignTelemetry
-- Decompile time: 1.12 ms

local FFlagLuaAppDesktopMediaGalleryTelemetry = require(script.Parent.FFlagLuaAppDesktopMediaGalleryTelemetry)
local FFlagLuaAppEdpMediaGalleryRedesign = require(script.Parent.FFlagLuaAppEdpMediaGalleryRedesign)

return FFlagLuaAppDesktopMediaGalleryTelemetry
    and FFlagLuaAppEdpMediaGalleryRedesign
        and game:DefineFastFlag("LuaAppEdpMediaGalleryRedesignTelemetry", false)