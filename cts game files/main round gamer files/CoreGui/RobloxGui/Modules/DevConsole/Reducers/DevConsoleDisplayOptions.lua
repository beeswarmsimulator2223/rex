-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.DevConsoleDisplayOptions
-- Decompile time: 1.71 ms

local Immutable = require(script.Parent.Parent.Immutable)
local Constants = require(script.Parent.Parent.Constants)
local SetDevConsoleVisibility = require(script.Parent.Parent.Actions.SetDevConsoleVisibility)
local SetDevConsoleMinimized = require(script.Parent.Parent.Actions.SetDevConsoleMinimized)
local ChangeDevConsoleSize = require(script.Parent.Parent.Actions.ChangeDevConsoleSize)
local SetDevConsolePosition = require(script.Parent.Parent.Actions.SetDevConsolePosition)
local SetActiveTab = require(script.Parent.Parent.Actions.SetActiveTab)

return function(a1, a2)
    -- Line: 19
    -- upvalues: Constants (val), SetDevConsoleVisibility (val), Immutable (val), SetDevConsolePosition (val)
    -- upvalues: SetDevConsoleMinimized (val), ChangeDevConsoleSize (val), SetActiveTab (val)
    -- types: a1: table?, a2: table
    local v1 = a1
        or {
            isVisible = false,
            isMinimized = false,
            visibleStartTime = 0,
            formFactor = Constants.FormFactor.Large,
            position = Constants.MainWindowInit.Position,
            size = Constants.MainWindowInit.Size,
        }

    if a2.type == SetDevConsoleVisibility.name then
        local v2 = {isVisible = a2.isVisible}

        if v2.isVisible then
            v2.isMinimized = false
            v2.visibleStartTime = tick()
        end

        return Immutable.JoinDictionaries(v1, v2)
    end

    if a2.type == SetDevConsolePosition.name then
        return (Immutable.Set(v1, "position", a2.position))
    end

    if a2.type == SetDevConsoleMinimized.name then
        return (Immutable.Set(v1, "isMinimized", a2.isMinimized))
    end

    if a2.type == ChangeDevConsoleSize.name then
        if v1.formFactor == Constants.FormFactor.Large then
            return (Immutable.Set(v1, "size", a2.newSize))
        end

        return v1
    end

    if a2.type == SetActiveTab.name then
        return (Immutable.Set(v1, "isMinimized", false))
    end

    return v1
end