-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.ReceivedUserPresence
-- Decompile time: 11.69 ms

local Parent = script:FindFirstAncestor("UserLib").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator
local DateTime = (require(Parent.Time)).DateTime

return makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 10; upvalues: DateTime (val)
        local v1 = 0

        if a7 ~= nil then
            local v2 = DateTime.fromIsoDate(a7)

            if v2 ~= nil then
                v1 = v2:GetUnixTimestamp()
            end
        end

        return {
            userId = a1,
            presence = a2,
            lastLocation = a3,
            placeId = a4,
            rootPlaceId = a5,
            gameInstanceId = a6,
            lastOnline = v1,
            universeId = a8,
            previousUniverseId = a9,
        }
    end
)