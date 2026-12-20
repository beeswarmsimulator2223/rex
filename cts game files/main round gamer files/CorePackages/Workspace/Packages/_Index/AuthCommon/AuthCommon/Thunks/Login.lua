-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.Login
-- Decompile time: 2.37 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local LoginByEmail = require(AuthCommon.Thunks.LoginByEmail)
local LoginByPhone = require(AuthCommon.Thunks.LoginByPhone)
local LoginByUsername = require(AuthCommon.Thunks.LoginByUsername)
local isStringEmail = require(AuthCommon.Utils.isStringEmail)
local isStringPhone = require(AuthCommon.Utils.isStringPhone)
local FFlagEnableCrossDeviceMagicSignIn = require(AuthCommon.Parent.SharedFlags.FFlagEnableCrossDeviceMagicSignIn)
local u37 = not require(AuthCommon.Parent.AppCommonLib).isTenFootInterface()
    or FFlagEnableCrossDeviceMagicSignIn

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 16
    -- upvalues: isStringEmail (val), u37 (val), LoginByEmail (val), isStringPhone (val), LoginByPhone (val)
    -- upvalues: LoginByUsername (val)
    -- types: a10: boolean?
    return function(a1_2)
        -- Line: 28
        -- upvalues: isStringEmail (upval), a2 (val), a9 (val), u37 (upval), LoginByEmail (upval), a1 (val), a3 (val)
        -- upvalues: a4 (val), a5 (val), a6 (val), a7 (val), a8 (val), a10 (val), isStringPhone (upval)
        -- upvalues: LoginByPhone (upval), LoginByUsername (upval)
        if isStringEmail(a2) and not a9 and u37 then
            return a1_2:dispatch((LoginByEmail(a1, a2, a3, a4, a5, a6, a7, a8, a10)))
        end

        if isStringPhone(a2) and not a9 and u37 then
            return a1_2:dispatch((LoginByPhone(a1, a2, a3, a4, a5, a6, a7, a8, a10)))
        end

        return a1_2:dispatch((LoginByUsername(a1, a2, a3, a4, a5, a6, a7)))
    end
end