-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiToggleContentReactionAction
-- Decompile time: 4.93 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local Promise = require(Parent.Promise)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiContentReactionVerticalRegistry = require(SduiSharedContent.Actions.getSduiContentReactionVerticalRegistry)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam
local u21 = {"entityId", "vertical", "emoteId"}

local function rejectInvalidParams(a1, a2, a3)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val), Promise (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.ToggleContentReaction, message = a2, propName = a3},
        a1.appPage
    )
    return Promise.reject(a2)
end

return function(a1, a2, a3, a4)
    -- Line: 28
    -- upvalues: rejectInvalidParams (val), u21 (val), getStringParam (val)
    -- upvalues: getSduiContentReactionVerticalRegistry (val), Promise (val), SduiErrorType (val), SduiActionType (val)
    -- types: a4: userdata?
    local v1
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        return rejectInvalidParams(a3, "Missing actionParams", nil)
    end

    for i, j in u21 do
        v1 = getStringParam(actionParams, j)

        if v1 ~= nil and v1 ~= "" then
            continue
        end

        return rejectInvalidParams(a3, ("Missing actionParam: %*"):format(j), j)
    end

    local shouldAdd = actionParams.shouldAdd

    if typeof(shouldAdd) ~= "boolean" then
        return rejectInvalidParams(a3, "actionParam shouldAdd must be a boolean", "shouldAdd")
    end

    local vertical = actionParams.vertical
    local v2 = getSduiContentReactionVerticalRegistry().getVertical(vertical)

    if v2 == nil then
        return rejectInvalidParams(a3, ("No content reaction adapter for vertical: %*"):format(vertical), "vertical")
    end

    return (Promise.try(
        v2.toggle,
        {
            entityId = actionParams.entityId,
            vertical = vertical,
            emoteId = actionParams.emoteId,
            shouldAdd = shouldAdd,
        }
    )):catch(function(a1)
        -- Line: 62
        -- upvalues: a3 (val), SduiErrorType (upval), SduiActionType (upval), Promise (upval)
        a3.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {name = SduiActionType.ToggleContentReaction, message = tostring(a1)},
            a3.appPage
        )
        return Promise.reject(a1)
    end)
end