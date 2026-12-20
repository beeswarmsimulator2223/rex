-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppUpdate.RobloxAppUpdate.Thunks.GetUpdateMessageType
-- Decompile time: 2.56 ms

local RobloxAppUpdate = script:FindFirstAncestor("RobloxAppUpdate")
local Parent = RobloxAppUpdate.Parent

require(RobloxAppUpdate.Types)

local joinGamePlayButton = require(Parent.DiscoveryAnalytics).Points.joinGamePlayButton
local UpdateMessageType = require(RobloxAppUpdate.UpdateMessageType)
local Promise = require(Parent.Promise)
local u20 = {}
u20[Enum.AppUpdateStatus.Available] = UpdateMessageType.Default
u20[Enum.AppUpdateStatus.AvailableBoundChannel] = UpdateMessageType.InternalChannel
u20[Enum.AppUpdateStatus.AvailableBetaProgram] = UpdateMessageType.BetaProgram

return function(a1, a2, a3, a4)
    -- Line: 15
    -- upvalues: Promise (val), joinGamePlayButton (val), u20 (val)
    -- types: a2: boolean, a4: string
    return function(a1_2)
        -- Line: 21
        -- upvalues: a2 (val), a1 (val), Promise (upval), joinGamePlayButton (upval), a3 (val), a4 (val), u20 (upval)
        -- types: a1_2: table
        if a2 and not a1:canPerformBinaryUpdate() then
            return Promise.resolve(nil)
        end

        return (a1:checkForUpdate()):andThen(function(a1)
            -- Line: 26
            -- upvalues: joinGamePlayButton (upval), a3 (upval), a4 (upval), Promise (upval), u20 (upval)
            local appUpdateStatus = a1.appUpdateStatus
            joinGamePlayButton(
                a3.InfluxDb,
                "checkForUpdate",
                {ctx = a4, appUpdateStatus = appUpdateStatus}
            )

            if a1.errorMessage then
                return Promise.reject(a1.errorMessage)
            end

            return Promise.resolve(u20[appUpdateStatus])
        end)
    end
end