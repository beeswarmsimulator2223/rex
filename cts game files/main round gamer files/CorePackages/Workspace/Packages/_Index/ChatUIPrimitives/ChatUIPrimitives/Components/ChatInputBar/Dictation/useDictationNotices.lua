-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Dictation.useDictationNotices
-- Decompile time: 5.36 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local SetUIBloxToast = require(Parent.NotificationModalsManager).SetUIBloxToast
local LinkingProtocol = require(Parent.LinkingProtocol)
local SharedFlags = require(Parent.SharedFlags)
local Constants = require(Parent.DictationCore.Constants)

require(Parent.DictationCore.useDictationInputBar)

local useInExperienceLocalization = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local isLocalUserUnder13 = require(script.Parent.isLocalUserUnder13)
local U13PolicyToastStorage = require(Parent.ExpChatShared.U13PolicyToastStorage)
local default = LinkingProtocol.LinkingProtocol.default
local SettingsRoute = LinkingProtocol.Enums.SettingsRoute
local DictationErrorReason = Constants.DictationErrorReason
local FFlagEnableRetryForLinkingProtocolFetch = SharedFlags.FFlagEnableRetryForLinkingProtocolFetch
local FIntLinkingProtocolFetchRetries = SharedFlags.FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS = SharedFlags.FIntLinkingProtocolFetchTimeoutMS
local FFlagExpChatDictationMicToastFix = SharedFlags.FFlagExpChatDictationMicToastFix

if FFlagExpChatDictationMicToastFix then
    FFlagExpChatDictationMicToastFix = game:GetEngineFeature("LinkingResumeOnDataModelThread")
end

local function openMicSettings() -- Line: 53; upvalues: default (val), SettingsRoute (val)
    default:switchToSettingsApp(SettingsRoute.Microphone)
end

local function supportsMicSettingsLink(a1)
    -- Line: 62
    -- upvalues: FFlagEnableRetryForLinkingProtocolFetch (val), FIntLinkingProtocolFetchRetries (val), default (val)
    -- upvalues: SettingsRoute (val), FIntLinkingProtocolFetchTimeoutMS (val)
    -- types: a1: table
    local v1

    if not FFlagEnableRetryForLinkingProtocolFetch then
        local v2, v3 = default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
        return v2 and v3 == true
    end

    local u35 = false
    local u25 = nil

    for i = 0, FIntLinkingProtocolFetchRetries do
        v1 = task.spawn(function() -- Line: 67; upvalues: u35 (ref), u25 (ref), default (upval), SettingsRoute (upval)
            local v1, v2 = default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
            u35 = v1
            u25 = v2
        end)
        a1.current = v1

        task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)

        if coroutine.status(v1) ~= "dead" then
            task.cancel(v1)
        end

        if u25 ~= nil then
            break
        end
    end

    return u35 and u25 == true
end

local u61 = 0

return function(a1)
    -- Line: 95
    -- upvalues: React (val), FFlagExpChatDictationMicToastFix (val), supportsMicSettingsLink (val)
    -- upvalues: useInExperienceLocalization (val), isLocalUserUnder13 (val), U13PolicyToastStorage (val)
    -- upvalues: SetUIBloxToast (val), u61 (ref), DictationErrorReason (val), openMicSettings (val)
    -- types: a1: boolean
    local u4 = React.useRef(false)
    local v1 = {a1}

    React.useEffect(
        function()
            -- Line: 97
            -- upvalues: a1 (val), FFlagExpChatDictationMicToastFix (upval), supportsMicSettingsLink (upval), u4 (val)
            if a1 and FFlagExpChatDictationMicToastFix then
                local u2 = {}
                local u5 = task.spawn(function()
                    -- Line: 102
                    -- upvalues: supportsMicSettingsLink (upval), u2 (val), u4 (upval)
                    local success, err = pcall(supportsMicSettingsLink, u2)
                    u4.current = success and err
                end)

                return function() -- Line: 106; upvalues: u4 (upval), u5 (val), u2 (val)
                    u4.current = false
                    task.cancel(u5)

                    local current = u2.current

                    if current then
                        pcall(task.cancel, current)
                    end
                end
            end

            return nil
        end,
        v1
    )

    local u12 = useInExperienceLocalization()
    local u16 = React.useRef(false)
    local u20 = React.useRef(false)
    local v2 = {u12}
    local v3 = React.useCallback(
        function()
            -- Line: 121
            -- upvalues: u16 (val), isLocalUserUnder13 (upval), U13PolicyToastStorage (upval), SetUIBloxToast (upval)
            -- upvalues: u12 (val)
            if u16.current then
                return
            end

            u16.current = true

            if isLocalUserUnder13() and not U13PolicyToastStorage.hasBeenShown() then
                U13PolicyToastStorage.markShown()

                SetUIBloxToast({
                    toastTitle = u12("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastHeader"),
                    toastSubtitle = u12("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastBody"),
                    onActivated = function() -- Line: 134
                    end,
                })
            end
        end,
        v2
    )
    local v4 = {u12}
    local v5 = {u12}

    return {
        onSessionStarted = v3,
        onPermissionResolved = React.useCallback(
            function(a1, a2)
                -- Line: 138
                -- upvalues: u20 (val), isLocalUserUnder13 (upval), u16 (val), SetUIBloxToast (upval), u12 (val)
                if a1 == "granted" and not u20.current and isLocalUserUnder13() then
                    u20.current = true
                    u16.current = true

                    SetUIBloxToast({
                        toastTitle = u12("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastHeader"),
                        toastSubtitle = u12("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastBody"),
                    })
                end
            end,
            v4
        ),
        onError = React.useCallback(
            function(a1, a2, a3)
                -- Line: 152
                -- upvalues: u61 (upval), DictationErrorReason (upval), u4 (val), SetUIBloxToast (upval), u12 (val)
                -- upvalues: openMicSettings (upval)
                -- types: a3: string?
                u61 = u61 + 1

                if a2 ~= DictationErrorReason.PermissionDenied then
                    SetUIBloxToast({
                        toastTitle = u12(if a2 ~= DictationErrorReason.LanguageUnsupported then "CoreScripts.TextChat.ChatWindow.TranscriptionFailed" else "CoreScripts.TextChat.ChatWindow.TranscriptionLanguageUnsupported"),
                        sequenceNumber = u61,
                    })
                    return
                end

                local current = u4.current
                SetUIBloxToast({
                    toastTitle = u12("CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastHeader"),
                    toastSubtitle = u12(if not current then "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastBodyAlternate" else "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastBody"),
                    sequenceNumber = u61,
                    onActivated = if not current then nil else openMicSettings,
                })
            end,
            v5
        ),
    }
end