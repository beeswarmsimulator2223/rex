-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.getCamMicPermissions
-- Decompile time: 15.12 ms

local getCamMicPermissions
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RunService = game:GetService("RunService")
local VideoCaptureService = game:GetService("VideoCaptureService")
local Cryo = require(CorePackages.Packages.Cryo)
local default = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default
local cameraDevicePermissionGrantedSignal = require(CoreGui.RobloxGui.Modules.Settings.cameraDevicePermissionGrantedSignal)
local MicrophoneDevicePermissionsLogging = require(CoreGui.RobloxGui.Modules.Settings.Resources.MicrophoneDevicePermissionsLogging)
local Promise = require(CorePackages.Packages.Promise)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GetFFlagAvatarChatServiceEnabled = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local getFFlagEnableAnalyticsForCameraDevicePermissions = require(RobloxGui.Modules.Flags.getFFlagEnableAnalyticsForCameraDevicePermissions)
local GetFFlagJoinWithoutMicPermissions = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagJoinWithoutMicPermissions
local u79 = game:DefineFastFlag("CheckCameraAvailabilityBeforePermissions", false)
local u85 = game:DefineFastFlag("DebugSkipVoicePermissionCheck", false)
local AvatarChatService = if not GetFFlagAvatarChatServiceEnabled() then
    nil
else
    game:GetService("AvatarChatService")
local u94 = nil
local u95 = nil
local u96 = {}
local u97 = false

local function removePermissionsBasedOnUserSetting(a1, a2, a3)
    -- Line: 66
    -- upvalues: Cryo (val), default (val), GetFFlagJoinWithoutMicPermissions (val), u85 (val), u79 (val)
    -- upvalues: VideoCaptureService (val)
    -- types: a1: table, a2: table, a3: boolean?
    if not a1.isCameraEnabled
        and Cryo.List.find(a2, default.Permissions.CAMERA_ACCESS) then
        a2 = Cryo.List.removeValue(a2, default.Permissions.CAMERA_ACCESS)
    end

    if not GetFFlagJoinWithoutMicPermissions() then
        if not a1.isVoiceEnabled
            and Cryo.List.find(a2, default.Permissions.MICROPHONE_ACCESS) then
            a2 = Cryo.List.removeValue(a2, default.Permissions.MICROPHONE_ACCESS)
        end
    elseif a1.isVoiceEnabled then
        if a3 == nil then
            a2 = Cryo.List.removeValue(a2, default.Permissions.MICROPHONE_ACCESS)
        end
    elseif Cryo.List.find(a2, default.Permissions.MICROPHONE_ACCESS) or a3 == nil then
        a2 = Cryo.List.removeValue(a2, default.Permissions.MICROPHONE_ACCESS)
    end

    if u85 and Cryo.List.find(a2, default.Permissions.MICROPHONE_ACCESS) then
        a2 = Cryo.List.removeValue(a2, default.Permissions.MICROPHONE_ACCESS)
    end

    if u79
        and Cryo.List.find(a2, default.Permissions.CAMERA_ACCESS)
        and Cryo.isEmpty((VideoCaptureService:GetCameraDevices())) then
        a2 = Cryo.List.removeValue(a2, default.Permissions.CAMERA_ACCESS)
    end

    return a2
end

