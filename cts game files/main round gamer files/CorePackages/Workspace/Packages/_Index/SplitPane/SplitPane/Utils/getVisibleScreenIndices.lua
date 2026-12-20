-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.getVisibleScreenIndices
-- Decompile time: 3.62 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitView = require(Parent.AppSplitView)

require(Parent.Navigation)

local isSupportPaneScreen = require(script.Parent.isSupportPaneScreen)
local stackScreenRules = require(script.Parent.stackScreenRules)

require(script.Parent.Parent.Hooks.useSplitLayoutStatus)

local SupportPaneMode = AppSplitView.Enums.SupportPaneMode

local function isOpaqueScreen(a1) -- Line: 17
    local options = a1.options
    local v1 = true

    if options ~= nil then
        v1 = not options.transparent and not options.overlayEnabled
    end

    return v1
end

return function(a1, a2)
    -- Line: 22
    -- upvalues: SupportPaneMode (val), stackScreenRules (val), isSupportPaneScreen (val)
    -- types: a1: table
    local options, v1, v2
    local v3 = {}
    local isSplitLayoutEnabled = false

    if a2 ~= nil then
        isSplitLayoutEnabled = a2.isSplitLayoutEnabled and a2.isSplitEnabled
    end

    local isRouteActiveOnPane = isSplitLayoutEnabled and a2.isRouteActiveOnPane
    local paneIndices = if not isRouteActiveOnPane then {} else a2.paneIndices
    local supportPaneMode = if not isSplitLayoutEnabled then nil else a2.supportPaneMode

    if isRouteActiveOnPane and supportPaneMode ~= SupportPaneMode.Collapsed and #paneIndices > 0 then
        v3[paneIndices[#paneIndices]] = true
    end

    local v4 = isRouteActiveOnPane and supportPaneMode == SupportPaneMode.Expanded
    local v5 = stackScreenRules.getTopEligibleIndex(a1)
    local v6, v7 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v6[i]

        if table.find(paneIndices, i) == nil
            and not stackScreenRules.isScreenSkippedByStack(v1, v7) then
            if isSplitLayoutEnabled and stackScreenRules.isLiftableOverlayScreen(v1) then
                if v5 < i then
                    v3[i] = true
                end

                continue
            end

            if not v4 then
                v3[i] = true
                options = v1.descriptor.options
                v2 = true

                if options ~= nil then
                    v2 = not options.transparent and not options.overlayEnabled
                end

                if v2 or isSplitLayoutEnabled and isSupportPaneScreen(v1) then
                    v4 = true
                end
            elseif i <= v5 or not isSplitLayoutEnabled then
                break
            end
        end
    end

    return v3
end