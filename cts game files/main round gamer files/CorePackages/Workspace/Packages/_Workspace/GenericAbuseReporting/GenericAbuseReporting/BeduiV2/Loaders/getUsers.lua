-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Loaders.getUsers
-- Decompile time: 4.56 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Foundation = require(Parent.Foundation)
local Promise = require(Parent.Promise)
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local recentlyLeftSignals = require(GenericAbuseReporting.BeduiV2.Utils.Signals.recentlyLeftSignals)
local AccessoryType = Foundation.Enums.AccessoryType

local function appendRecentlyLeftItems(a1, a2, a3)
    -- Line: 23
    -- upvalues: AccessoryType (val)
    -- types: a1: table, a2: table, a3: table
    local v1 = table.clone(a3)
    table.sort(
        v1,
        function(a1, a2) -- Line: 29
            return (a1.username:lower()) < a2.username:lower()
        end
    )

    for i, v in ipairs(v1) do
        if not a2[tostring(v.userId)] then
            table.insert(
                a1,
                {
                    leading = {type = AccessoryType.Avatar, userId = v.userId},
                    id = tostring(v.userId),
                    label = v.displayName,
                    description = v.username,
                    meta = {username = v.username, displayName = v.displayName},
                }
            )
        end
    end

    return a1
end

return function()
    -- Line: 59
    -- upvalues: Promise (val), Players (val), LocalPlayer (val), FFlagAbuseReportInExpPlayerListV3 (val)
    -- upvalues: AccessoryType (val), appendRecentlyLeftItems (val), recentlyLeftSignals (val)
    return Promise.new(function(a1, a2)
        -- Line: 60
        -- upvalues: Players (upval), LocalPlayer (upval), FFlagAbuseReportInExpPlayerListV3 (upval)
        -- upvalues: AccessoryType (upval), appendRecentlyLeftItems (upval), recentlyLeftSignals (upval)
        local success, err = pcall(function()
            -- Line: 61
            -- upvalues: Players (upval), LocalPlayer (upval), FFlagAbuseReportInExpPlayerListV3 (upval)
            -- upvalues: AccessoryType (upval), appendRecentlyLeftItems (upval), recentlyLeftSignals (upval)
            local Players_2 = Players:GetPlayers()
            table.sort(
                Players_2,
                function(a1, a2) -- Line: 63
                    return (a1.Name:lower()) < a2.Name:lower()
                end
            )

            local v1 = {}
            local v2 = {}

            for i, v in ipairs(Players_2) do
                if not LocalPlayer or v.UserId ~= LocalPlayer.UserId then
                    if FFlagAbuseReportInExpPlayerListV3 then
                        v2[(tostring(v.UserId))] = true
                    end

                    table.insert(
                        v1,
                        {
                            leading = {type = AccessoryType.Avatar, userId = v.UserId},
                            id = tostring(v.UserId),
                            label = v.DisplayName,
                            description = v.Name,
                            meta = {username = v.Name, displayName = v.DisplayName},
                        }
                    )
                end
            end

            if FFlagAbuseReportInExpPlayerListV3 then
                appendRecentlyLeftItems(v1, v2, recentlyLeftSignals.getRecentlyLeft())
            end

            return v1
        end)

        if success then
            a1(err)
            return
        end

        a2(err)
    end)
end