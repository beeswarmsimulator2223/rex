-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.requestMicPermission
-- Decompile time: 2.22 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local default = require(Parent.PermissionsProtocol).PermissionsProtocol.default
local u11 = {Granted = "granted", Denied = "denied", AlreadyAllowed = "already_allowed"}

return {
    requestMicPermission = function() -- Line: 23; upvalues: default (val), u11 (val)
        return ((default:hasPermissions({default.Permissions.MICROPHONE_ACCESS})):andThen(function(a1)
            -- Line: 25
            -- upvalues: default (upval), u11 (upval)
            if a1.status == default.Status.AUTHORIZED then
                return {status = u11.AlreadyAllowed}
            end

            return (default:requestPermissions({default.Permissions.MICROPHONE_ACCESS})):andThen(function(a1)
                -- Line: 30
                -- upvalues: default (upval), u11 (upval)
                if a1.status == default.Status.AUTHORIZED then
                    return {status = u11.Granted}
                end

                return {status = u11.Denied}
            end)
        end)):catch(function(a1) -- Line: 37; upvalues: u11 (upval)
            return {status = u11.Denied, error = tostring(a1)}
        end)
    end,
    PermissionStatus = u11,
}