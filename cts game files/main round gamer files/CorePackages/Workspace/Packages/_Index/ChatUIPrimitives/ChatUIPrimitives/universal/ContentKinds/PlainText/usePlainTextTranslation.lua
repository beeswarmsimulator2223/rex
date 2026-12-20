-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.usePlainTextTranslation
-- Decompile time: 2.36 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local TranslationSettingContext = require(script.Parent.Parent.Parent.MessageList.TranslationSettingContext)

require(script.Parent.PlainTextTypes)

local plainTextTranslation = require(script.Parent.plainTextTranslation)
local u35 = Signals.createSignal(nil)

return function(a1, a2)
    -- Line: 21
    -- upvalues: TranslationSettingContext (val), React (val), SignalsReact (val), u35 (val), Signals (val)
    -- upvalues: plainTextTranslation (val)
    local u4 = TranslationSettingContext.useIsTranslationSettingEnabled()
    local v1, u9 = React.useState(true)
    local v2 = {(SignalsReact.useSignalState(a2 or u35))}

    React.useEffect(
        function() -- Line: 31; upvalues: u9 (val)
            u9(true)
        end,
        v2
    )

    v2 = {a1, u4}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 35; upvalues: Signals (upval), plainTextTranslation (upval), a1 (val), u4 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 36
                    -- upvalues: plainTextTranslation (upval), a1 (upval), u4 (upval)
                    return plainTextTranslation.shouldOfferTranslation(a1(a1_2), u4)
                end)
            end,
            v2
        ))
    )
    v2 = React.useCallback(
        function() -- Line: 42; upvalues: u9 (val)
            u9(function(a1) -- Line: 43; types: a1: boolean
                return not a1
            end)
        end,
        {}
    )
    local u43 = v3 and v1
    local v4 = {a1, u43}

    return {
        isOffered = v3,
        shouldShowTranslation = u43,
        getText = React.useMemo(
            function() -- Line: 49; upvalues: plainTextTranslation (upval), a1 (val), u43 (val)
                return function(a1_2) -- Line: 50; upvalues: plainTextTranslation (upval), a1 (upval), u43 (upval)
                    return plainTextTranslation.resolveDisplayText(a1(a1_2), u43)
                end
            end,
            v4
        ),
        onToggle = v2,
    }
end