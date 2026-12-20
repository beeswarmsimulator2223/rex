-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.recordLogin
-- Decompile time: 1.32 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local LoginResult = require(AuthCommon.Models.LoginResult)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)

require(AuthCommon.Utils.PreviousAccountEntry)

local prunePreviousAccountsList = require(AuthCommon.Utils.prunePreviousAccountsList)
local Parent = AuthCommon.Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: AppStorageUtilities (val), LoginResult (val), Cryo (val), prunePreviousAccountsList (val)
    -- types: a2: string, a3: string?
    if a1.user.id ~= nil and a1.user.id ~= "0" then
        if a1.user.name ~= nil and a1.user.name ~= "" then
            local v1 = AppStorageUtilities.getPreviousAccountsList()
            local name = a3

            if name == nil then
                name = a1.user.name
            end

            local v2 = os.time()
            local v3 = LoginResult.hasTwoStepData(a1)

            if v3 then
                v2 = nil
            end

            local v4 = {
                showInAccountPicker = true,
                userId = a1.user.id,
                userIdentifier = name,
                loginMethod = a2,
                username = a1.user.name,
                signInTimestamp = v2,
            }
            local v5 = v1[a1.user.id]

            if v5 == nil then
                v1[a1.user.id] = v4
            else
                if not v3 then
                    v4.signOutTimestamp = Cryo.None
                end

                v1[a1.user.id] = (Cryo.Dictionary.join(v5, v4))
            end

            AppStorageUtilities.setPreviousAccountsList(v1)
            prunePreviousAccountsList()

            return true
        end

        return false
    end

    return false
end