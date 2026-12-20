-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.InExperienceTransferApp
-- Decompile time: 4.75 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local InExperienceTransferFlow = require(CurrencyTransfers.Flows.InExperienceTransferFlow)
local InExperienceTransferUpsellApp = require(CurrencyTransfers.Components.InExperienceTransferUpsellApp)
local useInExperienceTransferListenerEffect = require(CurrencyTransfers.Hooks.useInExperienceTransferListenerEffect)

return function()
    -- Line: 10
    -- upvalues: React (val), useInExperienceTransferListenerEffect (val), InExperienceTransferFlow (val)
    -- upvalues: SharedFlags (val), InExperienceTransferUpsellApp (val)
    local u3, u4 = React.useState(nil)
    local v1 = React.useCallback(
        function(a1) -- Line: 13; upvalues: u4 (val)
            u4(function(a1_2) -- Line: 16; upvalues: a1 (val)
                if a1_2 ~= nil then
                    return a1_2
                end

                return a1
            end)
        end,
        {}
    )
    local u14 = React.useCallback(
        function() -- Line: 24; upvalues: u4 (val)
            u4(nil)
        end,
        {}
    )

    useInExperienceTransferListenerEffect(v1)

    local v2 = {u3, u14}
    local v3 = React.useMemo(
        function() -- Line: 33; upvalues: u3 (val), InExperienceTransferFlow (upval), u14 (val)
            if u3 == nil then
                return nil
            end

            return InExperienceTransferFlow({initiateResponse = u3, onClose = u14})
        end,
        v2
    )
    local v4 = if not SharedFlags.GetEngineFeatureEnablePromptRobuxTransferDedicatedUpsellEvent() then
        nil
    else
        React.createElement(InExperienceTransferUpsellApp)

    if not (if not v3 then
            nil
        else
            React.createElement(
                "ScreenGui",
                {
                    DisplayOrder = 8,
                    ScreenInsets = Enum.ScreenInsets.None,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                },
                {InExperienceTransferFlow = v3}
            ))
        and not v4 then
        return nil
    end

    if not v4 then
        return v2
    end

    return React.createElement(
        React.Fragment,
        nil,
        {FlowScreen = v2, UpsellApp = v4}
    )
end