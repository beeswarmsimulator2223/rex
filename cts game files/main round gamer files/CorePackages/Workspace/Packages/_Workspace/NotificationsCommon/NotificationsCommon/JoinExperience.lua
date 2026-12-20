-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.JoinExperience
-- Decompile time: 3.94 ms

local Parent = script.Parent.Parent
local LinkingProtocol_2 = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocol_2.Enums.DeepLinkSource
local default = LinkingProtocol_2.LinkingProtocol.default
local isSubjectToDesktopPolicies = (require(Parent.SharedFlags)).isSubjectToDesktopPolicies

return function(a1, a2) -- Line: 12; upvalues: default (val), DeepLinkSource (val), isSubjectToDesktopPolicies (val)
    return pcall(function()
        -- Line: 13
        -- upvalues: a2 (val), default (upval), a1 (val), DeepLinkSource (upval), isSubjectToDesktopPolicies (upval)
        if not a2 then
            (default:isURLRegistered(a1)):andThen(function(a1_2)
                -- Line: 51
                -- upvalues: default (upval), a1 (upval), DeepLinkSource (upval)
                if not a1_2 then
                    return
                end

                if not default:isInternalDlicEnabled() then
                    default:detectURL(a1)
                    return
                end

                local v1 = default:createInternalDlic(a1, DeepLinkSource.LuaInternal)
                default:detectDeeplinkIntent(v1)
            end)
            return
        end

        if not default:isInternalDlicEnabled() then
            if not isSubjectToDesktopPolicies() then
                game:Shutdown()
            end

            ;(default:isURLRegistered(a1)):andThen(function(a1_2) -- Line: 37; upvalues: default (upval), a1 (upval)
                if a1_2 then
                    default:detectURL(a1)
                    return
                end

                game:Shutdown()
                default:detectURL(a1)
            end)

            return
        end

        local u11 = default:createInternalDlic(a1, DeepLinkSource.LuaInternal)

        if not isSubjectToDesktopPolicies() then
            game:Shutdown()
        end

        ;(default:isURLRegistered(a1)):andThen(function(a1) -- Line: 21; upvalues: default (upval), u11 (val)
            if a1 then
                default:detectDeeplinkIntent(u11)
                return
            end

            game:Shutdown()
            default:detectDeeplinkIntent(u11)
        end)
    end)
end