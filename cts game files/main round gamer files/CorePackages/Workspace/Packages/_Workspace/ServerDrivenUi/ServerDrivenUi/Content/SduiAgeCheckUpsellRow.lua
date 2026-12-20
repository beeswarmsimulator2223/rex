-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiAgeCheckUpsellRow
-- Decompile time: 3.36 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local IXPService = game:GetService("IXPService")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.SduiCompat)

local SduiContentRow = (require(Parent.SduiSharedContent)).SduiContentRow
local AgeCheckUpsellDismissedData = (require(Parent.GameDetail)).AgeCheckUpsellDismissedData
local u33 = game:DefineFastFlag("LuaAppEdpFaeIxpEnabled", false)
local u39 = game:DefineFastString("LuaAppEdpFaeIxpLayer", "PlayerApp.GameDetailsPage.Exposure")

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: SignalsReact (val), AgeCheckUpsellDismissedData (val), u33 (val), React (val), IXPService (val)
    -- upvalues: u39 (val), SduiContentRow (val)
    -- types: a1: table
    local u5 = SignalsReact.useSignalState(AgeCheckUpsellDismissedData.getIsAgeCheckUpsellDismissed)

    if u33 then
        local v1 = {u5}
        React.useEffect(
            function() -- Line: 47; upvalues: u5 (val), IXPService (upval), u39 (upval)
                if not u5 then
                    IXPService:LogFlagLinkedUserLayerExposure(u39)
                end
            end,
            v1
        )
    end

    if u5 then
        return nil
    end

    return React.createElement(SduiContentRow, a1)
end)