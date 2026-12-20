-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Linker.Behaviors.useInvokeLinkingProtocol
-- Decompile time: 1.59 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local RunService = game:GetService("RunService")
local Parent = InlineRichText.Parent
local React = require(Parent.React)
local LinkingProtocol = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local default = LinkingProtocol.LinkingProtocol.default
local u28 = (require(InlineRichText.Logger)):new(script.Name)

require(InlineRichText.Types)

local u34 = RunService:IsStudio()

return function(a1)
    -- Line: 17
    -- upvalues: React (val), default (val), u34 (val), DeepLinkSource (val), u28 (val)
    -- types: a1: nil
    return React.useCallback(
        function(a1)
            -- Line: 18
            -- upvalues: default (upval), u34 (upval), DeepLinkSource (upval), u28 (upval)
            -- types: a1: string
            (default:isURLRegistered(a1)):andThen(function(a1_2)
                -- Line: 19
                -- upvalues: u34 (upval), a1 (val), default (upval), DeepLinkSource (upval), u28 (upval)
                if not a1_2 then
                    (default:openURL(a1)):catch(function(a1_2) -- Line: 31; upvalues: u28 (upval), a1 (upval)
                        u28:error("Failed to open URL: ", a1, " with error: ", a1_2)
                    end)
                    return
                end

                if u34 then
                    local v1 = a1
                    print((("[OnActivated Debug] Detected URL with LinkingProtocol: %*"):format(v1)))
                end

                if not default:isInternalDlicEnabled() then
                    default:detectURL(a1)
                    return
                end

                local v2 = default:createInternalDlic(a1, DeepLinkSource.LuaInternal)
                default:detectDeeplinkIntent(v2)
            end)
        end,
        {}
    )
end