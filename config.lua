config = {}

config.Interaction = {
    Ped = {
        usePed = true, -- If this is set to true it will spawn the ped and put the third eye onto the ped, if false it will put the third eye on the designated location,
        pedModel = "a_m_m_business_01", -- If the model cannot be loaded / spawned it will use the designated location below
        pedLocation = vector3(181.2194, -919.8883, 30.6868),
        heading = 26.9561
    },

    location = vector3(0,0,0), -- Designated location, fallback if ped spawning fails
    distance = 5
}

config.Security = {
    DistanceCheck = true,
    JobValidation = true
}

config.Jobs = {
    --[[
    [""] = {
        jobName = "", -- Job name in the framework shared jobs.lua file
        label = "", -- Display label for the job name
        grade = 0, -- Default grade you're given when you join the job
        description = "", -- Description of the job
        icon = "" -- Icon from https://fontawesome.com/
    }
    ]]

    ["police"] = {
        jobName = "police", -- Job name in the framework shared jobs.lua file
        label = "Police", -- Display label for the job name
        grade = 0, -- Default grade you're given when you join the job
        description = "Become a cop and enforce the city laws, fight crime and make the city safer.", -- Description of the job
        icon = "fa-solid fa-handcuffs" -- Icon from https://fontawesome.com/
    },

    ["unemployed"] = {
        jobName = "unemployed", -- Job name in the framework shared jobs.lua file
        label = "Junkie", -- Display label for the job name
        grade = 0, -- Default grade you're given when you join the job
        description = "Become a junkie, leech off hard working e gangsters in Australia.", -- Description of the job
        icon = "fa-solid fa-handcuffs" -- Icon from https://fontawesome.com/
    },
}