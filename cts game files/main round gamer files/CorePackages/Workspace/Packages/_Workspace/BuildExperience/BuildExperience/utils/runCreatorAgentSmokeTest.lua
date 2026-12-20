-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.runCreatorAgentSmokeTest
-- Decompile time: 10.43 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local getCurrentExperienceProject = require(script.Parent.getCurrentExperienceProject)
local getDefaultTemplatePlaceId = require(script.Parent.getDefaultTemplatePlaceId)
local debug = CreatorAgentChat.debug

local function awaitRequestHandle(a1, a2) -- Line: 34; types: a2: number
    while a1(false).status == "pending" do
        if a2 <= os.clock() then
            return a1(false)
        end

        task.wait()
    end

    return a1(false)
end

local function runSyncRpc(a1, a2, a3)
    -- Line: 44
    -- upvalues: awaitRequestHandle (val)
    -- types: a1: string, a2: function, a3: function?
    local v1 = os.clock()
    local v2 = awaitRequestHandle(a2().state, os.clock() + 30)
    local v3 = math.floor(((os.clock()) - v1) * 1000)

    if v2.status ~= "succeeded" then
        if v2.status == "pending" then
            return {status = "fail", detail = "timed out (still pending)", method = a1, elapsedMs = v3}
        end

        return {status = "fail", method = a1, detail = v2.error or "failed", elapsedMs = v3}
    end

    local v4 = "succeeded"

    if a3 then
        v4 = a3(v2.result)
    end

    return {status = "ok", method = a1, detail = v4, elapsedMs = v3}
end

local function skipResult(a1, a2) -- Line: 82; types: a1: string, a2: string
    return {status = "skip", method = a1, detail = a2}
end

local function formatResultLine(a1) -- Line: 91; types: a1: table
    return (("[%*] %*%* — %*"):format(if a1.status ~= "ok" then if a1.status ~= "skip" then "FAIL" else "SKIP" else "OK", a1.method, if not a1.elapsedMs then "" else (" (%*ms)"):format(a1.elapsedMs), a1.detail))
end

local function buildSummary(a1, a2) -- Line: 97; types: a1: string, a2: table
    local v1, v2
    local v3 = {"CAS API smoke test", a1, ""}
    local v4 = nil
    local v5 = nil

    for i, j in a2, v4, v5 do
        v1 = if j.status ~= "ok" then if j.status ~= "skip" then "FAIL" else "SKIP" else "OK"
        v2 = if not j.elapsedMs then "" else (" (%*ms)"):format(j.elapsedMs)

        table.insert(v3, (("[%*] %*%* — %*"):format(v1, j.method, v2, j.detail)))
    end

    local v6 = 0
    v4 = 0
    v5 = 0

    for k, n in a2 do
        if n.status == "ok" then
            v6 = v6 + 1
        elseif n.status ~= "skip" then
            v4 = v4 + 1
        else
            v5 = v5 + 1
        end
    end

    table.insert(v3, "")
    table.insert(v3, (("Summary: %* ok, %* fail, %* skip"):format(v6, v4, v5)))

    return table.concat(v3, "\n")
end

local function runSessionPromptSmoke(a1, a2, a3) -- Line: 125; types: a2: string?, a3: number?
    if a2 == nil then
        return {method = "session/prompt", status = "skip", detail = "requires session/new to succeed first"}
    end

    local v1 = os.clock()
    local v2 = {prompt = "smoke test", sessionId = a2}

    if a3 ~= nil then
        v2._meta = {_roblox = {providerConfig = {universeId = a3}}}
    end

    local v3 = a1.sessionPrompt(v2)
    local v4 = os.clock() + 30

    while v3.state(false).status == "queued" do
        if v4 <= os.clock() then
            return {
                method = "session/prompt",
                status = "fail",
                detail = "timed out waiting for POST ack (still queued)",
                elapsedMs = math.floor(((os.clock()) - v1) * 1000),
            }
        end

        task.wait()
    end

    while not v3.state(false).isDone do
        if v4 <= os.clock() then
            return {
                method = "session/prompt",
                status = "fail",
                detail = "timed out waiting for CAP completion",
                elapsedMs = math.floor(((os.clock()) - v1) * 1000),
            }
        end

        task.wait()
    end

    local v5 = math.floor(((os.clock()) - v1) * 1000)
    local v6 = v3.state(false)

    if v6.status == "failed" then
        return {
            method = "session/prompt",
            status = "fail",
            detail = v6.error or "POST failed",
            elapsedMs = v5,
        }
    end

    return {
        method = "session/prompt",
        status = "ok",
        detail = if not v6.isDone then
            "POST accepted (202); CAP stream not completed in window"
        else
            ("CAP completed (%*, stopReason=%*)"):format(v6.status, v6.stopReason or "?"),
        elapsedMs = v5,
    }
end

