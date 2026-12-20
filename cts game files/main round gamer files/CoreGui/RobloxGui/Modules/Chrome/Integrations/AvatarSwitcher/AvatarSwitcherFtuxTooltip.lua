-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.AvatarSwitcher.AvatarSwitcherFtuxTooltip
-- Decompile time: 1.31 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local CommonFtuxTooltip = require(Chrome.Integrations.CommonFtuxTooltip)
local u34 = game:DefineFastInt("AvatarSwitcherTooltipPriority", 3000)
local u40 = game:DefineFastString("AvatarSwitcherTooltipStorageKey", "AvatarSwitcherTooltipStorageKey")
local u46 = game:DefineFastInt("AvatarSwitcherTooltipShowDelay", 1000)
local u52 = game:DefineFastInt("AvatarSwitcherTooltipDismissDelay", 8500)

return function(a1)
    -- Line: 19
    -- upvalues: Service (val), Constants (val), useMappedSignal (val), CommonFtuxTooltip (val), u34 (val), u40 (val)
    -- upvalues: u46 (val), u52 (val)
    -- types: a1: table
    local v1 = Service:integrations()[Constants.AVATAR_SWITCHER_ID]
    return useMappedSignal(if not v1 then nil else v1.availability)
        == Service.AvailabilitySignal.Available
        and CommonFtuxTooltip({
            id = "AVATAR_SWITCHER_TOOLTIP",
            headerKey = "CoreScripts.FTUX.Heading.NewAvatarSwitcher",
            bodyKey = "CoreScripts.FTUX.Label.AvatarSwitcherDescription",
            priority = u34,
            isIconVisible = a1.visible,
            localStorageKey = u40,
            showDelay = u46,
            dismissDelay = u52,
        })
end