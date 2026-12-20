-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Hooks.useAbilities
-- Decompile time: 22.16 ms

local Players = game:GetService("Players")
local StarterPlayer = game:GetService("StarterPlayer")
local EngineFeature = game:GetEngineFeature("UserPlayerScriptsCCLIntegrationD")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local BindingConfigs = require(Parent.Configs.BindingConfigs)

require(Parent.Configs.ConfigTypes)

local Constants = require(Parent.Constants)
local u35 = (function() -- Line: 25; upvalues: BindingConfigs (val)
    local v1 = 0

    for i, j in BindingConfigs.Controls do
        if j.keyboardInput ~= nil
            and j.keyboardInput.group.id
                == BindingConfigs.ControlGroups.CharacterMovement.id then
            v1 = v1 + 1
        end
    end

    return v1
end)()

local function getAbilityLayoutOrder(a1) -- Line: 40; upvalues: u35 (val); types: a1: string
    if string.match(a1, "^AbilityAction%d+$") == nil then
        return nil
    end

    local v1 = tonumber((string.sub(a1, 14)))

    if v1 == nil then
        return nil
    end

    return u35 + v1
end

local function getCharacterContext(a1)
    -- Line: 53
    -- upvalues: EngineFeature (val), StarterPlayer (val)
    -- types: a1: userdata?
    local PlayerModule

    if (if not EngineFeature then a1 else StarterPlayer:FindFirstChild("PlayerModule")) == nil then
        return nil
    end

    local InputContexts = PlayerModule:FindFirstChild("InputContexts")

    if InputContexts == nil then
        return nil
    end

    local CharacterContext = InputContexts:FindFirstChild("CharacterContext")

    if CharacterContext ~= nil and CharacterContext:IsA("InputContext") then
        return CharacterContext
    end

    return nil
end

local function getKeyboardCombo(a1) -- Line: 74; types: a1: userdata
    local v1 = {}
    local PrimaryModifier = a1.PrimaryModifier
    local SecondaryModifier = a1.SecondaryModifier
    local KeyCode = a1.KeyCode

    if PrimaryModifier ~= Enum.KeyCode.None then
        table.insert(v1, PrimaryModifier)
    end

    if SecondaryModifier ~= Enum.KeyCode.None then
        table.insert(v1, SecondaryModifier)
    end

    if KeyCode ~= Enum.KeyCode.None then
        table.insert(v1, KeyCode)
    end

    if #v1 == 0 then
        return nil
    end

    return v1
end

local function getAssetAttribute(a1, a2) -- Line: 95; types: a1: userdata, a2: string
    local Attribute = a1:GetAttribute(a2)

    if type(Attribute) == "string" and Attribute ~= "" then
        return Attribute
    end

    return nil
end

local function readAction(a1)
    -- Line: 103
    -- upvalues: u35 (val), Constants (val), getKeyboardCombo (val), BindingConfigs (val)
    -- types: a1: userdata
    local KeyCode, v1, v2, v3
    local Name = a1.Name

    if string.match(Name, "^AbilityAction%d+$") ~= nil then
        v3 = tonumber((string.sub(Name, 14)))
        v1 = if v3 ~= nil then u35 + v3 else nil
    else
        v1 = nil
    end

    if v1 == nil then
        return nil
    end

    local v4 = {}
    v3 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("InputBinding") then
            KeyCode = j.KeyCode

            if KeyCode ~= nil then
                if Constants.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[KeyCode] == nil then
                    v2 = getKeyboardCombo(j)

                    if v2 ~= nil then
                        table.insert(v4, v2)
                    end
                else
                    table.insert(v3, KeyCode)
                end
            end
        end
    end

    local v5 = {label = a1.DisplayName, disabled = not a1.Enabled}
    local Attribute = a1:GetAttribute("ButtonPressedAssetId")
    v5.actionAssetId = if type(Attribute) ~= "string" then
        nil
    else
        if Attribute == "" then nil else Attribute

    if #v4 > 0 then
        v5.keyboardInput = {
            input = v4,
            group = BindingConfigs.ControlGroups.CharacterMovement,
            layoutOrder = v1,
        }
    end

    if #v3 > 0 then
        v5.gamepadInput = {input = v3}
    end

    return v5
end

