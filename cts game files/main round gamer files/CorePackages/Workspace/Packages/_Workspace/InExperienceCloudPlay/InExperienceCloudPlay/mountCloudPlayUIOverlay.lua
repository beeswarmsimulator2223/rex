-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.mountCloudPlayUIOverlay
-- Decompile time: 2.22 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local TransientUIOverlay = require(Parent.TransientUIOverlay)
local RestyleTimeLimitSnackbar = require(InExperienceCloudPlay.Components.RestyleTimeLimitSnackbar)
local showUnsuccessfulJoinSnackbar = require(InExperienceCloudPlay.showUnsuccessfulJoinSnackbar)
local u48 = game:DefineFastInt("CloudPlayUIOverlayDisplayOrder", 6)

return function()
    -- Line: 19
    -- upvalues: CoreGui (val), Localization (val), LocalizationService (val), ReactRoblox (val), React (val)
    -- upvalues: LocalizationProvider (val), Foundation (val), TransientUIOverlay (val), u48 (val)
    -- upvalues: RestyleTimeLimitSnackbar (val), showUnsuccessfulJoinSnackbar (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "InExperienceCloudPlay"
    Folder.Parent = CoreGui
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    local v2 = ReactRoblox.createRoot(Folder)

    v2:render(
        (React.createElement(
            LocalizationProvider,
            {localization = v1},
            {
                Foundation = React.createElement(
                    Foundation.FoundationProvider,
                    {colorMode = Foundation.Enums.ColorMode.Dark},
                    {
                        OverlayScreen = React.createElement(
                            TransientUIOverlay.OverlayScreen,
                            {displayOrder = u48}
                        ),
                        RestyleTimeLimitSnackbar = React.createElement(RestyleTimeLimitSnackbar),
                    }
                ),
            }
        ))
    )

    showUnsuccessfulJoinSnackbar(v1)

    return v2
end