-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.EnhancedVideo.EnhancedVideo.starterScript
-- Decompile time: 4.95 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactRoblox = require(Parent_2.ReactRoblox)
local Foundation = require(Parent_2.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local Enums = Foundation.Enums
local AdLabel = require(Parent.interactivity.AdLabel)
local Localization = require(Parent_2.InExperienceLocales).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local EnhancedVideoStore = require(Parent.EnhancedVideoStore)
local dispatchEnhancedVideoConfig = require(Parent.dispatchEnhancedVideoConfig)
local u54 = require(Parent_2.Http).NetworkLayers.requestInternalWrapper(nil)

return function()
    -- Line: 28
    -- upvalues: Localization (val), LocalizationService (val), EnhancedVideoStore (val), u54 (val)
    -- upvalues: dispatchEnhancedVideoConfig (val), ReplicatedStorage (val), CoreGui (val), ReactRoblox (val)
    -- upvalues: React (val), LocalizationProvider (val), FoundationProvider (val), Enums (val), AdLabel (val)
    if game.CreatorType == Enum.CreatorType.Group and game.CreatorId == 427968160 then
        local v1 = Localization.new(LocalizationService.RobloxLocaleId)
        ;(EnhancedVideoStore(false).fetchInitialData(u54, game.GameId)):andThen(function(a1)
            -- Line: 35
            -- upvalues: dispatchEnhancedVideoConfig (upval)
            if a1 then
                dispatchEnhancedVideoConfig(a1)
            end
        end)

        local AdDisclosurePauseEvent = ReplicatedStorage:WaitForChild("AdDisclosurePauseEvent")
        local Folder = Instance.new("Folder")
        Folder.Name = "EnhancedVideoInteractivityControls"
        Folder.Parent = CoreGui

        ;(ReactRoblox.createRoot(Folder)):render(
            (React.createElement(
                "ScreenGui",
                {DisplayOrder = -5},
                {
                    LocalizationProvider = React.createElement(
                        LocalizationProvider,
                        {localization = v1},
                        {
                            FoundationProvider = React.createElement(
                                FoundationProvider,
                                {colorMode = Enums.ColorMode.Dark},
                                {
                                    AdLabel = React.createElement(
                                        AdLabel,
                                        {
                                            sendPauseEvent = function() -- Line: 58; upvalues: AdDisclosurePauseEvent (val)
                                                AdDisclosurePauseEvent:Fire()
                                            end,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ))
        )
    end
end