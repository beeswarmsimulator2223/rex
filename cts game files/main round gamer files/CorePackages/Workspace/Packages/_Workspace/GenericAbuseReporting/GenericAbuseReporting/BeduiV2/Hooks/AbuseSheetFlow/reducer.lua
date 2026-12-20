-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.reducer
-- Decompile time: 6.57 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local HttpService = game:GetService("HttpService")
local LocalPlayer = (game:GetService("Players")).LocalPlayer
local Dash = require(Parent.Dash)

require(script.Parent.AbuseSheetFlowTypes)

local function getInitialState(a1, a2, a3)
    -- Line: 30
    -- upvalues: LocalPlayer (val)
    -- types: a1: string, a2: number, a3: string
    return {
        navigationState = "idle",
        submissionState = "idle",
        runId = a1,
        userId = if not LocalPlayer then 0 else LocalPlayer.UserId,
        stack = {{nodeId = a3, store = {}, enterTime = a2}},
        openTime = a2,
    }
end

return {
    getInitialState = getInitialState,
    getNewRunId = function() -- Line: 93; upvalues: HttpService (val)
        return HttpService:GenerateGUID(false)
    end,
    selectStore = function(a1) -- Line: 97; types: a1: table
        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a1.stack, v2, v3 do
            if j.store then
                for k, n in j.store do
                    v1[k] = n
                end
            end
        end

        return v1
    end,
    reducer = function(a1, a2) -- Line: 109; upvalues: Dash (val), getInitialState (val); types: a1: table, a2: table
        local v1, v2

        if a2.type == "gotoNode" then
            if not a2.payload or not a2.payload.nodeId then
                error(
                    (("gotoNode action requires payload.nodeId, got: %*"):format(
                        (Dash.pretty(
                            a2,
                            {depth = 5}
                        ))
                    ))
                )
            end

            v1 = {
                nodeId = a2.payload.nodeId,
                store = {},
                enterTime = a2.payload.enterTime,
            }
            v2 = table.clone(a1.stack)

            table.insert(v2, v1)

            return (Dash.join(
                a1,
                {navigationState = "idle", lastNavigationDirection = "forward", stack = v2}
            ))
        end

        if a2.type == "replaceAndGotoNode" then
            v1 = Dash.last(a1.stack)

            if not v1 then
                error("Stack is empty, cannot replace and go to node")
            end

            v2 = Dash.slice(a1.stack, 1, #a1.stack - 1)
            table.insert(
                v2,
                {
                    nodeId = a2.payload.nodeId,
                    store = v1.store,
                    enterTime = a2.payload.enterTime,
                }
            )

            return (Dash.join(
                a1,
                {navigationState = "idle", lastNavigationDirection = "forward", stack = v2}
            ))
        end

        if a2.type == "goBack" then
            if not (#a1.stack <= 1) then
                return (Dash.join(
                    a1,
                    {
                        lastNavigationDirection = "back",
                        stack = Dash.slice(a1.stack, 1, #a1.stack - 1),
                    }
                ))
            end

            warn("Cannot go back from stack with only one or zero items")

            return a1
        end

        if a2.type == "updateDataAndNavigateNext" then
            v1 = Dash.last(a1.stack)

            if not v1 then
                error("Stack is empty, cannot update data")
            end

            if a2.payload.expectedFromNodeId ~= v1.nodeId or a1.navigationState ~= "idle" then
                return a1
            end

            v2 = Dash.join(
                v1,
                {store = Dash.join(v1.store, a2.payload.store)}
            )
            local v3 = Dash.slice(a1.stack, 1, #a1.stack - 1)

            table.insert(v3, v2)

            return (Dash.join(
                a1,
                {navigationState = "gotoNext", stack = v3}
            ))
        end

        if a2.type == "navigateFailure" then
            v1 = Dash.last(a1.stack)

            if not v1 then
                error("Stack is empty, cannot navigate after failure")
            end

            if a2.payload.expectedFromNodeId ~= v1.nodeId or a1.navigationState ~= "idle" then
                return a1
            end

            return (Dash.join(
                a1,
                {navigationState = "gotoFailure"}
            ))
        end

        if a2.type == "startedSubmission" then
            return (Dash.join(
                a1,
                {submissionState = "submitting"}
            ))
        end

        if a2.type == "completedSubmission" then
            return (Dash.join(
                a1,
                {submissionState = "completed"}
            ))
        end

        if a2.type == "submissionFailed" then
            return (Dash.join(
                a1,
                {submissionState = "failed"}
            ))
        end

        if a2.type == "reset" then
            return (getInitialState(a2.payload.runId, a2.payload.initialEnterTime, a2.payload.startNodeId))
        end

        error("Unknown action type: " .. tostring(a2.type))

        return nil
    end,
}