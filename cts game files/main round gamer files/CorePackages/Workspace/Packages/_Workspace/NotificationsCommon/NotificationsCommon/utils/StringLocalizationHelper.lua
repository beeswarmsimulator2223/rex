-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.StringLocalizationHelper
-- Decompile time: 1.99 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NotificationsCommon = script:FindFirstAncestor("NotificationsCommon")

require(NotificationsCommon.type)

local RobloxTranslator = require(Parent.RobloxTranslator)

return {
    getLocalizedStrings = function(a1)
        -- Line: 13
        -- upvalues: React (val), LocalizationRoactContext (val), useLocalization (val), RobloxTranslator (val)
        local err, success

        if React.useContext(LocalizationRoactContext) ~= nil then
            return useLocalization(a1)
        end

        local v1 = {}

        for k, v in pairs(a1) do
            success, err = pcall(function() -- Line: 24; upvalues: RobloxTranslator (upval), v (val)
                return RobloxTranslator:FormatByKey(v)
            end)

            if not success then
                v1[k] = v
            else
                v1[k] = err
            end
        end

        return v1
    end,
}