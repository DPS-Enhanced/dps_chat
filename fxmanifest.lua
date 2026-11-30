fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'dps_chat'
author 'DPS Enhanced'
description 'A command box and nothing else: T opens it, type a /command, Enter runs it. No chat feed. /me, /do and /try show over heads.'
repository 'https://github.com/DPS-Enhanced/dps_chat'
version '2.1.0'
license 'GPL-3.0-or-later'

-- Takes the place of the game's own chat. Scripts that send chat messages or register
-- suggestions keep working: messages are dropped, because this is a voice server, and
-- suggestions are kept so the box can list them.
provide 'chat'

-- This resource has no page of its own. The box, the bubbles and the ring are drawn on the DPS
-- HUD's page, so the city has one screen layer fewer.

shared_script 'shared/logic.lua'
client_script 'client.lua'
server_script 'server.lua'

dependency 'dps_hud'
