-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Linker.useLinkerOnActivated
-- Decompile time: 1.19 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local React = require(Parent.React)
local useNavigateToWebview = require(InlineRichText.Linker.Behaviors.useNavigateToWebview)
local useInvokeLinkingProtocol = require(InlineRichText.Linker.Behaviors.useInvokeLinkingProtocol)
local useShowErrorToast = require(InlineRichText.Linker.Behaviors.useShowErrorToast)
local LinkBehavior = require(InlineRichText.Enums.LinkBehavior)
local u35 = (require(InlineRichText.Logger)):new(script.Name)

require(InlineRichText.Types)

return function(a1)
    -- Line: 18
    -- upvalues: useNavigateToWebview (val), useInvokeLinkingProtocol (val), useShowErrorToast (val), LinkBehavior (val)
    -- upvalues: React (val), u35 (val)
    -- types: a1: table
    local u9 = {
        [LinkBehavior.Webview] = useNavigateToWebview(),
        [LinkBehavior.LinkingProtocol] = useInvokeLinkingProtocol(),
        [LinkBehavior.ErrorToast] = useShowErrorToast({errorToastTextOverride = a1.errorToastTextOverride}),
    }
    return (React.useCallback(
        function(a1) -- Line: 31; upvalues: u9 (val), u35 (upval)
            local v1 = u9[a1.linkBehavior]

            if v1 then
                v1(a1.url)
                return
            end

            u35:error((("Link activation failed with invalid link behavior: %*. This behavior is either invalid or doesn't support activation."):format(a1.linkBehavior)))
        end,
        {u9}
    ))
end