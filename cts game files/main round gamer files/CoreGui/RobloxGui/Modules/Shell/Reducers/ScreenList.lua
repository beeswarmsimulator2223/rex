-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Reducers.ScreenList
-- Decompile time: 1.76 ms

local Actions = game:GetService("CoreGui").RobloxGui.Modules.Shell.Actions
local InsertScreen = require(Actions.InsertScreen)
local RemoveScreen = require(Actions.RemoveScreen)
local CorePackages = game:GetService("CorePackages")
local Immutable = (require(CorePackages.Workspace.Packages.AppCommonLib)).Immutable

return function(a1, a2)
    -- Line: 19
    -- upvalues: InsertScreen (val), Immutable (val), RemoveScreen (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local v2 = v1

    assert(v2, "")

    if a2.type == InsertScreen.name then
        v1 = Immutable.Append(v2, a2.item)
        table.sort(
            v1,
            function(a1, a2) -- Line: 26
                if a1.priority == a2.priority then
                    return a2.createdAt < a1.createdAt
                end

                return a2.priority < a1.priority
            end
        )

        return v1
    end

    if a2.type == RemoveScreen.name then
        return Immutable.RemoveValueFromList(v2, a2.item)
    end

    return v2
end