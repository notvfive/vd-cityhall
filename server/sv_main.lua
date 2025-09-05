local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent("vd-cityhall:server:GetJob", function(job)
    local player = QBCore.Functions.GetPlayer(source)
    if not player then print("Failed to get the player!") return end
    
    if config.Security.DistanceCheck then 
        if not shared.IsPlayerNearCityhall(source) then
            local distance = shared.GetDistanceToCityhall(source)
            print(string.format(
                "^1Player ID: %s tried to open cityhall but was not near. Distance: %.2f units", source, distance)
            )
            return
        end
    end

    if config.Security.JobValidation then 
        if not config.Jobs[job] then
            DropPlayer(source, "Cityhall exploit detected.")
            print(string.format(
                "^1Player ID: %s tried to exploit the cityhall and give themselves Job: %s", source, tostring(job)
            ))
            return
        end
    end

    player.Functions.SetJob(config.Jobs[job].jobName, config.Jobs[job].grade)
    player.Functions.SetJobDuty(true)
    print(string.format(
        "^2Player ID: %s recieved job %s with grade %s.", source, config.Jobs[job].jobName, config.Jobs[job].grade
    ))
end)