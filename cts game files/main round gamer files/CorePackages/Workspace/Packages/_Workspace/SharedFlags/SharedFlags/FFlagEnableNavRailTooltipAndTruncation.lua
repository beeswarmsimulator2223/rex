-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableNavRailTooltipAndTruncation
-- Decompile time: 0.79 ms

local FFlagUIBloxAddNavigationTabTooltipAndTruncation = (require(script.Parent.UIBlox)).FFlagUIBloxAddNavigationTabTooltipAndTruncation
return game:DefineFastFlag("EnableNavRailTooltipAndTruncation", false)
    and FFlagUIBloxAddNavigationTabTooltipAndTruncation