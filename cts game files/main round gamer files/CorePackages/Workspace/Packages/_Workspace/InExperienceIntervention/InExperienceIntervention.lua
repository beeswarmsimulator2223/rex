-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention
-- Decompile time: 7.68 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent
local UIBlox = require(Parent.UIBlox)
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Images = UIBlox.App.ImageSet.Images
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local Roact = require(Parent.Roact)
local Foundation = require(Parent.Foundation)
local AppStyleProvider = require(Parent.UIBlox).App.Style.AppStyleProvider
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local InExperienceInterventionContainer = require(script.InExperienceInterventionContainer)
local FoundationProvider = Foundation.FoundationProvider
local InterventionPlacement = require(Parent.InterventionShared).Contexts.InterventionPlacement
local Constants = require(Parent.InterventionShared).Utils.Constants
local u68 = {}
local v1 = game:DefineFastFlag("FFlagTimeoutRemoteEvent", false)
local u80 = game:DefineFastInt("InExperienceInterventionDisplayOrder", 6)

if v1 then
    (RobloxReplicatedStorage:WaitForChild("TimeoutChatAttempt", (1 / 0))).OnClientEvent:Connect(function(a1, a2)
        -- Line: 31
        -- upvalues: NotificationModalsManager (val), Images (val)
        NotificationModalsManager.SetUIBloxToast({
            toastTitle = "Test Chat Timeout RemoteEvent",
            iconImage = Images["icons/status/error_large"],
            toastSubtitle = ("startTime: %*, duration: %*"):format(a1, a2),
            sequenceNumber = DateTime.now().UnixTimestamp,
            iconSize = Vector2.new(36, 36),
        })
    end)
end

function u68.new()
    -- Line: 42
    -- upvalues: u68 (val), Roact (val), u80 (val), LayerCollectorProvider (val), LocalizationProvider (val)
    -- upvalues: Localization (val), LocalizationService (val), InterventionPlacement (val), Constants (val)
    -- upvalues: FoundationProvider (val), AppStyleProvider (val), InExperienceInterventionContainer (val)
    -- upvalues: CoreGui (val)
    local v1 = setmetatable(
        {},
        u68
    )
    v1.root = Roact.createElement(
        "ScreenGui",
        {DisplayOrder = u80},
        {
            LayerCollectorProvider = Roact.createElement(
                LayerCollectorProvider,
                {},
                {
                    LocalizationProvider = Roact.createElement(
                        LocalizationProvider,
                        {
                            localization = Localization.new(LocalizationService.RobloxLocaleId),
                        },
                        {
                            InterventionPlacementProvider = Roact.createElement(
                                InterventionPlacement.Provider,
                                {value = Constants.InterventionPlacementType.InExperience},
                                {
                                    FoundationProvider = Roact.createElement(
                                        FoundationProvider,
                                        {colorMode = "Dark"},
                                        {
                                            StyleProvider = Roact.createElement(
                                                AppStyleProvider,
                                                {style = {themeName = "dark", fontName = "gotham"}},
                                                {Container = Roact.createElement(
                                                    InExperienceInterventionContainer,
                                                    {}
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    v1.element = Roact.mount(v1.root, CoreGui, "InExperienceInterventionApp")

    return v1
end

return u68.new()