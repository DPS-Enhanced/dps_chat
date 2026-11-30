fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'dps_chat'
author 'DPS Enhanced'
description 'A command box and nothing else: T opens it, type a /command, Enter runs it. No chat feed. /me, /do and /try show over heads.'
repository 'https://github.com/DPS-Enhanced/dps_chat'
version '2.0.0'
license 'GPL-3.0-or-later'

-- Takes the place of the game's own chat. Scripts that send chat messages or register
-- suggestions keep working: messages are dropped, because this is a voice server, and
-- suggestions are kept so the box can list them.
provide 'chat'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js',
    'html/fonts/*',
}

shared_script 'shared/logic.lua'
client_script 'client.lua'
server_script 'server.lua'
