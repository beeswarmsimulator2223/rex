-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.openDeepLink
-- Decompile time: 1.56 ms

local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local Parent = BuildExperiencePlaytestLaunch.Parent
local LinkingProtocol = require(Parent.LinkingProtocol)
local leaveExperience = require(BuildExperiencePlaytestLaunch.leaveExperience)
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local default = LinkingProtocol.LinkingProtocol.default

return function(a1, a2)
    -- Line: 10
    -- upvalues: default (val), DeepLinkSource (val), leaveExperience (val)
    -- types: a1: string, a2: boolean
    if not default:isInternalDlicEnabled() then
        if a2 then
            leaveExperience(function() -- Line: 21; upvalues: default (upval), a1 (val)
                default:detectURL(a1)
            end)
            return
        end

        default:detectURL(a1)

        return
    end

    local u12 = default:createInternalDlic(a1, DeepLinkSource.LuaInternal)

    if a2 then
        leaveExperience(function() -- Line: 14; upvalues: default (upval), u12 (val)
            default:detectDeeplinkIntent(u12)
        end)
        return
    end

    default:detectDeeplinkIntent(u12)
end