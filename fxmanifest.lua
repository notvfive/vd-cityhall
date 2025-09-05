fx_version 'cerulean'
game 'gta5'

name "vd-cityhall"
description "cityhall"
author "notvfive"
version "1.0"

ui_page 'web/index.html'

shared_scripts {
	'@ox_lib/init.lua',
	'config.lua'
}

client_scripts {
	'client/cl_shared.lua',
	'client/cl_main.lua'
}

server_scripts {
	'server/sv_shared.lua',
	'server/sv_main.lua'
}

files {
	'web/index.html',
	'web/script.js',
	'web/style.css'
}

dependencies {
    'qb-core',
    'ox_lib',
    'ox_target'
}