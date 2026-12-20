-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.useSplitPaneEducationalTourVideoPreload
-- Decompile time: 4.13 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local FFlagSplitPaneMicroGamepadPointerControls = require(Parent.SharedFlags).FFlagSplitPaneMicroGamepadPointerControls
local SplitPaneEducationalTourSteps = require(script.Parent.SplitPaneEducationalTourSteps)
local getSplitPaneEducationalTourVideoAssetId = require(script.Parent.getSplitPaneEducationalTourVideoAssetId)

local function getPreloadAssetIds(a1)
    -- Line: 20
    -- upvalues: SplitPaneEducationalTourSteps (val), getSplitPaneEducationalTourVideoAssetId (val)
    -- types: a1: boolean
    local v1
    local u39 = {}
    local u36 = {}

    local function add(a1) -- Line: 23; upvalues: u36 (val), u39 (val); types: a1: string
        if not u36[a1] then
            u36[a1] = true
            table.insert(u39, a1)
        end
    end

    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in SplitPaneEducationalTourSteps, v2, v3 do
        v1 = getSplitPaneEducationalTourVideoAssetId(j, v4, false)

        if not u36[v1] then
            u36[v1] = true
            table.insert(u39, v1)
        end

        if i == 1 then
            v1 = getSplitPaneEducationalTourVideoAssetId(j, v4, true)

            if not u36[v1] then
                u36[v1] = true
                table.insert(u39, v1)
            end
        end
    end

    return u39
end

return function(a1, a2)
    -- Line: 38
    -- upvalues: FFlagSplitPaneMicroGamepadPointerControls (val), useIsTvRemoteDevice (val), Responsive (val)
    -- upvalues: React (val), getPreloadAssetIds (val)
    -- types: a1: boolean, a2: table?
    local v1 = if not FFlagSplitPaneMicroGamepadPointerControls then false else useIsTvRemoteDevice()
    local u14 = false

    if Responsive.usePreferredInput() == Responsive.Input.Directional then
        u14 = not v1
    end

    local u18 = React.useRef(false)
    local v2 = {a1, u14, a2}

    React.useEffect(
        function() -- Line: 45; upvalues: a1 (val), u18 (val), a2 (val), getPreloadAssetIds (upval), u14 (val)
            if a1 and not u18.current then
                u18.current = true
                local ContentProvider = a2

                if not ContentProvider then
                    ContentProvider = game:GetService("ContentProvider")
                end

                local u13 = getPreloadAssetIds(u14)
                task.spawn(function() -- Line: 53; upvalues: ContentProvider (val), u13 (val)
                    pcall(function() -- Line: 54; upvalues: ContentProvider (upval), u13 (upval)
                        ContentProvider:PreloadAsync(u13)
                    end)
                end)
            end
        end,
        v2
    )
end