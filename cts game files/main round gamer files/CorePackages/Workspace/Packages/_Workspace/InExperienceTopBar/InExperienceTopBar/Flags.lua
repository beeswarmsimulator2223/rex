-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceTopBar.InExperienceTopBar.Flags
-- Decompile time: 2.24 ms

local Parent = script:FindFirstAncestor("InExperienceTopBar").Parent
local Enabled = (require(Parent.Chrome)).Enabled
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagAddUILessMode = SharedFlags.FFlagAddUILessMode
local FFlagFixBulkPurchaseTopBarObfuscation = SharedFlags.FFlagFixBulkPurchaseTopBarObfuscation
local CoreGuiCommon = require(Parent.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarSignalizeScreenSize = CoreGuiCommon.Flags.FFlagTopBarSignalizeScreenSize
local v1 = game:DefineFastFlag("TopBarSignalizeSetCores", false)
local v2 = game:DefineFastFlag("TopBarRefactor2", false)

return {
    FFlagExperienceAgeRatingBadge = game:DefineFastFlag("ExperienceAgeRatingBadge2", false),
    FFlagTopBarSignalizeSetCores = v1,
    FFlagTopBarRefactor = v2
        and FFlagFixBulkPurchaseTopBarObfuscation
            and Enabled()
                and FFlagTopBarSignalizeKeepOutAreas
                    and FFlagTopBarSignalizeMenuOpen
                        and FFlagTopBarSignalizeScreenSize
                            and FFlagEnableConsoleExpControls and not FFlagAddUILessMode,
}