return function(a1, a2, a3)
    -- Line: 199
    -- upvalues: CreatorAgentChat (val), getCurrentExperienceProject (val), getDefaultTemplatePlaceId (val), debug (val)
    -- upvalues: runSyncRpc (val), runSessionPromptSmoke (val), buildSummary (val)
    -- types: a2: number?, a3: number?
    local v1 = CreatorAgentChat.resolveCreatorAgentAcp()
    local v2 = {}
    local v3 = getCurrentExperienceProject()
    local universeId = a2

    if not universeId then
        universeId = v3.universeId
    end

    local placeId = a3

    if not placeId then
        placeId = v3.placeId

        if not placeId then
            placeId = getDefaultTemplatePlaceId()
        end
    end

    debug.log(
        "info",
        "CAS smoke test starting",
        {acpUrl = v1.url, universeId = universeId, placeId = placeId}
    )

    local u29 = nil
    table.insert(
        v2,
        (runSyncRpc(
            "initialize",
            function() -- Line: 218; upvalues: a1 (val)
                return a1.initialize({protocolVersion = 2})
            end,
            function(a1) -- Line: 220
                if typeof(a1) == "table" and typeof(a1.agentInfo) == "table" then
                    return (("agent=%* v%*"):format(a1.agentInfo.name or "?", a1.agentInfo.version or "?"))
                end

                return "succeeded"
            end
        ))
    )

    local v4 = if universeId ~= nil then
        runSyncRpc(
            "session/new",
            function() -- Line: 230; upvalues: a1 (val), universeId (val), placeId (val)
                return a1.sessionNew({application = "build", project = {universeId = universeId, placeId = placeId}})
            end,
            function(a1) -- Line: 238; upvalues: u29 (ref)
                if typeof(a1) == "table"
                    and typeof(a1.sessionId) == "string"
                    and a1.sessionId ~= "" then
                    u29 = a1.sessionId
                    return (("sessionId=%*"):format(u29))
                end

                return "succeeded but missing sessionId"
            end
        )
    else
        {
            method = "session/new",
            status = "skip",
            detail = "requires universeId (game.GameId is 0 or not in an experience)",
        }

    if v4.status ~= "ok" then
        if v4.status == "fail" then
            v4.detail = debug.rpcFailureMessage(
                "session/new",
                {status = "failed", error = v4.detail}
            )
        end
    elseif u29 == nil then
        v4 = {
            method = "session/new",
            status = "fail",
            detail = "succeeded but missing sessionId in result",
            elapsedMs = v4.elapsedMs,
        }
    elseif v4.status == "fail" then
        v4.detail = debug.rpcFailureMessage(
            "session/new",
            {status = "failed", error = v4.detail}
        )
    end

    table.insert(v2, v4)

    table.insert(
        v2,
        (runSyncRpc(
            "session/list",
            function() -- Line: 261; upvalues: a1 (val)
                return a1.sessionList()
            end,
            function(a1) -- Line: 263
                return (("%* session(s)"):format(
                    #(if typeof(a1) ~= "table" then
                        {}
                    else
                        if not a1.sessions then {} else a1.sessions)
                ))
            end
        ))
    )

    if u29 ~= nil then
        table.insert(
            v2,
            (runSyncRpc(
                "session/load",
                function() -- Line: 276; upvalues: a1 (val), u29 (ref)
                    return a1.sessionLoad(u29)
                end
            ))
        )

        table.insert(
            v2,
            (runSyncRpc(
                "_roblox/session/update_info",
                function() -- Line: 281; upvalues: a1 (val), u29 (ref)
                    return a1.sessionUpdateInfo(u29, "BuildExperience smoke test")
                end
            ))
        )

        table.insert(v2, (runSessionPromptSmoke(a1, u29, universeId)))

        table.insert(
            v2,
            (runSyncRpc(
                "session/cancel",
                function() -- Line: 288; upvalues: a1 (val), u29 (ref)
                    return a1.sessionCancel(u29)
                end
            ))
        )

        table.insert(
            v2,
            (runSyncRpc(
                "_roblox/session/delete",
                function() -- Line: 293; upvalues: a1 (val), u29 (ref)
                    return a1.sessionDelete(u29)
                end
            ))
        )
    else
        table.insert(
            v2,
            {method = "session/load", status = "skip", detail = "requires session/new"}
        )

        table.insert(
            v2,
            {method = "_roblox/session/update_info", status = "skip", detail = "requires session/new"}
        )

        table.insert(
            v2,
            {method = "session/cancel", status = "skip", detail = "requires session/new"}
        )

        table.insert(
            v2,
            {method = "_roblox/session/delete", status = "skip", detail = "requires session/new"}
        )

        table.insert(
            v2,
            {
                method = "session/prompt",
                status = "skip",
                detail = "requires session/new to succeed first",
            }
        )
    end

    local v5 = buildSummary(v1.url, v2)
    debug.log(
        "info",
        "CAS smoke test complete",
        {results = v2, summary = v5}
    )

    return {acpUrl = v1.url, results = v2, summary = v5}
end