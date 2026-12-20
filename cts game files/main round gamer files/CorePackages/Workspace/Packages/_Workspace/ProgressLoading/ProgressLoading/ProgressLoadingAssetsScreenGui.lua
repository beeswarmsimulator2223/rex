-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.ProgressLoadingAssetsScreenGui
-- Decompile time: 3.18 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ProgressLoadingAssets = require(script.Parent.ProgressLoadingAssets)
local ProgressLoadingTelemetry = require(script.Parent.ProgressLoadingTelemetry)
local GetDeferredAssetStore = require(script.Parent.Stores.GetDeferredAssetStore)
local Constants = require(script.Parent.Constants)

local function getIsLoadingAssets(a1) -- Line: 14; upvalues: GetDeferredAssetStore (val)
    local v1 = GetDeferredAssetStore(a1)

    if v1 then
        return (v1.getDownloadStatus(a1)) == Enum.PrefetchDownloadStatus.InProgress
    end

    return false
end

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: SignalsReact (val), getIsLoadingAssets (val), React (val), ProgressLoadingTelemetry (val)
    -- upvalues: Constants (val), ProgressLoadingAssets (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalState(getIsLoadingAssets)
    local v1, u9 = React.useState(u4)
    local v2 = {u4}

    React.useEffect(
        function() -- Line: 32; upvalues: u4 (val), ProgressLoadingTelemetry (upval), u9 (val)
            if u4 then
                ProgressLoadingTelemetry.logLoadingAssetsActivated()
                u9(true)
            end
        end,
        v2
    )

    local v3 = React.useCallback(
        function() -- Line: 39; upvalues: ProgressLoadingTelemetry (upval), u9 (val)
            ProgressLoadingTelemetry.logLoadingAssetsDeactivated()
            u9(false)
        end,
        {}
    )

    if not v1 then
        return nil
    end

    local createElement = React.createElement
    local v4 = {
        Enabled = true,
        ClipToDeviceSafeArea = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local displayOrder = a1.displayOrder or Constants.DISPLAY_ORDER
    v4.DisplayOrder = displayOrder
    v4.ScreenInsets = Enum.ScreenInsets.None

    return createElement(
        "ScreenGui",
        v4,
        {
            ProgressLoadingAssets = React.createElement(
                ProgressLoadingAssets,
                {isVisible = u4, onHideComplete = v3}
            ),
        }
    )
end)