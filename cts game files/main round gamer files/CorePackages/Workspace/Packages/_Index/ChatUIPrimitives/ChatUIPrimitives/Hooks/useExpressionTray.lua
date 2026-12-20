-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useExpressionTray
-- Decompile time: 6.31 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(ChatUIPrimitives.Components.ExpressionTray.ExpressionTrayView)

local useExpressionTrayController = require(ChatUIPrimitives.Hooks.useExpressionTrayController)
local useInExperienceLocalization = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local useLayoutMode = require(ChatUIPrimitives.Hooks.useLayoutMode)
local withPresetDisclaimer = require(ChatUIPrimitives.PresetChat.withPresetDisclaimer)
local getExpressionCooldownStore = require(ChatUIPrimitives.getExpressionCooldownStore).getExpressionCooldownStore
local getDefaultCooldownKey = require(ChatUIPrimitives.getDefaultCooldownKey)
local expressionCatalogStore = require(ChatUIPrimitives.expressionCatalogStore)

require(ChatUIPrimitives.createExpressionCatalogResource)
require(ChatUIPrimitives.UniversalMessage.Types)

local FFlagExpChatPresetGroupFooter = require(ChatUIPrimitives.Flags.FFlagExpChatPresetGroupFooter)
local FFlagExpChatExpressionTrayRecoverFromSendError = require(ChatUIPrimitives.Flags.FFlagExpChatExpressionTrayRecoverFromSendError)
local u67 = game:DefineFastInt("PresetChatCooldownLuaMs", 10000) / 1000
local disabled = Signals.createSignal("disabled")
local u73 = Signals.createSignal({})
local u76 = Signals.createSignal(nil)
local u77 = {}

