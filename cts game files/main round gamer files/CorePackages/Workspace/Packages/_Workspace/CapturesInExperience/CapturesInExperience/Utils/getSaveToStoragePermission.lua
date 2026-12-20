-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getSaveToStoragePermission
-- Decompile time: 3.04 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local UserInputService = game:GetService("UserInputService")
local default = require(Parent.PermissionsProtocol).PermissionsProtocol.default
local SaveCaptureToExternalStorage = require(Parent_2.Thunks.SaveCaptureToExternalStorage)
local SaveCapturesToExternalStorage = require(Parent_2.Thunks.SaveCapturesToExternalStorage)

require(Parent_2.Types)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: default (val), UserInputService (val), SaveCapturesToExternalStorage (val)
    -- upvalues: SaveCaptureToExternalStorage (val)
    -- types: a2: function?
    ((default:hasPermissions({default.Permissions.WRITE_MEDIA_STORAGE})):andThen(function(a1_2)
        -- Line: 15
        -- upvalues: default (upval), UserInputService (upval), a2 (val), a1 (val), a3 (val)
        -- upvalues: SaveCapturesToExternalStorage (upval), SaveCaptureToExternalStorage (upval)
        local v1 = true

        if a1_2.status ~= default.Status.AUTHORIZED then
            v1 = (UserInputService:GetPlatform()) == Enum.Platform.OSX
        end

        if (UserInputService:GetPlatform()) == Enum.Platform.Android and not v1 then
            if not a2 then
                return
            end

            assert(a2 ~= nil, "openPermissionModal is not nil")
            a2()

            return
        end

        if not v1 then
            ((default:requestPermissions({default.Permissions.WRITE_MEDIA_STORAGE})):andThen(function(a1_2)
                -- Line: 26
                -- upvalues: default (upval), a1 (upval), a3 (upval), SaveCapturesToExternalStorage (upval)
                -- upvalues: SaveCaptureToExternalStorage (upval)
                local v1 = true

                if a1_2.status ~= default.Status.AUTHORIZED then
                    v1 = a1_2.status == default.Status.UNSUPPORTED
                end

                if v1 then
                    if #a1 > 0 then
                        a3(SaveCapturesToExternalStorage(a1))
                        return
                    end

                    a3(SaveCaptureToExternalStorage(a1))
                end
            end)):catch(function() -- Line: 38
            end)
            return
        end

        if #a1 > 0 then
            a3(SaveCapturesToExternalStorage(a1))
            return
        end

        a3(SaveCaptureToExternalStorage(a1))
    end)):catch(function() -- Line: 49; upvalues: UserInputService (upval), a2 (val)
        if (UserInputService:GetPlatform()) ~= Enum.Platform.Android or not a2 then
            return
        end

        assert(a2 ~= nil, "openPermissionModal is not nil")
        a2()
    end)
    return nil
end