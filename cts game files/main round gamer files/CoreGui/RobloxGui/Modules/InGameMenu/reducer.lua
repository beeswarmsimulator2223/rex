-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer
-- Decompile time: 7.09 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.InGameMenuDependencies).Cryo
local Parent = script.Parent
local SetMenuOpen = require(Parent.Actions.SetMenuOpen)
local SetMainPageMoreMenuOpen = require(Parent.Actions.SetMainPageMoreMenuOpen)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local SetScreenSize = require(Parent.Actions.SetScreenSize)
local StartLeavingGame = require(Parent.Actions.StartLeavingGame)
local CancelLeavingGame = require(Parent.Actions.CancelLeavingGame)
local SetControlLayout = require(Parent.Actions.SetControlLayout)
local SetRespawning = require(Parent.Actions.SetRespawning)
local SetCurrentZone = require(Parent.Actions.SetCurrentZone)
local SetControllerBarHeight = require(Parent.Actions.SetControllerBarHeight)
local DecrementControllerBar = require(Parent.Actions.DecrementControllerBar)
local IncrementControllerBar = require(Parent.Actions.IncrementControllerBar)
local navigationReducer = require(script.navigationReducer)
local respawn = require(script.respawn)
local invites = require(script.invites)
local gameInfo = require(script.gameInfo)
local report = require(script.report)
local friends = require(script.friends)
local displayOptions = require(script.displayOptions)
local nativeClosePrompt = require(script.nativeClosePrompt)
local voiceState = require(Parent.Parent.VoiceChat.Reducers.voiceState)
local Constants = require(Parent.Resources.Constants)
local Controls = require(Parent.Resources.Controls)
local u106 = {}

u106[SetMenuOpen.name] = function(a1, a2) -- Line: 36; upvalues: Cryo (val)
    local v1 = nil

    if not a2.isMenuOpen then
        v1 = false
    end

    return Cryo.Dictionary.join(
        a1,
        {
            isMenuOpen = a2.isMenuOpen,
            isMainPageMoreMenuOpen = v1,
            currentZone = if a1.isMenuOpen == a2.isMenuOpen then nil else 1,
        }
    )
end

u106[SetMainPageMoreMenuOpen.name] = function(a1, a2) -- Line: 49; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {isMainPageMoreMenuOpen = a2.isMainPageMoreMenuOpen}
    )
end

u106[StartLeavingGame.name] = function(a1, a2) -- Line: 54; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {leavingGame = true}
    )
end

u106[CancelLeavingGame.name] = function(a1, a2) -- Line: 59; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {leavingGame = false}
    )
end

u106[SetCurrentPage.name] = function(a1, a2) -- Line: 64; upvalues: Cryo (val), Constants (val)
    return Cryo.Dictionary.join(
        a1,
        {
            isMainPageMoreMenuOpen = false,
            menuPage = a2.newPage,
            currentZone = if a2.newPage ~= Constants.InitalPageKey then 1 else 0,
        }
    )
end

u106[SetControlLayout.name] = function(a1, a2) -- Line: 72; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {controlLayout = a2.controlLayout}
    )
end

u106[SetScreenSize.name] = function(a1, a2) -- Line: 79; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {screenSize = a2.newScreenSize}
    )
end

u106[SetRespawning.name] = function(a1, a2) -- Line: 84; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            isMainPageMoreMenuOpen = if not a2.respawning then a1.isMainPageMoreMenuOpen else false,
        }
    )
end

u106[SetCurrentZone.name] = function(a1, a2) -- Line: 96; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {currentZone = a2.zone}
    )
end

u106[SetControllerBarHeight.name] = function(a1, a2) -- Line: 101; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {controllerBarHeight = a2.controllerBarHeight}
    )
end

u106[IncrementControllerBar.name] = function(a1, a2) -- Line: 106; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {controllerBarCount = a1.controllerBarCount + 1}
    )
end

u106[DecrementControllerBar.name] = function(a1, a2) -- Line: 111; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {controllerBarCount = a1.controllerBarCount - 1}
    )
end

return function(a1, a2)
    -- Line: 118
    -- upvalues: Controls (val), Constants (val), invites (val), respawn (val), gameInfo (val), friends (val)
    -- upvalues: displayOptions (val), nativeClosePrompt (val), u106 (val), navigationReducer (val), voiceState (val)
    -- upvalues: report (val)
    if a1 == nil then
        a1 = {
            isMenuOpen = false,
            leavingGame = false,
            recording = false,
            isMainPageMoreMenuOpen = false,
            controllerBarHeight = 0,
            controllerBarCount = 0,
            controlLayout = Controls.ControlLayouts.KEYBOARD,
            menuPage = Constants.defaultPageKey,
            invites = invites(nil, a2),
            respawn = respawn(nil, a2),
            gameInfo = gameInfo(nil, a2),
            friends = friends(nil, a2),
            displayOptions = displayOptions(nil, a2),
            screenSize = Vector2.new(0, 0),
            nativeClosePrompt = nativeClosePrompt(nil, a2),
        }
    end

    local v1 = u106[a2.type]

    if v1 ~= nil then
        a1 = v1(a1, a2)
    end

    local v2 = navigationReducer(a1, a2)
    v2.respawn = respawn(v2.respawn, a2)
    v2.invites = invites(v2.invites, a2)
    v2.voiceState = voiceState(v2.voiceState, a2)
    v2.gameInfo = gameInfo(v2.gameInfo, a2)
    v2.report = report(v2.report, a2)
    v2.friends = friends(v2.friends, a2)
    v2.displayOptions = displayOptions(v2.displayOptions, a2)
    v2.nativeClosePrompt = nativeClosePrompt(v2.nativeClosePrompt, a2)

    return v2
end