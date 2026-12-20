-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiActionSequenceAction
-- Decompile time: 10.32 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers

return function(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: SduiErrorType (val), SduiActionType (val), SduiParseHelpers (val)
    -- types: a4: userdata?
    local InvalidActionParams_3, err, reportError_3, success, v1, v2, v3
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.ActionSequence},
            a3.appPage
        )
        return
    end

    local actions = actionParams.actions

    if typeof(actions) ~= "table" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "actions",
                name = SduiActionType.ActionSequence,
                message = ("Invalid actionParam: actions is %*"):format((typeof(actions))),
            },
            a3.appPage
        )
        return
    end

    local v4 = 0

    for i in actions do
        if typeof(i) == "number" and v4 < i then
            v4 = i
        end
    end

    for j = 1, v4 do
        v1 = actions[j]

        if v1 ~= nil then
            if typeof(v1) == "function" then
                success, err = pcall(v1, nil, a4)

                if not success then
                    a3.dependencies.logger.reportError(
                        SduiErrorType.FailedToExecuteAction,
                        {
                            name = SduiActionType.ActionSequence,
                            message = (("Child action at index %* failed: "):format(j))
                                .. SduiParseHelpers.stringifyValue(err),
                        },
                        a3.appPage
                    )
                end
            else
                reportError_3 = a3.dependencies.logger.reportError
                InvalidActionParams_3 = SduiErrorType.InvalidActionParams
                v2 = {propName = "actions", name = SduiActionType.ActionSequence}
                v3 = typeof(v1)
                v2.message = ("Child action at index %* is not callable: %*"):format(j, v3)

                reportError_3(InvalidActionParams_3, v2, a3.appPage)
            end
        end
    end
end