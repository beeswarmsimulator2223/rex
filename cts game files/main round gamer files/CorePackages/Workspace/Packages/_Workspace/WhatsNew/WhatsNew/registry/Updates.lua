-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.registry.Updates
-- Decompile time: 4.41 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Constants = require(WhatsNew.Constants)

require(WhatsNew.Types)

local Foundation = require(WhatsNew.Parent.Foundation)
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local isSideSheetEnabled = require(WhatsNew.Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local v1 = game:DefineFastString("RoseWhatsNewTourPublishedTime", "2026-11-18T00:00:00Z")
local v2 = game:DefineFastString("RoseWhatsNewTourDisabledTime", "2027-02-01T00:00:00Z")

return {
    constants = Constants.DEFAULT,
    scopeTours = {
        InGame = {id = "InGame"},
        TiltMenu = {
            id = "TiltMenu",
            parentScopeId = "InGame",
            anchorId = "nine_dot",
            openActionKey = "OpenTiltMenu",
            closeActionKey = "CloseTiltMenu",
            onboardingTitle = "CoreScripts.FTUX.Heading.NewTiltOnboarding",
            onboardingText = "CoreScripts.FTUX.Label.NewTiltOnboarding",
            align = PopoverAlign.Start,
        },
    },
    whatsNew = {
        {
            id = "UnifiedMenu",
            scopeId = "InGame",
            anchorId = "nine_dot",
            completeOnOpenActionKey = "OpenTiltMenu",
            title = "CoreScripts.FTUX.Heading.UnifiedMenuEntrypointUpdate",
            text = "CoreScripts.FTUX.Label.UnifiedMenuEntrypointUpdate",
            icon = "",
            enabled = isSideSheetEnabled,
            align = PopoverAlign.Start,
            publishedTime = v1,
            disabledTime = v2,
        },
    },
    onboarding = {
        {
            id = "TopBar",
            scopeId = "InGame",
            anchorId = "chat",
            title = "CoreScripts.FTUX.Heading.SocialOnboarding",
            text = "CoreScripts.FTUX.Label.SocialOnboarding",
            icon = "",
            enabled = true,
            align = PopoverAlign.Start,
            publishedTime = v1,
            disabledTime = v2,
        },
        {
            id = "SideSheet",
            scopeId = "TiltMenu",
            anchorId = "sideSheet",
            title = "CoreScripts.FTUX.Heading.SideSheetUpdate",
            text = "CoreScripts.FTUX.Label.SideSheetOnboarding",
            icon = "",
            enabled = isSideSheetEnabled,
            side = PopoverSide.Right,
            align = PopoverAlign.Center,
            publishedTime = v1,
            disabledTime = v2,
        },
        {
            id = "LeaveRespawn",
            scopeId = "TiltMenu",
            anchorId = "LeaveRespawn",
            title = "CoreScripts.FTUX.Heading.LeaveRespawn",
            text = "CoreScripts.FTUX.Label.LeaveRespawn",
            icon = "",
            enabled = isSideSheetEnabled,
            side = PopoverSide.Right,
            align = PopoverAlign.End,
            publishedTime = v1,
            disabledTime = v2,
        },
    },
}