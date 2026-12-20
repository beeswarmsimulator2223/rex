-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.InstanceSelectionProtocol
-- Decompile time: 6.64 ms

local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local MessageId = MessageBusService:GetMessageId("BuildExperience", "instanceSelectionRequest")
local MessageId_2 = MessageBusService:GetMessageId("BuildExperience", "instanceSelectionResult")

local function getActiveRequest() -- Line: 34; upvalues: MessageBusService (val), MessageId (val)
    local Last = MessageBusService:GetLast(MessageId)

    if typeof(Last) == "table"
        and Last.active == true
        and typeof(Last.requestId) == "string"
        and Last.requestId ~= "" then
        return Last
    end

    return nil
end

local function defaultDependencies()
    -- Line: 47
    -- upvalues: HttpService (val), getActiveRequest (val), MessageBusService (val), MessageId (val), MessageId_2 (val)
    local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
    return {
        canEnterCaptureMode = function() -- Line: 50; upvalues: ExperienceStateCaptureService (val)
            return not game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
                or ExperienceStateCaptureService:CanEnterCaptureMode()
        end,
        createRequestId = function() -- Line: 54; upvalues: HttpService (upval)
            return HttpService:GenerateGUID(false)
        end,
        getActiveRequest = getActiveRequest,
        publishRequest = function(a1) -- Line: 58; upvalues: MessageBusService (upval), MessageId (upval)
            MessageBusService:Publish(MessageId, a1)
        end,
        publishResult = function(a1) -- Line: 61; upvalues: MessageBusService (upval), MessageId_2 (upval)
            MessageBusService:Publish(MessageId_2, a1)
        end,
        subscribeToResult = function(a1) -- Line: 64; upvalues: MessageBusService (upval), MessageId_2 (upval)
            return MessageBusService:Subscribe(MessageId_2, a1, false, false)
        end,
        subscribeToCaptureModeExit = function(a1) -- Line: 67; upvalues: ExperienceStateCaptureService (val)
            if not game:GetEngineFeature("ExperienceStateCaptureIsInBackground") then
                return nil
            end

            return (ExperienceStateCaptureService:GetPropertyChangedSignal("IsInBackground")):Connect(function()
                -- Line: 71
                -- upvalues: ExperienceStateCaptureService (upval), a1 (val)
                if not ExperienceStateCaptureService.IsInBackground then
                    a1()
                end
            end)
        end,
        toggleCaptureMode = function() -- Line: 77; upvalues: ExperienceStateCaptureService (val)
            ExperienceStateCaptureService:ToggleCaptureMode()
        end,
    }
end

return {
    beginSelection = function(a1, a2) -- Line: 83; upvalues: defaultDependencies (val); types: a1: function, a2: table?
        local u4 = a2

        if not u4 then
            u4 = defaultDependencies()
        end

        if not u4.canEnterCaptureMode() then
            return false
        end

        local u10 = u4.createRequestId()
        local u11 = nil
        local u12 = nil

        local function disconnect() -- Line: 92; upvalues: u11 (ref), u12 (ref)
            u11:Disconnect()

            if u12 ~= nil then
                u12:Disconnect()
            end
        end

        u11 = u4.subscribeToResult(function(a1_2) -- Line: 99; upvalues: u10 (val), u11 (ref), u12 (ref), a1 (val)
            if typeof(a1_2) == "table" and a1_2.requestId == u10 then
                u11:Disconnect()

                if u12 ~= nil then
                    u12:Disconnect()
                end

                a1(a1_2)
            end
        end)
        u12 = u4.subscribeToCaptureModeExit(function()
            -- Line: 107
            -- upvalues: u4 (val), u10 (val), u12 (ref), u11 (ref), a1 (val)
            local v1 = u4.getActiveRequest()

            if v1 ~= nil and v1.requestId == u10 then
                u11:Disconnect()

                if u12 ~= nil then
                    u12:Disconnect()
                end

                u4.publishRequest({active = false, requestId = u10})
                a1({status = "cancelled", requestId = u10})

                return
            end

            u12:Disconnect()
        end)

        u4.publishRequest({active = true, requestId = u10})

        local success = pcall(u4.toggleCaptureMode)

        if not success then
            u11:Disconnect()

            if u12 ~= nil then
                u12:Disconnect()
            end

            u4.publishRequest({active = false, requestId = u10})
        end

        return success
    end,
    finishSelection = function(a1, a2) -- Line: 139; upvalues: defaultDependencies (val); types: a1: table, a2: table?
        local v1 = a2 or defaultDependencies()
        local v2 = v1.getActiveRequest()

        if v2 == nil then
            return false
        end

        v1.publishResult({
            requestId = v2.requestId,
            status = a1.status,
            path = a1.path,
            displayName = a1.displayName,
            className = a1.className,
        })

        v1.publishRequest({active = false, requestId = v2.requestId})
        v1.toggleCaptureMode()

        return true
    end,
    getActiveRequest = getActiveRequest,
}