-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSongDetailAction
-- Decompile time: 4.40 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local OpenSongDetail = require(Parent.DiscoveryRouting).OpenSongDetail
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: SduiErrorType (val), SduiActionType (val), OpenSongDetail (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenSongDetail},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local songId = actionParams.songId

    if typeof(songId) == "string" and songId ~= "" then
        a3.dependencies.dispatch(OpenSongDetail(songId))
        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "songId",
            name = SduiActionType.OpenSongDetail,
            message = ("Invalid or missing songId: %*"):format(songId),
        },
        a3.appPage
    )
end