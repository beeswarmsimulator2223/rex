-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation
-- Decompile time: 2.66 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local translate = require(script.Parent.translate)
local FFlagAbuseReportTranslateColorWrapper = require(GenericAbuseReporting.Flags.FFlagAbuseReportTranslateColorWrapper)
local useTokens = Foundation.Hooks.useTokens
local translateIntoString = translate.translateIntoString
local translateIntoRichTextString = translate.translateIntoRichTextString
local u27 = React.createContext(nil)

return {
    ArTranslationContext = u27,
    ArTranslationProvider = function(a1)
        -- Line: 31
        -- upvalues: FFlagAbuseReportTranslateColorWrapper (val), useTokens (val), React (val)
        -- upvalues: translateIntoString (val), translateIntoRichTextString (val), u27 (val)
        -- types: a1: table
        local v1 = if not FFlagAbuseReportTranslateColorWrapper then nil else useTokens()
        local u18 = if not FFlagAbuseReportTranslateColorWrapper then
            nil
        else
            ("#%*"):format((v1.Color.Content.Link.Color3:ToHex()))

        return React.createElement(
            u27.Provider,
            {
                value = React.useMemo(
                    function()
                        -- Line: 37
                        -- upvalues: translateIntoString (upval), a1 (val), translateIntoRichTextString (upval)
                        -- upvalues: u18 (val)
                        return {
                            translateIntoString = function(a1_2) -- Line: 38; upvalues: translateIntoString (upval), a1 (upval)
                                return translateIntoString(a1.translations, a1_2)
                            end,
                            translateIntoRichTextString = function(a1_2, a2)
                                -- Line: 42
                                -- upvalues: translateIntoRichTextString (upval), a1 (upval), u18 (upval)
                                -- types: a2: boolean?
                                return translateIntoRichTextString(a1.translations, a1_2, u18, a2)
                            end,
                        }
                    end,
                    {a1.translations, u18}
                ),
            },
            a1.children
        )
    end,
    useArTranslation = function() -- Line: 60; upvalues: React (val), u27 (val)
        local v1 = React.useContext(u27)

        if not v1 then
            error("Invalid use of `useArTranslation` hook. Ensure your component has an ancestor wrapped in `ArTranslationProvider`")
        end

        return v1
    end,
}