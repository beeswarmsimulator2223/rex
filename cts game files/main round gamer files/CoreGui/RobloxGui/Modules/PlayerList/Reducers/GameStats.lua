-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.GameStats
-- Decompile time: 4.12 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local AddGameStat = require(Actions.AddGameStat)
local RemoveGameStat = require(Actions.RemoveGameStat)
local SetGameStatText = require(Actions.SetGameStatText)
local SetGameStatAddId = require(Actions.SetGameStatAddId)
local FFlagLeaderstatsWithASideOfClient = require(Parent.Flags.FFlagLeaderstatsWithASideOfClient)
local FormatStatString = require(Parent.FormatStatString)

local function gameStatsComp(a1, a2) -- Line: 17; upvalues: FFlagLeaderstatsWithASideOfClient (val)
    if a1.isPrimary ~= a2.isPrimary then
        return a1.isPrimary
    end

    if a1.priority ~= a2.priority then
        return a2.priority < a1.priority
    end

    if FFlagLeaderstatsWithASideOfClient then
        local serverAddId = a1.serverAddId
        local serverAddId_2 = a2.serverAddId

        if serverAddId and serverAddId_2 then
            return serverAddId < serverAddId_2
        end
    end

    return a1.addId < a2.addId
end

local u33 = 0

return function(a1, a2)
    -- Line: 35
    -- upvalues: AddGameStat (val), FormatStatString (val), FFlagLeaderstatsWithASideOfClient (val), u33 (ref)
    -- upvalues: Cryo (val), gameStatsComp (val), RemoveGameStat (val), SetGameStatText (val), SetGameStatAddId (val)
    local v1 = a1 or {}
    local v2 = v1

    if a2.type ~= AddGameStat.name then
        if a2.type == RemoveGameStat.name then
            return Cryo.List.filter(
                v2,
                function(a1) -- Line: 68; upvalues: a2 (val)
                    return a1.name ~= a2.statName
                end
            )
        end

        if a2.type == SetGameStatText.name then
            return Cryo.List.map(
                v2,
                function(a1) -- Line: 72; upvalues: a2 (val), Cryo (upval)
                    return a1.name == a2.statName
                        and Cryo.Dictionary.join(
                            a1,
                            {text = a2.text}
                        )
                        or a1
                end
            )
        end

        if FFlagLeaderstatsWithASideOfClient and a2.type == SetGameStatAddId.name then
            v1 = Cryo.List.map(
                v2,
                function(a1) -- Line: 76; upvalues: a2 (val), Cryo (upval)
                    return a1.name == a2.statName
                        and Cryo.Dictionary.join(
                            a1,
                            {serverAddId = a2.serverAddId}
                        )
                        or a1
                end
            )
            table.sort(v1, gameStatsComp)

            return v1
        end

        return v2
    end

    local addId = nil
    local serverAddId = nil
    local text = FormatStatString(nil)
    local v3 = {}

    for i, v in ipairs(v2) do
        if v.name ~= a2.statName then
            table.insert(v3, v)
        else
            addId = v.addId
            text = v.text

            if FFlagLeaderstatsWithASideOfClient then
                serverAddId = v.serverAddId
            end
        end
    end

    u33 = u33 + 1
    v3 = Cryo.List.join(
        v3,
        {
            {
                name = a2.statName,
                text = text,
                addId = addId or u33,
                isPrimary = a2.isPrimary,
                priority = a2.priority,
                serverAddId = serverAddId,
            },
        }
    )

    table.sort(v3, gameStatsComp)

    return v3
end