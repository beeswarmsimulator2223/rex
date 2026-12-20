-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.useGamePermissions
-- Decompile time: 3.04 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local GamePermissions = require(Parent.DataHydration.GamePermissions)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local v1 = table.freeze({
    canEdit = true,
    canEditOnBuild = true,
    canPublish = true,
    canMonetize = true,
    canViewAnalytics = true,
    canPreview = true,
    canAdvertise = true,
    canViewOnCreatorHub = true,
})
local v2 = table.freeze({
    canEdit = false,
    canEditOnBuild = false,
    canPublish = false,
    canMonetize = false,
    canViewAnalytics = false,
    canPreview = true,
    canAdvertise = false,
    canViewOnCreatorHub = true,
})
local u27 = table.freeze({isLoading = false, permissions = v1})
local u30 = table.freeze({isLoading = false, permissions = v2})
local u33 = table.freeze({isLoading = true, permissions = v2})

return function(a1)
    -- Line: 55
    -- upvalues: GamePermissions (val), React (val), Signals (val), u27 (val), u30 (val), u33 (val), SignalsReact (val)
    -- types: a1: table
    local gamePermissionsStore = a1.gamePermissionsStore

    if not gamePermissionsStore then
        gamePermissionsStore = GamePermissions.getGamePermissionsStore()
    end

    local universeId = a1.universeId
    local u9 = a1.isNewGame == true
    local v1 = {gamePermissionsStore, universeId, u9}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 60
                -- upvalues: Signals (upval), u9 (val), universeId (val), u27 (upval), gamePermissionsStore (val)
                -- upvalues: u30 (upval), u33 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 61
                    -- upvalues: u9 (upval), universeId (upval), u27 (upval), gamePermissionsStore (upval), u30 (upval)
                    -- upvalues: u33 (upval)
                    if not u9 and universeId ~= nil and universeId ~= 0 then
                        local v1 = gamePermissionsStore.getAndFetchUniversePermissions(universeId)
                        local v2 = v1.data(a1)

                        if v2 ~= nil then
                            return {isLoading = false, permissions = v2}
                        end

                        if v1.status(a1) == "Failed" then
                            return u30
                        end

                        return u33
                    end

                    return u27
                end)
            end,
            v1
        ))
    )

    return v2.permissions, v2.isLoading
end