local function readAbilities(a1)
    -- Line: 154
    -- upvalues: getCharacterContext (val), readAction (val)
    -- types: a1: userdata?
    local v1 = getCharacterContext(a1)

    if v1 ~= nil and v1.Enabled then
        local v2
        local v3 = {}

        for i, j in v1:GetChildren() do
            if j:IsA("InputAction") then
                v2 = readAction(j)

                if v2 ~= nil then
                    v3[j.Name] = v2
                end
            end
        end

        return v3
    end

    return nil
end

local function disconnectAll(a1) -- Line: 176; types: a1: table
    for i, j in a1 do
        j:Disconnect()
    end

    table.clear(a1)
end

return function(a1)
    -- Line: 183
    -- upvalues: Players (val), React (val), readAbilities (val), EngineFeature (val), getCharacterContext (val)
    -- upvalues: StarterPlayer (val)
    -- types: a1: userdata?
    local LocalPlayer = a1

    if not LocalPlayer then
        LocalPlayer = Players.LocalPlayer
    end

    local v1, u11 = React.useState((readAbilities(LocalPlayer)))
    local v2 = {LocalPlayer}

    React.useEffect(
        function()
            -- Line: 187
            -- upvalues: EngineFeature (upval), LocalPlayer (val), u11 (val), readAbilities (upval)
            -- upvalues: getCharacterContext (upval), StarterPlayer (upval)
            local u11_2, u12

            if not EngineFeature and LocalPlayer == nil then
                return
            end

            local u2 = {}
            local u3 = {}
            local u4 = {}
            local u5 = {}
            local u6 = {}

            local function refresh() -- Line: 198; upvalues: u11 (upval), readAbilities (upval), LocalPlayer (upval)
                u11((readAbilities(LocalPlayer)))
            end

            function u11_2()
                -- Line: 206
                -- upvalues: u6 (val), getCharacterContext (upval), LocalPlayer (upval), refresh (val), u11_2 (ref)
                -- upvalues: u11 (upval), readAbilities (upval)
                local v1 = u6

                for i, j in v1 do
                    j:Disconnect()
                end

                table.clear(v1)

                v1 = getCharacterContext(LocalPlayer)

                if v1 == nil then
                    return
                end

                for k, n in v1:GetChildren() do
                    if n:IsA("InputAction") and string.match(n.Name, "^AbilityAction%d+$") then
                        table.insert(u6, (n.Changed:Connect(refresh)))
                        table.insert(u6, ((n:GetAttributeChangedSignal("ButtonPressedAssetId")):Connect(refresh)))

                        table.insert(
                            u6,
                            (n.ChildAdded:Connect(function()
                                -- Line: 227
                                -- upvalues: u11_2 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                                u11_2()
                                u11((readAbilities(LocalPlayer)))
                            end))
                        )

                        table.insert(
                            u6,
                            (n.ChildRemoved:Connect(function()
                                -- Line: 234
                                -- upvalues: u11_2 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                                u11_2()
                                u11((readAbilities(LocalPlayer)))
                            end))
                        )

                        for m, i5 in n:GetChildren() do
                            if i5:IsA("InputBinding") then
                                table.insert(u6, (i5.Changed:Connect(refresh)))
                            end
                        end
                    end
                end
            end

            function u12()
                -- Line: 248
                -- upvalues: u4 (val), u5 (val), u6 (val), EngineFeature (upval), StarterPlayer (upval)
                -- upvalues: LocalPlayer (upval), u12 (ref), u11 (upval), readAbilities (upval)
                -- upvalues: getCharacterContext (upval), refresh (val), u11_2 (ref)
                local InputContexts
                local v1 = u4

                for i, j in v1 do
                    j:Disconnect()
                end

                table.clear(v1)

                v1 = u5

                for k, n in v1 do
                    n:Disconnect()
                end

                table.clear(v1)

                v1 = u6

                for m, i5 in v1 do
                    i5:Disconnect()
                end

                table.clear(v1)

                local PlayerModule = if not EngineFeature then
                    LocalPlayer
                else
                    StarterPlayer:FindFirstChild("PlayerModule")

                if (if not PlayerModule then nil else PlayerModule:FindFirstChild("InputContexts")) == nil then
                    return
                end

                table.insert(
                    u4,
                    (InputContexts.ChildAdded:Connect(function()
                        -- Line: 265
                        -- upvalues: u12 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        u12()
                        u11((readAbilities(LocalPlayer)))
                    end))
                )

                table.insert(
                    u4,
                    (InputContexts.ChildRemoved:Connect(function()
                        -- Line: 272
                        -- upvalues: u12 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        u12()
                        u11((readAbilities(LocalPlayer)))
                    end))
                )

                local v2 = getCharacterContext(LocalPlayer)

                if v2 == nil then
                    return
                end

                table.insert(u5, (v2.Changed:Connect(refresh)))

                table.insert(
                    u5,
                    (v2.ChildAdded:Connect(function()
                        -- Line: 286
                        -- upvalues: u11_2 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        u11_2()
                        u11((readAbilities(LocalPlayer)))
                    end))
                )

                table.insert(
                    u5,
                    (v2.ChildRemoved:Connect(function()
                        -- Line: 293
                        -- upvalues: u11_2 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        u11_2()
                        u11((readAbilities(LocalPlayer)))
                    end))
                )

                u11_2()
            end

            local function u13()
                -- Line: 301
                -- upvalues: u3 (val), u12 (ref), StarterPlayer (upval), u11 (upval), readAbilities (upval)
                -- upvalues: LocalPlayer (upval)
                local v1 = u3

                for i, j in v1 do
                    j:Disconnect()
                end

                table.clear(v1)
                u12()

                local PlayerModule = StarterPlayer:FindFirstChild("PlayerModule")

                if PlayerModule == nil then
                    return
                end

                table.insert(
                    u3,
                    (PlayerModule.ChildAdded:Connect(function(a1)
                        -- Line: 312
                        -- upvalues: u12 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        if a1.Name == "InputContexts" then
                            u12()
                            u11((readAbilities(LocalPlayer)))
                        end
                    end))
                )

                table.insert(
                    u3,
                    (PlayerModule.ChildRemoved:Connect(function(a1)
                        -- Line: 321
                        -- upvalues: u12 (upval), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        if a1.Name == "InputContexts" then
                            u12()
                            u11((readAbilities(LocalPlayer)))
                        end
                    end))
                )
            end

            if EngineFeature then
                table.insert(
                    u2,
                    (StarterPlayer.ChildAdded:Connect(function(a1)
                        -- Line: 333
                        -- upvalues: u13 (ref), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        if a1.Name == "PlayerModule" then
                            u13()
                            u11((readAbilities(LocalPlayer)))
                        end
                    end))
                )

                table.insert(
                    u2,
                    (StarterPlayer.ChildRemoved:Connect(function(a1)
                        -- Line: 342
                        -- upvalues: u13 (ref), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        if a1.Name == "PlayerModule" then
                            u13()
                            u11((readAbilities(LocalPlayer)))
                        end
                    end))
                )

                u13()
            elseif LocalPlayer ~= nil then
                table.insert(
                    u2,
                    (LocalPlayer.ChildAdded:Connect(function(a1)
                        -- Line: 353
                        -- upvalues: u12 (ref), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        if a1.Name == "InputContexts" then
                            u12()
                            u11((readAbilities(LocalPlayer)))
                        end
                    end))
                )

                table.insert(
                    u2,
                    (LocalPlayer.ChildRemoved:Connect(function(a1)
                        -- Line: 362
                        -- upvalues: u12 (ref), u11 (upval), readAbilities (upval), LocalPlayer (upval)
                        if a1.Name == "InputContexts" then
                            u12()
                            u11((readAbilities(LocalPlayer)))
                        end
                    end))
                )

                u12()
            end

            u11((readAbilities(LocalPlayer)))

            return function() -- Line: 373; upvalues: u2 (val), u3 (val), u4 (val), u5 (val), u6 (val)
                local v1 = u2

                for i, j in v1 do
                    j:Disconnect()
                end

                table.clear(v1)

                v1 = u3

                for k, n in v1 do
                    n:Disconnect()
                end

                table.clear(v1)

                v1 = u4

                for m, i5 in v1 do
                    i5:Disconnect()
                end

                table.clear(v1)

                v1 = u5

                for i6, i7 in v1 do
                    i7:Disconnect()
                end

                table.clear(v1)

                v1 = u6

                for i8, i9 in v1 do
                    i9:Disconnect()
                end

                table.clear(v1)
            end
        end,
        v2
    )

    return v1
end