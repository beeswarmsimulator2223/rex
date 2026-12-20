-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Modals.RespawnDialogContainer
-- Decompile time: 7.01 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local RespawnDialog = require(script.Parent.RespawnDialog)
local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local Telemetry = require(AvatarWorkshop.Constants.Telemetry)
local sendCounter = if not FFlagAvatarWorkshopTelemetry then
    nil
else
    require(AvatarWorkshop.Telemetry.sendCounter)

return function()
    -- Line: 23
    -- upvalues: React (val), WorkshopWindowContext (val), useSignalState (val), getAvatarStateStore (val)
    -- upvalues: getUiStateStore (val), FFlagAvatarWorkshopTelemetry (val), sendCounter (val), Telemetry (val)
    -- upvalues: RespawnDialog (val)
    local v1 = React.useContext(WorkshopWindowContext)
    local u6 = useSignalState(getAvatarStateStore)
    local v2 = useSignalState(getUiStateStore)
    local v3, u14 = React.useState(nil)
    local u18 = React.useRef(true)

    React.useEffect(
        function() -- Line: 31; upvalues: u18 (val)
            u18.current = true
            return function() -- Line: 33; upvalues: u18 (upval)
                u18.current = false
            end
        end,
        {}
    )

    local onClose = v1.onClose
    local respawn = v1.respawn
    local respawnEnabled = if not FFlagAvatarWorkshopTelemetry then nil else v1.respawnEnabled
    local setIsRespawnDialogOpen = v2.setIsRespawnDialogOpen
    local v4 = {setIsRespawnDialogOpen}
    local u36 = React.useCallback(
        function() -- Line: 43; upvalues: setIsRespawnDialogOpen (val)
            setIsRespawnDialogOpen(false)
        end,
        v4
    )
    local u40 = React.useRef(false)
    local v5 = {u6, u36, onClose, respawn, respawnEnabled}
    local u56 = React.useCallback(
        function(a1)
            -- Line: 50
            -- upvalues: u40 (val), FFlagAvatarWorkshopTelemetry (upval), sendCounter (upval), Telemetry (upval)
            -- upvalues: respawnEnabled (val), u14 (val), u6 (val), u18 (val), u36 (val), onClose (val), respawn (val)
            if u40.current then
                return
            end

            u40.current = true

            if FFlagAvatarWorkshopTelemetry then
                local v1 = sendCounter
                local RespawnChoice = Telemetry.Counters.RespawnChoice
                local v2 = {}
                local Respawn = if a1 ~= "Respawn" then
                    Telemetry.RespawnChoices.Later
                else
                    Telemetry.RespawnChoices.Respawn
                v2.choice = Respawn
                v2.respawnEnabled = tostring(respawnEnabled)

                v1(RespawnChoice, v2)
            end

            u14(a1)

            task.spawn(function()
                -- Line: 65
                -- upvalues: u6 (upval), u40 (upval), u18 (upval), u14 (upval), u36 (upval), onClose (upval), a1 (val)
                -- upvalues: respawn (upval)
                local v1 = u6.save()
                u40.current = false

                if u18.current then
                    u14(nil)

                    if v1 then
                        u36()
                        onClose()
                    end
                end

                if v1 and a1 == "Respawn" then
                    respawn()
                end
            end)
        end,
        v5
    )

    return React.createElement(
        RespawnDialog,
        {
            respawnEnabled = v1.respawnEnabled,
            savingChoice = v3,
            onRespawn = React.useCallback(
                function() -- Line: 81; upvalues: u56 (val)
                    u56("Respawn")
                end,
                {u56}
            ),
            onDefer = React.useCallback(
                function() -- Line: 85; upvalues: u56 (val)
                    u56("Defer")
                end,
                {u56}
            ),
            onClose = React.useCallback(
                function()
                    -- Line: 89
                    -- upvalues: u40 (val), FFlagAvatarWorkshopTelemetry (upval), sendCounter (upval), Telemetry (upval)
                    -- upvalues: respawnEnabled (val), u36 (val)
                    if not u40.current then
                        if FFlagAvatarWorkshopTelemetry then
                            sendCounter(
                                Telemetry.Counters.RespawnChoice,
                                {
                                    choice = Telemetry.RespawnChoices.Dismissed,
                                    respawnEnabled = tostring(respawnEnabled),
                                }
                            )
                        end

                        u36()
                    end
                end,
                {u36, respawnEnabled}
            ),
        }
    )
end