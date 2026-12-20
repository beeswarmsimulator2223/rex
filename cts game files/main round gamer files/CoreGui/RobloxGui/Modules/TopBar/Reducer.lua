-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer
-- Decompile time: 2.97 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local CrossExperience = require(CorePackages.Workspace.Packages.CrossExperience)
local createPersistenceMiddleware = CrossExperience.Middlewares.createPersistenceMiddleware
local FFlagTopBarSignalizeHealthBar = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeHealthBar
local GetFFlagEnableCrossExpVoice = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableCrossExpVoice
local Parent = script.Parent
local FFlagTopBarDeprecateCoreGuiRodux = require(Parent.Flags.FFlagTopBarDeprecateCoreGuiRodux)
local FFlagTopBarDeprecateChatRodux = require(Parent.Flags.FFlagTopBarDeprecateChatRodux)
local DisplayOptions = require(script.DisplayOptions)
local CoreGuiEnabled = require(script.CoreGuiEnabled)
local Health = require(script.Health)
local MoreMenu = require(script.MoreMenu)
local Chat = require(script.Chat)
local Respawn = require(script.Respawn)
local GameInfo = require(script.GameInfo)
local v1 = {displayOptions = DisplayOptions}
v1.coreGuiEnabled = if not FFlagTopBarDeprecateCoreGuiRodux then CoreGuiEnabled else nil
v1.health = if not FFlagTopBarSignalizeHealthBar then Health else nil
v1.moreMenu = MoreMenu
v1.chat = if not FFlagTopBarDeprecateChatRodux then Chat else nil
v1.respawn = Respawn
v1.gameInfo = GameInfo

if GetFFlagEnableCrossExpVoice() then
    local CrossExperienceVoice_2 = nil
    local v2 = (createPersistenceMiddleware({storeKey = CrossExperience.Constants.STORAGE_CEV_STORE_KEY})).restore()

    if v2 and v2.Squad and v2.Squad.CrossExperienceVoice then
        CrossExperienceVoice_2 = v2.Squad.CrossExperienceVoice
    end

    v1.Squad = Rodux.combineReducers({CrossExperienceVoice = CrossExperienceVoice.installReducer(CrossExperienceVoice_2)})
end

return (Rodux.combineReducers(v1))