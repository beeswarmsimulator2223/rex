-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Linker.Behaviors.useNavigateToWebview
-- Decompile time: 1.37 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(InlineRichText.Types)

local FFlagInlineRichTextUseWebViewService = require(Parent.SharedFlags).FFlagInlineRichTextUseWebViewService
local openWebView = require(InlineRichText.Utils.openWebView)

return function(a1)
    -- Line: 20
    -- upvalues: FFlagInlineRichTextUseWebViewService (val), React (val), openWebView (val), useDispatch (val)
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- types: a1: nil
    if FFlagInlineRichTextUseWebViewService then
        return React.useCallback(
            function(a1) -- Line: 22; upvalues: openWebView (upval); types: a1: string
                openWebView(a1)
            end,
            {}
        )
    end

    local u8 = useDispatch()

    return React.useCallback(
        function(a1)
            -- Line: 27
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u8 (val)
            -- upvalues: NavigateDown (upval)
            -- types: a1: string
            local v1 = {name = AppPage.GenericWebPage, detail = a1}

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u8(NavigateDown(v1))
        end,
        {u8}
    )
end