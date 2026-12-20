-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contracts.Squads.InExperienceSquadContract
-- Decompile time: 3.99 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SocialExperiments = require(Parent.SocialExperiments)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local Enums = require(Parent.SquadsCore.Enums)
local SetSquadPrompt = require(Parent.SquadsCore.Actions).SetSquadPrompt
local CloseSquadPrompt = (require(Parent.SquadsCore.Actions)).CloseSquadPrompt
local SquadRootViewType = Enums.SquadRootViewType
local makeSquadContract = SquadExternalContractProvider.makeSquadContract
local InExperienceAppChatModal = require(AppChat.App.InExperienceAppChatModal)
local SquadCoordinationExperienceJoinExperimentation = SocialExperiments.SquadCoordinationExperienceJoinExperimentation

return (makeSquadContract(
    Cryo.Dictionary.union(
        require(script.Parent.SquadContract),
        {
            setSquadPrompt = function(a1, a2) -- Line: 22; upvalues: SetSquadPrompt (val)
                a1:dispatch((SetSquadPrompt(a2)))
            end,
            closeSquadPrompt = CloseSquadPrompt,
            useSquadRootView = function()
                -- Line: 26
                -- upvalues: React (val), SquadCoordinationExperienceJoinExperimentation (val)
                -- upvalues: InExperienceAppChatModal (val), SquadRootViewType (val)
                local v1, u17 = React.useState(if not SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled then SquadRootViewType.None else if not InExperienceAppChatModal.default:getVisible() then SquadRootViewType.None else SquadRootViewType.InExperienceAppChatModal)
                React.useEffect(
                    function()
                        -- Line: 33
                        -- upvalues: InExperienceAppChatModal (upval), u17 (val), SquadRootViewType (upval)
                        local u7 = InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(a1)
                            -- Line: 34
                            -- upvalues: u17 (upval), SquadRootViewType (upval)
                            if a1 then
                                u17(SquadRootViewType.InExperienceAppChatModal)
                                return
                            end

                            u17(SquadRootViewType.None)
                        end)
                        return function() -- Line: 42; upvalues: u7 (val)
                            if u7 then
                                u7:Disconnect()
                            end
                        end
                    end,
                    {}
                )

                return v1
            end,
        }
    )
))