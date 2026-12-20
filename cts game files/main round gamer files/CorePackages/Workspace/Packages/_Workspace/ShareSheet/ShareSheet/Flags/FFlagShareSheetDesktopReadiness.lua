-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Flags.FFlagShareSheetDesktopReadiness
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
return game:DefineFastFlag("ShareSheetDesktopReadiness3", false)
    and require(Parent.SharedFlags).FFlagAppCompositionContainerWidth
        and require(script.Parent.FFlagShareSheetOmitsEmptyActions)