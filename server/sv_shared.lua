local QBCore = exports['qb-core']:GetCoreObject()

shared = {}

--- Get the distance from player to city hall
--- @param source number The source of the player
--- @return number distance Returns the distance in units
function shared.GetDistanceToCityhall(source)
    local Player = QBCore.Functions.GetPlayer(source)
    if not Player then return -1 end
    
    local playerCoords = GetEntityCoords(GetPlayerPed(source))
    local cityhallCoords = config.Interaction.Ped.usePed and config.Interaction.Ped.pedLocation or config.Interaction.location
    
    return #(playerCoords - cityhallCoords)
end

--- Is the player near the cityhall
--- @param source number The source of the player
--- @return boolean isNear Returns true if near, false if they're not near
function shared.IsPlayerNearCityhall(source)
    local distance = shared.GetDistanceToCityhall(source)
    if distance == -1 then return false end
    
    local maxDistance = config.Interaction.distance or 5.0
    return distance <= maxDistance
end