return function(a1)
    -- Line: 73
    -- upvalues: useLayoutMode (val), expressionCatalogStore (val), SignalsReact (val), disabled (val), u73 (val)
    -- upvalues: u76 (val), u77 (val), FFlagExpChatPresetGroupFooter (val), useInExperienceLocalization (val)
    -- upvalues: React (val), withPresetDisclaimer (val), getExpressionCooldownStore (val)
    -- upvalues: useExpressionTrayController (val), u67 (val), getDefaultCooldownKey (val)
    -- upvalues: FFlagExpChatExpressionTrayRecoverFromSendError (val)
    -- types: a1: table?
    local status, u63
    local v1 = useLayoutMode()
    local catalogResource = if not a1 then nil else a1.catalogResource
    local u8 = if a1 == nil then nil else if catalogResource ~= nil then nil else expressionCatalogStore
    local v2 = SignalsReact.useSignalState(if u8 == nil then disabled else u8.getStatus)
    local v3 = SignalsReact.useSignalState(if u8 == nil then u73 else u8.getCategoryGroups)
    local v4 = SignalsReact.useSignalState(if catalogResource == nil then u76 else catalogResource.getCatalog)

    if catalogResource == nil then
        status = v2
        u63 = v3
    else
        status = if v4 == nil then "disabled" else v4.status
        local categoryGroups = if v4 == nil then nil else v4.categoryGroups
        u63 = if categoryGroups == nil then u77 else categoryGroups
    end

    if FFlagExpChatPresetGroupFooter then
        local u54 = useInExperienceLocalization()
        local v5 = {u63, u54}
        u63 = React.useMemo(
            function() -- Line: 102; upvalues: withPresetDisclaimer (upval), u63 (ref), u54 (val)
                return withPresetDisclaimer(u63, u54)
            end,
            v5
        )
    end

    local u78 = getExpressionCooldownStore(if not a1 then nil else a1.cooldownScope)
    local v6 = SignalsReact.useSignalState(u78.getCooldownEndsAtByKey)
    local v7 = useExpressionTrayController({categoryGroups = u63})
    local close = v7.close
    local u92 = React.useRef(false)
    local canSend = if not a1 then false else a1.canSend
    local v8 = {canSend, catalogResource, u8, close}

    React.useEffect(
        function() -- Line: 119; upvalues: catalogResource (val), canSend (val), close (val), u8 (val)
            local u0 = catalogResource

            if u0 ~= nil then
                if not canSend then
                    close()
                    return
                end

                u0.acquire()

                return function() -- Line: 127; upvalues: u0 (val)
                    u0.release()
                end
            end

            if canSend and u8 ~= nil then
                u8.acquire()
                return function() -- Line: 137; upvalues: u8 (upval)
                    u8.release()
                end
            end

            close()
        end,
        v8
    )

    local onKeyboardActivated = if not a1 then nil else a1.onKeyboardActivated
    local v9 = {close, onKeyboardActivated}
    local v10 = React.useCallback(
        function() -- Line: 143; upvalues: close (val), onKeyboardActivated (val)
            close()

            if onKeyboardActivated then
                onKeyboardActivated()
            end
        end,
        v9
    )
    local sendExpression = if not a1 then nil else a1.sendExpression
    local cooldownDurationSeconds = if not a1 then
        u67
    else
        if a1.cooldownDurationSeconds == nil then u67 else a1.cooldownDurationSeconds
    local v11 = {sendExpression, cooldownDurationSeconds, close, u78}
    local v12 = React.useCallback(
        function(a1)
            -- Line: 154
            -- upvalues: sendExpression (val), getDefaultCooldownKey (upval), u78 (val), u92 (val)
            -- upvalues: cooldownDurationSeconds (val), close (val)
            -- upvalues: FFlagExpChatExpressionTrayRecoverFromSendError (upval)
            if sendExpression == nil then
                return
            end

            local u4 = getDefaultCooldownKey(a1)

            if u4 ~= nil then
                local v1 = u78.getCooldownEndsAt(u4)

                if v1 ~= nil and os.clock() < v1 then
                    return
                end
            end

            if u92.current then
                return
            end

            u92.current = true

            if u4 ~= nil then
                u78.startCooldown(u4, os.clock() + cooldownDurationSeconds)
            end

            close()

            task.spawn(function()
                -- Line: 176
                -- upvalues: FFlagExpChatExpressionTrayRecoverFromSendError (upval), sendExpression (upval), a1 (val)
                -- upvalues: u92 (upval), u4 (val), u78 (upval)
                if not FFlagExpChatExpressionTrayRecoverFromSendError then
                    local v1 = sendExpression(a1)
                    u92.current = false

                    if not v1 and u4 ~= nil then
                        u78.clearCooldown(u4)
                    end

                    return
                end

                local success, err = pcall(sendExpression, a1)
                u92.current = false

                if success and not err and u4 ~= nil then
                    u78.clearCooldown(u4)
                end

                if success then
                    return
                end

                error(err, 0)
            end)
        end,
        v11
    )
    local onOpenChanged = if not a1 then nil else a1.onOpenChanged
    v11 = canSend

    if v11 then
        v11 = false

        if status == "enabled" then
            v11 = #u63 > 0
        end
    end

    local u207 = v7.isOpen and v11
    local v13 = {u207, onOpenChanged}

    React.useEffect(
        function() -- Line: 204; upvalues: onOpenChanged (val), u207 (val)
            if onOpenChanged then
                onOpenChanged(u207)
            end
        end,
        v13
    )

    if a1 == nil then
        return nil
    end

    return {
        isVisible = v11,
        isOpen = v7.isOpen,
        layoutMode = v1,
        focusNavEnabled = a1.focusNavEnabled,
        canLocalUserChat = a1.canLocalUserChat,
        footerText = a1.footerText,
        categoryGroups = u63,
        activeGroupId = v7.activeGroupId,
        cooldownDurationSeconds = cooldownDurationSeconds,
        cooldownEndsAtByKey = v6,
        onEntryActivated = v7.onEntryActivated,
        onPressedOutside = close,
        onGroupActivated = v7.onGroupActivated,
        onExpressionActivated = v12,
        onKeyboardActivated = v10,
    }
end