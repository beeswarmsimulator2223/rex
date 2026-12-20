-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Hooks.useSubtreeSelection
-- Decompile time: 6.28 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

local function getSelectedGuiObject() -- Line: 9; upvalues: GuiService (val)
    local success, err = pcall(function() -- Line: 10; upvalues: GuiService (upval)
        return GuiService.SelectedCoreObject
    end)

    if success and err ~= nil then
        return err
    end

    return GuiService.SelectedObject
end

local function getSelectionScope(a1, a2) -- Line: 19; types: a1: userdata, a2: userdata?
    if a2 ~= nil and a2:IsDescendantOf(game) then
        if a2 == a1 then
            return "self"
        end

        if a2:IsDescendantOf(a1) then
            return "descendant"
        end

        return "none"
    end

    return "none"
end

return function() -- Line: 32; upvalues: React (val), Signals (val), GuiService (val)
    local none_2, none = React.useState("none")
    local u9 = React.useMemo(
        function() -- Line: 35; upvalues: Signals (upval)
            local v1, u4 = Signals.createSignal(nil)
            return {
                get = v1,
                set = function(a1) -- Line: 37; upvalues: u4 (val); types: a1: userdata?
                    u4(a1)
                end,
            }
        end,
        {}
    )
    local v1 = {u9}

    React.useEffect(
        function() -- Line: 46; upvalues: Signals (upval), u9 (val), none (val), GuiService (upval)
            local u0 = nil
            local u1 = nil

            local function disconnectAncestry() -- Line: 50; upvalues: u1 (ref)
                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end
            end

            local function disconnectAll() -- Line: 57; upvalues: u1 (ref), u0 (ref)
                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end

                if u0 then
                    u0:Disconnect()

                    u0 = nil
                end
            end

            local u7 = Signals.createEffect(function(a1)
                -- Line: 65
                -- upvalues: u1 (ref), u0 (ref), u9 (upval), none (upval), GuiService (upval)
                local syncSelectionScope, v1

                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end

                if u0 then
                    u0:Disconnect()

                    u0 = nil
                end

                local u18 = u9.get(a1)

                if not u18 then
                    none("none")
                    return
                end

                function syncSelectionScope()
                    -- Line: 73
                    -- upvalues: u1 (upval), GuiService (upval), u18 (val), syncSelectionScope (val), none (upval)
                    local v1

                    if u1 then
                        u1:Disconnect()

                        u1 = nil
                    end

                    local success, err = pcall(function() -- Line: 10; upvalues: GuiService (upval)
                        return GuiService.SelectedCoreObject
                    end)
                    local SelectedObject = if not success then
                        GuiService.SelectedObject
                    else
                        if err == nil then GuiService.SelectedObject else err

                    if (if SelectedObject == nil then
                            "none"
                        else
                            if SelectedObject:IsDescendantOf(game) then
                                if SelectedObject ~= u18 then
                                    if not SelectedObject:IsDescendantOf(u18) then "none" else "descendant"
                                else
                                    "self"
                            else
                                "none")
                            ~= "none"
                        and SelectedObject ~= nil then
                        u1 = SelectedObject.AncestryChanged:Connect(syncSelectionScope)
                    end

                    none(v1)
                end

                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end

                local success, err = pcall(function() -- Line: 10; upvalues: GuiService (upval)
                    return GuiService.SelectedCoreObject
                end)
                local SelectedObject = if not success then
                    GuiService.SelectedObject
                else
                    if err == nil then GuiService.SelectedObject else err

                if (if SelectedObject == nil then
                        "none"
                    else
                        if SelectedObject:IsDescendantOf(game) then
                            if SelectedObject ~= u18 then
                                if not SelectedObject:IsDescendantOf(u18) then "none" else "descendant"
                            else
                                "self"
                        else
                            "none")
                        ~= "none"
                    and SelectedObject ~= nil then
                    u1 = SelectedObject.AncestryChanged:Connect(syncSelectionScope)
                end

                none(v1)

                u0 = u18.SelectionChanged:Connect(syncSelectionScope)
            end)

            return function() -- Line: 87; upvalues: u7 (val), u1 (ref), u0 (ref)
                u7()

                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end

                if u0 then
                    u0:Disconnect()

                    u0 = nil
                end
            end
        end,
        v1
    )

    return none_2, u9.set
end