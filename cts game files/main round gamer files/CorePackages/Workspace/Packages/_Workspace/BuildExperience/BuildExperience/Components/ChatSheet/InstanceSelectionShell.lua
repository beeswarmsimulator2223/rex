-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.InstanceSelectionShell
-- Decompile time: 8.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local FFlagBuildExperienceInGameShellComposer = (require(Parent.SharedFlags)).FFlagBuildExperienceInGameShellComposer
local clientDataModelCollector = require(BuildExperience.Chat.clientDataModelCollector)
local InGameBuildShell = require(script.Parent.InGameBuildShell)
local InstanceSelectionProtocol = require(script.Parent.InstanceSelectionProtocol)

local function noop() -- Line: 19
end

local function finishWithInstance(a1)
    -- Line: 21
    -- upvalues: InstanceSelectionProtocol (val), clientDataModelCollector (val)
    -- types: a1: userdata
    InstanceSelectionProtocol.finishSelection({
        status = "selected",
        path = clientDataModelCollector.getInstancePath(a1),
        displayName = a1.Name,
        className = a1.ClassName,
    })
end

local function cancelSelection() -- Line: 30; upvalues: InstanceSelectionProtocol (val)
    InstanceSelectionProtocol.finishSelection({status = "cancelled"})
end

return function(a1)
    -- Line: 34
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), React (val), InstanceSelectionProtocol (val)
    -- upvalues: clientDataModelCollector (val), InGameBuildShell (val), noop (val), cancelSelection (val)
    -- types: a1: table
    if FFlagBuildExperienceInGameShellComposer then
        local u5 = React.useRef(nil)
        local useEffect = React.useEffect
        local v1 = {a1.itemSelected, a1.isTouchInput, a1.touchStarted, a1.touchEnded}

        useEffect(
            function()
                -- Line: 38
                -- upvalues: a1 (val), InstanceSelectionProtocol (upval), clientDataModelCollector (upval), u5 (val)
                local u0 = 0
                local u1 = {}
                u1[1] = a1.itemSelected:Connect(function(a1_2)
                    -- Line: 41
                    -- upvalues: a1 (upval), u0 (ref), InstanceSelectionProtocol (upval)
                    -- upvalues: clientDataModelCollector (upval), u5 (upval)
                    -- types: a1_2: userdata?
                    if a1.isTouchInput() and u0 ~= 0 then
                        u5.current = a1_2
                        return
                    end

                    if a1_2 ~= nil then
                        InstanceSelectionProtocol.finishSelection({
                            status = "selected",
                            path = clientDataModelCollector.getInstancePath(a1_2),
                            displayName = a1_2.Name,
                            className = a1_2.ClassName,
                        })
                    end
                end)

                if a1.touchStarted ~= nil then
                    table.insert(
                        u1,
                        (a1.touchStarted:Connect(function() -- Line: 54; upvalues: u0 (ref)
                            u0 = u0 + 1
                        end))
                    )
                end

                if a1.touchEnded ~= nil then
                    table.insert(
                        u1,
                        (a1.touchEnded:Connect(function()
                            -- Line: 62
                            -- upvalues: u0 (ref), u5 (upval), InstanceSelectionProtocol (upval)
                            -- upvalues: clientDataModelCollector (upval)
                            u0 = math.max(u0 - 1, 0)
                            local current = u5.current

                            if u0 == 0 and current ~= nil then
                                u5.current = nil
                                InstanceSelectionProtocol.finishSelection({
                                    status = "selected",
                                    path = clientDataModelCollector.getInstancePath(current),
                                    displayName = current.Name,
                                    className = current.ClassName,
                                })
                            end
                        end))
                    )
                end

                return function() -- Line: 72; upvalues: u1 (val)
                    for i, j in u1 do
                        j:Disconnect()
                    end
                end
            end,
            v1
        )

        return React.createElement(
            InGameBuildShell,
            {isSelecting = true, onActivated = noop, onSelectionCancelled = cancelSelection}
        )
    end

    local u25, u26 = React.useState(nil)
    local useEffect_2 = React.useEffect
    local v2 = {a1.itemSelected, a1.isTouchInput}

    useEffect_2(
        function()
            -- Line: 87
            -- upvalues: a1 (val), u26 (val), InstanceSelectionProtocol (upval), clientDataModelCollector (upval)
            local u5 = a1.itemSelected:Connect(function(a1_2)
                -- Line: 88
                -- upvalues: a1 (upval), u26 (upval), InstanceSelectionProtocol (upval)
                -- upvalues: clientDataModelCollector (upval)
                -- types: a1_2: userdata?
                if a1.isTouchInput() then
                    u26(a1_2)
                    return
                end

                if a1_2 ~= nil then
                    InstanceSelectionProtocol.finishSelection({
                        status = "selected",
                        path = clientDataModelCollector.getInstancePath(a1_2),
                        displayName = a1_2.Name,
                        className = a1_2.ClassName,
                    })
                end
            end)
            return function() -- Line: 96; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v2
    )

    return React.createElement(
        InGameBuildShell,
        {
            isSelecting = true,
            onActivated = noop,
            onSelectionCancelled = cancelSelection,
            onSelectionConfirmed = if u25 == nil then
                nil
            else
                function()
                    -- Line: 106
                    -- upvalues: u25 (val), InstanceSelectionProtocol (upval), clientDataModelCollector (upval)
                    InstanceSelectionProtocol.finishSelection({
                        status = "selected",
                        path = clientDataModelCollector.getInstancePath(u25),
                        displayName = u25.Name,
                        className = u25.ClassName,
                    })
                end,
        }
    )
end