local function requestPermissions(a1, a2, a3, a4, a5, a6)
    -- Line: 120
    -- upvalues: Cryo (val), default (val), removePermissionsBasedOnUserSetting (val), u97 (ref), Promise (val)
    -- upvalues: MicrophoneDevicePermissionsLogging (val), u94 (ref), u95 (ref)
    -- upvalues: cameraDevicePermissionGrantedSignal (val), getFFlagEnableAnalyticsForCameraDevicePermissions (val)
    -- upvalues: RunService (val), RbxAnalyticsService (val)
    -- types: a1: table, a5: boolean?, a6: string?
    local u15 = Cryo.List.find(a4, default.Permissions.CAMERA_ACCESS) ~= nil
    local u26 = Cryo.List.find(a4, default.Permissions.MICROPHONE_ACCESS) ~= nil
    local u36 = removePermissionsBasedOnUserSetting(a1, a4, a5)
    local u46 = Cryo.List.find(u36, default.Permissions.CAMERA_ACCESS) ~= nil
    local u57 = Cryo.List.find(u36, default.Permissions.MICROPHONE_ACCESS) ~= nil

    if u36 and not (#u36 <= 0) then
        if a5 == true then
            return Promise.new(function(a1, a2_2)
                -- Line: 150
                -- upvalues: u36 (val), default (upval), a2 (val), u97 (upval), a3 (val)
                local v1, v2, v3
                local v4 = {}

                for i, v in ipairs(u36) do
                    v1 = {v}
                    v2, v3 = default:hasPermissions(v1):await()

                    if not v2 then
                        v4[v] = false
                    else
                        v1 = v3.status == default.Status.AUTHORIZED
                        v4[v] = v1
                    end
                end

                a2({
                    hasCameraPermissions = v4[default.Permissions.CAMERA_ACCESS] or false,
                    hasMicPermissions = v4[default.Permissions.MICROPHONE_ACCESS] or false,
                })

                u97 = false
                a3()
                a1(v4)
            end)
        end

        return (default:hasPermissions(u36)):andThen(function(a1)
            -- Line: 178
            -- upvalues: default (upval), u46 (val), u57 (val), a2 (val), u97 (upval), a3 (val), a6 (val)
            -- upvalues: MicrophoneDevicePermissionsLogging (upval), u36 (val), Cryo (upval), u94 (upval), u15 (val)
            -- upvalues: u95 (upval), u26 (val), cameraDevicePermissionGrantedSignal (upval)
            -- upvalues: getFFlagEnableAnalyticsForCameraDevicePermissions (upval), RunService (upval)
            -- upvalues: RbxAnalyticsService (upval)
            if a1.status == default.Status.AUTHORIZED then
                a2({hasCameraPermissions = u46, hasMicPermissions = u57})

                u97 = false
                a3()

                return a1
            end

            if u57 and a6 then
                MicrophoneDevicePermissionsLogging:logPromptImpression({didAuthorize = false, uiContext = a6})
            end

            return (default:requestPermissions(u36)):andThen(function(a1)
                -- Line: 198
                -- upvalues: u46 (upval), default (upval), Cryo (upval), u57 (upval), u94 (upval), u15 (upval)
                -- upvalues: u95 (upval), u26 (upval), cameraDevicePermissionGrantedSignal (upval)
                -- upvalues: getFFlagEnableAnalyticsForCameraDevicePermissions (upval), RunService (upval)
                -- upvalues: RbxAnalyticsService (upval), a6 (upval), MicrophoneDevicePermissionsLogging (upval)
                -- upvalues: a2 (upval), u97 (upval), a3 (upval)
                local v1

                if typeof(a1) == "table" then
                    v1 = u46

                    if v1 then
                        v1 = true

                        if a1.status ~= default.Status.AUTHORIZED then
                            v1 = not Cryo.List.find(a1.missingPermissions, default.Permissions.CAMERA_ACCESS)
                        end
                    end

                    local v2 = u57

                    if v2 then
                        v2 = true

                        if a1.status ~= default.Status.AUTHORIZED then
                            v2 = not Cryo.List.find(a1.missingPermissions, default.Permissions.MICROPHONE_ACCESS)
                        end
                    end

                    u94 = if not u15 then nil else v1
                    u95 = if not u26 then nil else v2

                    if u94 then
                        cameraDevicePermissionGrantedSignal:fire()
                    end
                elseif a1 ~= default.Status.AUTHORIZED then
                    u94 = false
                    u95 = false
                else
                    cameraDevicePermissionGrantedSignal:fire()

                    u94 = u46
                    u95 = u57
                end

                v1 = {}
                v1.hasCameraPermissions = u94 or false
                v1.hasMicPermissions = u95 or false

                if getFFlagEnableAnalyticsForCameraDevicePermissions() and u46 then
                    local v3 = {didAuthorize = u94 or false}
                    RbxAnalyticsService:SendEventDeferred(if not RunService:IsStudio() then "client" else "studio", "avatarChat", "CameraDevicePermissionPrompted", v3)
                end

                if u57 and a6 then
                    MicrophoneDevicePermissionsLogging:logPromptInteraction({didAuthorize = u95, uiContext = a6})
                end

                a2(v1)

                u97 = false
                a3()

                return a1
            end)
        end)
    end

    a2({hasCameraPermissions = false, hasMicPermissions = false})

    u97 = false
    a3()
end

local function tryGetCachedResults(a1) -- Line: 276; upvalues: u85 (val), u95 (ref), u94 (ref), default (val)
    if u85 then
        u95 = true
    end

    if u94 ~= nil and u95 ~= nil then
        local v1 = false

        for i, j in a1 do
            if j ~= default.Permissions.MICROPHONE_ACCESS
                and j ~= default.Permissions.CAMERA_ACCESS then
                v1 = true
            end
        end

        if v1 then
            return nil
        end

        return {hasCameraPermissions = u94 or false, hasMicPermissions = u95 or false}
    end

    return nil
end

function getCamMicPermissions(a1, a2, a3, a4, a5)
    -- Line: 308
    -- upvalues: default (val), u96 (val), getCamMicPermissions (val), tryGetCachedResults (val), u97 (ref)
    -- upvalues: GetFFlagAvatarChatServiceEnabled (val), Promise (val), AvatarChatService (val)
    -- upvalues: requestPermissions (val)
    -- types: a2: table?, a3: boolean?, a4: string?, a5: boolean?
    local u14 = if not a2 then
        {
            default.Permissions.MICROPHONE_ACCESS,
            default.Permissions.CAMERA_ACCESS,
        }
    else
        a2

    local function invokeNextRequest() -- Line: 326; upvalues: u96 (upval), getCamMicPermissions (upval)
        if u96[1] then
            local v1 = u96[1]
            table.remove(u96, 1)
            getCamMicPermissions(v1.callback, v1.permissionsToRequest, v1.shouldNotRequestPerms, v1.context, v1.getRawPermission)
        end
    end

    if not a5 then
        local v1 = tryGetCachedResults(u14)

        if v1 then
            a1(v1)

            if u96[1] then
                local v2 = u96[1]
                table.remove(u96, 1)
                getCamMicPermissions(v2.callback, v2.permissionsToRequest, v2.shouldNotRequestPerms, v2.context, v2.getRawPermission)
            end

            return
        end
    end

    if u97 then
        table.insert(
            u96,
            {
                callback = a1,
                permissionsToRequest = a2,
                shouldNotRequestPerms = a3,
                context = a4,
                getRawPermission = a5,
            }
        )
        return
    end

    u97 = true

    if a5 then
        return ((default:hasPermissions(u14)):andThen(function(a1_2)
            -- Line: 365
            -- upvalues: a1 (val), u97 (upval), u96 (upval), getCamMicPermissions (upval)
            a1(a1_2)

            u97 = false

            if u96[1] then
                local v1 = u96[1]
                table.remove(u96, 1)
                getCamMicPermissions(v1.callback, v1.permissionsToRequest, v1.shouldNotRequestPerms, v1.context, v1.getRawPermission)
            end
        end))
    end

    if GetFFlagAvatarChatServiceEnabled() then
        return ((Promise.new(function(a1, a2) -- Line: 373; upvalues: AvatarChatService (upval)
            if AvatarChatService.ClientFeaturesInitialized then
                a1({
                    isVoiceEnabled = AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio),
                    isCameraEnabled = AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserVideo),
                })
                return
            end

            local u22 = nil
            u22 = ((AvatarChatService:GetPropertyChangedSignal("ClientFeatures")):Connect(function()
                -- Line: 389
                -- upvalues: u22 (ref), AvatarChatService (upval), a1 (val)
                u22:Disconnect()

                a1({
                    isVoiceEnabled = AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio),
                    isCameraEnabled = AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserVideo),
                })
            end))
        end)):andThen(function(a1_2)
            -- Line: 404
            -- upvalues: requestPermissions (upval), a1 (val), invokeNextRequest (val), u14 (ref), a3 (val), a4 (val)
            requestPermissions(a1_2, a1, invokeNextRequest, u14, a3, a4)
        end))
    end

    return (Promise.new(function(a1, a2) -- Line: 416
        a1({isVoiceEnabled = false, isCameraEnabled = false})
    end))
end

return getCamMicPermissions