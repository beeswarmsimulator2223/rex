-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.createInGameWhatsNewHost
-- Decompile time: 5.83 ms

local Parent = script:FindFirstAncestor("WhatsNew").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ensureWhatsNewStoreInitialized = require(script.Parent.store.ensureWhatsNewStoreInitialized)

require(script.Parent.registry.ScopeActions)

local WhatsNewScreenHost = require(script.Parent.components.WhatsNewScreenHost)
local LocalizationService = game:GetService("LocalizationService")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InGameWhatsNew"
ScreenGui.DisplayOrder = 16
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")
local u59 = nil

return {
    createInGameWhatsNewHost = function(a1)
        -- Line: 36
        -- upvalues: u59 (ref), ensureWhatsNewStoreInitialized (val), React (val), Foundation (val)
        -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val), ScreenGui (val)
        -- upvalues: WhatsNewScreenHost (val), ReactRoblox (val)
        -- types: a1: table
        if u59 ~= nil then
            return u59
        end

        ensureWhatsNewStoreInitialized.ensureWhatsNewStoreInitialized({scopeActions = a1.scopeActions})

        local u43 = React.createElement(
            Foundation.FoundationProvider,
            {colorMode = Foundation.Enums.ColorMode.Dark},
            {
                LocalizationProvider = React.createElement(
                    LocalizationProvider,
                    {
                        localization = Localization.new(LocalizationService.RobloxLocaleId),
                    },
                    {
                        Overlay = React.createElement(
                            Foundation.OverlayProvider,
                            {gui = ScreenGui},
                            {
                                Host = React.createElement(
                                    WhatsNewScreenHost,
                                    {
                                        screenScopeId = "InGame",
                                        isEnabled = true,
                                        scopeActions = a1.scopeActions,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
        local u47 = ReactRoblox.createRoot(ScreenGui)
        local success, err = pcall(function() -- Line: 65; upvalues: u47 (val), u43 (val)
            u47:render(u43)
        end)

        if not success then
            warn((("WhatsNew createInGameWhatsNewHost render failed: %*"):format(err)))
        end

        u59 = u47

        return u47
    end,
    resetForTests = function() -- Line: 77; upvalues: u59 (ref)
        u59 = nil
    end,
}