-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useDictationFTUX
-- Decompile time: 4.90 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local useIsChatBackgroundVisible = require(ExpChat.Stores.GetTransparencyStore.useIsChatBackgroundVisible)
local usePausableTimeout = require(ExpChat.Stores.GetTransparencyStore.usePausableTimeout)
local DictationAnalytics = require(script.Parent.DictationAnalytics)
local DictationFTUXStorage = require(script.Parent.DictationFTUXStorage)

return function(a1)
    -- Line: 44
    -- upvalues: useIsChatBackgroundVisible (val), GetTransparencyStore (val), SignalsReact (val), React (val)
    -- upvalues: DictationFTUXStorage (val), DictationAnalytics (val), usePausableTimeout (val)
    -- types: a1: table
    local v1 = useIsChatBackgroundVisible()
    local v2 = SignalsReact.useSignalState((GetTransparencyStore(false)).getIsTextBoxFocused)
    local v3, u14 = React.useState(function() -- Line: 53; upvalues: DictationFTUXStorage (upval)
        return DictationFTUXStorage.hasBeenDismissed()
    end)
    local v4, u19 = React.useState(function() -- Line: 56; upvalues: DictationFTUXStorage (upval)
        return DictationFTUXStorage.hasBeenUsed()
    end)
    local u24 = React.useCallback(
        function(a1) -- Line: 60; upvalues: u14 (val), DictationFTUXStorage (upval), DictationAnalytics (upval)
            u14(function(a1_2)
                -- Line: 63
                -- upvalues: DictationFTUXStorage (upval), DictationAnalytics (upval), a1 (val)
                if a1_2 then
                    return a1_2
                end

                DictationFTUXStorage.markDismissed()

                local fire = DictationAnalytics.fire
                local FtuxDismiss = DictationAnalytics.Events.FtuxDismiss
                local v1 = {}
                v1[DictationAnalytics.Properties.SttMode] = DictationAnalytics.Modes.Continuous
                local DismissReason = DictationAnalytics.Properties.DismissReason
                v1[DismissReason] = a1 or DictationAnalytics.DismissReasons.UserInteraction

                fire(FtuxDismiss, v1)

                return true
            end)
        end,
        {}
    )
    local v5 = React.useCallback(
        function() -- Line: 77; upvalues: u19 (val), DictationFTUXStorage (upval)
            u19(function(a1) -- Line: 78; upvalues: DictationFTUXStorage (upval)
                if a1 then
                    return a1
                end

                DictationFTUXStorage.markUsed()

                return true
            end)
        end,
        {}
    )
    local isEligible = v4

    if isEligible then
        isEligible = not v3

        if isEligible then
            isEligible = a1.isEligible

            if isEligible then
                isEligible = not a1.isComposing

                if isEligible then
                    isEligible = not a1.isActive

                    if isEligible then
                        isEligible = not v2

                        if isEligible then
                            isEligible = v1
                        end
                    end
                end
            end
        end
    end

    local v6 = {u24}
    usePausableTimeout(
        isEligible,
        10,
        (React.useCallback(
            function() -- Line: 102; upvalues: u24 (val), DictationAnalytics (upval)
                u24(DictationAnalytics.DismissReasons.Visibility)
            end,
            v6
        ))
    )

    local u55 = React.useRef(false)
    local v7 = {isEligible}

    React.useEffect(
        function() -- Line: 111; upvalues: isEligible (val), u55 (val), DictationAnalytics (upval)
            if isEligible and not u55.current then
                u55.current = true
                local fire = DictationAnalytics.fire
                local FtuxShown = DictationAnalytics.Events.FtuxShown
                local v1 = {}
                v1[DictationAnalytics.Properties.SttMode] = DictationAnalytics.Modes.Continuous

                fire(FtuxShown, v1)
            end
        end,
        v7
    )

    return {shouldShow = isEligible, dismiss = u24, markUsed = v5}
end