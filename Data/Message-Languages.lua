local _, ns = ...
local Data = ns.Data

--------------------------------------------------------------------------------
-- Message Languages
--------------------------------------------------------------------------------

--[[
    The languages whispers go out in (the "Send Messages In" dropdown): what
    other players read, not the player's UI. AceLocale loads only the client's
    own Locales file, so every editable whisper's default text lives here,
    where every language loads: an English client whispering in German still
    needs the German default.

    One row per supported locale, in the master list's order (which is also
    the dropdown's): the client locale code, the language's name in that
    language (so a player finds their own in any client, and it needs no
    translation), then the default text of each editable whisper:
      buffAsk             Buff Duty's whispered ask for a missing raid buff
      buffAskTarget       Buff Duty's ask to your target for buffs of theirs you're missing
      rankWatchTip        Rank Watch's low-rank tip to the caster
      rankWatchTipPet     the same tip to a hunter whose pet cast it
      rankWatchTipDemon   the same tip to a warlock whose demon cast it
      rankWatchOptOut     the opt-out offer, with a player's second tip in a session
      rankWatchOptOutDone the reply to a group member who whispered "Opt Out"
    and two forms of the ask that only the default uses, so a player who
    never edits it gets the same grammar as the ask said to the group:
      buffAskOne          one player missing the buff
      buffAskCount        more players missing it than the ask names
    and the Party Buffs ask said to the group, which no player edits, so it
    goes out in the same language as the whispers:
      partyAskOne         one player missing the buff
      partyAskNames       two to five players, named
      partyAskCount       more players missing it than the ask names
    and the words that join the names and spells in those messages, and count
    the players when there are too many to name:
      listSeparator       between names before the last
      listPair            two names ("Gogo and Bob")
      listLast            the rest before the last name ("Gogo, Bob, and Ann")
      listOrPair          two spells as a choice ("Mark or Thorns")
      listOrLast          the rest before the last spell, as a choice
      askPeople           how many players ("5 people")

    TRANSLATORS: keep %s and %d, and {names}, {spell}, {count}, {level}, {pet},
    {name} and {spells}, exactly as written; Good to Go swaps in the missing
    players' names (or how many), the buff or spell, the count, the level, the
    pet, the whispered player's name and the buffs asked for. Keep "Opt Out"
    in English in every language: it is the words a player whispers back, and
    Good to Go listens for exactly those.
]]
Data.MESSAGE_LANGUAGES = {
	{
		locale = "enUS",
		name = "English",
		buffAsk = "Could you give {names} {spell}, please?",
		buffAskOne = "Could you give {names} {spell}, please?",
		buffAskCount = "Could you give {count} people {spell}, please?",
		partyAskOne = "Could someone give {names} {spell}, please?",
		partyAskNames = "Could someone give {names} {spell}, please?",
		partyAskCount = "Could someone give {count} people {spell}, please?",
		buffAskTarget = "Hey Mate, any chance I could snag a {spells}? Pretty please?",
		rankWatchTip = "FYI, no biggie, but you used {spell}. There's a newer rank at level {level}. Update your action bars or visit your trainer and you'll be Good to Go.",
		rankWatchTipPet = "FYI, no biggie, but your pet {pet} used {spell}. There's a newer rank at pet level {level}. Teach it with Beast Training and you'll be Good to Go.",
		rankWatchTipDemon = "FYI, no biggie, but your {pet} used {spell}. There's a newer rank at level {level}. Grab its grimoire from a demon trainer and you'll be Good to Go.",
		rankWatchOptOut = 'Not your thing? Reply "Opt Out" and I\'ll stop sending these.',
		rankWatchOptOutDone = "Heard, I won't message you about this again!",
		listSeparator = ", ",
		listPair = "%s and %s",
		listLast = "%s, and %s",
		listOrPair = "%s or %s",
		listOrLast = "%s, or %s",
		askPeople = "%d people",
	},
	{
		locale = "deDE",
		name = "Deutsch",
		buffAsk = "Könntest du bitte {names} {spell} geben?",
		buffAskOne = "Könntest du bitte {names} {spell} geben?",
		buffAskCount = "Könntest du bitte {count} Spielern {spell} geben?",
		partyAskOne = "Könnte bitte jemand {names} {spell} geben?",
		partyAskNames = "Könnte bitte jemand {names} {spell} geben?",
		partyAskCount = "Könnte bitte jemand {count} Spielern {spell} geben?",
		buffAskTarget = "Hey, könnte ich mir vielleicht {spells} schnappen? Bitte bitte?",
		rankWatchTip = "Nur als Info, nichts Wildes, aber du hast {spell} benutzt. Ab Stufe {level} gibt es einen neueren Rang. Aktualisiere deine Aktionsleisten oder besuch deinen Lehrer, und du bist Good to Go.",
		rankWatchTipPet = "Nur als Info, nichts Wildes, aber dein Begleiter {pet} hat {spell} benutzt. Ab Begleiterstufe {level} gibt es einen neueren Rang. Per Wildtierausbildung beibringen, und du bist Good to Go.",
		rankWatchTipDemon = "Nur als Info, nichts Wildes, aber dein Dämon {pet} hat {spell} benutzt. Ab Stufe {level} gibt es einen neueren Rang. Hol dir das Grimoire beim Dämonenausbilder, und du bist Good to Go.",
		rankWatchOptOut = 'Nicht dein Ding? Antworte mit "Opt Out", dann schicke ich dir keine mehr.',
		rankWatchOptOutDone = "Verstanden, ich schreibe dich deswegen nicht mehr an!",
		listSeparator = ", ",
		listPair = "%s und %s",
		listLast = "%s und %s",
		listOrPair = "%s oder %s",
		listOrLast = "%s oder %s",
		askPeople = "%d Spieler",
	},
	{
		locale = "esES",
		name = "Español (EU)",
		buffAsk = "¿Podrías darles a {names} {spell}, por favor?",
		buffAskOne = "¿Podrías darle a {names} {spell}, por favor?",
		buffAskCount = "¿Podrías darles a {count} personas {spell}, por favor?",
		partyAskOne = "¿Alguien podría darle a {names} {spell}, por favor?",
		partyAskNames = "¿Alguien podría darles a {names} {spell}, por favor?",
		partyAskCount = "¿Alguien podría darles a {count} personas {spell}, por favor?",
		buffAskTarget = "¡Hola! ¿Me podrías echar {spells}? ¿Porfa, porfa?",
		rankWatchTip = "Por cierto, nada grave, pero has usado {spell}. Hay un rango más alto desde el nivel {level}. Actualiza tus barras de acción o visita a tu instructor y estarás Good to Go.",
		rankWatchTipPet = "Por cierto, nada grave, pero tu mascota {pet} ha usado {spell}. Hay un rango más alto desde el nivel de mascota {level}. Enséñaselo con Adiestrar bestia y estarás Good to Go.",
		rankWatchTipDemon = "Por cierto, nada grave, pero tu {pet} ha usado {spell}. Hay un rango más alto desde el nivel {level}. Hazte con su grimorio en un instructor de demonios y estarás Good to Go.",
		rankWatchOptOut = '¿No te interesa? Responde "Opt Out" y dejaré de enviártelos.',
		rankWatchOptOutDone = "Entendido, ¡no volveré a escribirte sobre esto!",
		listSeparator = ", ",
		listPair = "%s y %s",
		listLast = "%s y %s",
		listOrPair = "%s o %s",
		listOrLast = "%s o %s",
		askPeople = "%d personas",
	},
	{
		locale = "esMX",
		name = "Español (AL)",
		buffAsk = "¿Podrías darles a {names} {spell}, por favor?",
		buffAskOne = "¿Podrías darle a {names} {spell}, por favor?",
		buffAskCount = "¿Podrías darles a {count} personas {spell}, por favor?",
		partyAskOne = "¿Alguien podría darle a {names} {spell}, por favor?",
		partyAskNames = "¿Alguien podría darles a {names} {spell}, por favor?",
		partyAskCount = "¿Alguien podría darles a {count} personas {spell}, por favor?",
		buffAskTarget = "¡Hola! ¿Me podrías echar {spells}? ¿Porfa, porfa?",
		rankWatchTip = "Oye, no pasa nada, pero usaste {spell}. Hay un rango más alto desde el nivel {level}. Actualiza tus barras de acción o visita a tu instructor y estarás Good to Go.",
		rankWatchTipPet = "Oye, no pasa nada, pero tu mascota {pet} usó {spell}. Hay un rango más alto desde el nivel de mascota {level}. Enséñaselo con Adiestramiento de bestias y estarás Good to Go.",
		rankWatchTipDemon = "Oye, no pasa nada, pero tu {pet} usó {spell}. Hay un rango más alto desde el nivel {level}. Consigue su grimorio con un instructor de demonios y estarás Good to Go.",
		rankWatchOptOut = '¿No te late? Responde "Opt Out" y ya no te los mando.',
		rankWatchOptOutDone = "Entendido, ¡ya no te voy a escribir sobre esto!",
		listSeparator = ", ",
		listPair = "%s y %s",
		listLast = "%s y %s",
		listOrPair = "%s o %s",
		listOrLast = "%s o %s",
		askPeople = "%d personas",
	},
	{
		locale = "frFR",
		name = "Français",
		buffAsk = "Tu pourrais donner à {names} {spell}, s'il te plaît ?",
		buffAskOne = "Tu pourrais donner à {names} {spell}, s'il te plaît ?",
		buffAskCount = "Tu pourrais donner à {count} joueurs {spell}, s'il te plaît ?",
		partyAskOne = "Quelqu'un pourrait-il donner à {names} {spell}, s'il vous plaît ?",
		partyAskNames = "Quelqu'un pourrait-il donner à {names} {spell}, s'il vous plaît ?",
		partyAskCount = "Quelqu'un pourrait-il donner à {count} joueurs {spell}, s'il vous plaît ?",
		buffAskTarget = "Salut ! Tu pourrais me filer {spells} ? S'il te plaît ?",
		rankWatchTip = "Pour info, rien de grave, mais tu as utilisé {spell}. Il y a un rang supérieur dès le niveau {level}. Mets à jour tes barres ou passe voir ton maître, et tu seras Good to Go.",
		rankWatchTipPet = "Pour info, rien de grave, mais ton familier {pet} a utilisé {spell}. Il y a un rang supérieur dès son niveau {level}. Enseigne-le-lui avec Dressage des bêtes et tu seras Good to Go.",
		rankWatchTipDemon = "Pour info, rien de grave, mais ton démon ({pet}) a utilisé {spell}. Il y a un rang supérieur dès le niveau {level}. Prends son grimoire chez un maître des démons et tu seras Good to Go.",
		rankWatchOptOut = 'Pas ton truc ? Réponds "Opt Out" et je n\'en enverrai plus.',
		rankWatchOptOutDone = "Compris, je ne t'écrirai plus à ce sujet !",
		listSeparator = ", ",
		listPair = "%s et %s",
		listLast = "%s et %s",
		listOrPair = "%s ou %s",
		listOrLast = "%s ou %s",
		askPeople = "%d joueurs",
	},
	{
		locale = "itIT",
		name = "Italiano",
		buffAsk = "Potresti dare a {names} {spell}, per favore?",
		buffAskOne = "Potresti dare a {names} {spell}, per favore?",
		buffAskCount = "Potresti dare a {count} giocatori {spell}, per favore?",
		partyAskOne = "Qualcuno potrebbe dare a {names} {spell}, per favore?",
		partyAskNames = "Qualcuno potrebbe dare a {names} {spell}, per favore?",
		partyAskCount = "Qualcuno potrebbe dare a {count} giocatori {spell}, per favore?",
		buffAskTarget = "Ciao! Per caso mi passeresti {spells}? Per favore?",
		rankWatchTip = "Ehi, niente di grave, ma hai usato {spell}. C'è un grado più alto al livello {level}. Aggiorna le barre delle azioni o passa dal tuo istruttore e sarai Good to Go.",
		rankWatchTipPet = "Ehi, niente di grave, ma il tuo famiglio {pet} ha usato {spell}. C'è un grado più alto al livello {level} del famiglio. Insegnaglielo con Addestramento bestie e sarai Good to Go.",
		rankWatchTipDemon = "Ehi, niente di grave, ma il tuo demone {pet} ha usato {spell}. C'è un grado più alto al livello {level}. Prendi il suo grimorio da un istruttore di demoni e sarai Good to Go.",
		rankWatchOptOut = 'Non fa per te? Rispondi "Opt Out" e smetterò di mandarteli.',
		rankWatchOptOutDone = "Ricevuto, non ti scriverò più per questo!",
		listSeparator = ", ",
		listPair = "%s e %s",
		listLast = "%s e %s",
		listOrPair = "%s o %s",
		listOrLast = "%s o %s",
		askPeople = "%d giocatori",
	},
	{
		locale = "koKR",
		name = "한국어",
		buffAsk = "{names} 님에게 {spell} 버프를 걸어 주실 수 있나요?",
		buffAskOne = "{names} 님에게 {spell} 버프를 걸어 주실 수 있나요?",
		buffAskCount = "{count}명에게 {spell} 버프를 걸어 주실 수 있나요?",
		partyAskOne = "{names} 님에게 {spell} 버프를 걸어 주실 분 있나요?",
		partyAskNames = "{names} 님에게 {spell} 버프를 걸어 주실 분 있나요?",
		partyAskCount = "{count}명에게 {spell} 버프를 걸어 주실 분 있나요?",
		buffAskTarget = "안녕하세요! 혹시 {spells} 하나 받을 수 있을까요? 제발요?",
		rankWatchTip = "참고로 {spell}을(를) 쓰셨는데, {level}레벨부터 상위 레벨이 있어요. 단축바를 바꾸시거나 상급자에게 들르시면 바로 Good to Go!",
		rankWatchTipPet = "참고로 소환수 {pet}이(가) {spell}을(를) 썼는데, 소환수 {level}레벨부터 상위 레벨이 있어요. 야수 조련으로 가르쳐 주시면 바로 Good to Go!",
		rankWatchTipDemon = "참고로 소환하신 {pet}이(가) {spell}을(를) 썼는데, {level}레벨부터 상위 레벨이 있어요. 악마 조련사에게서 마법서를 구하시면 바로 Good to Go!",
		rankWatchOptOut = '이런 팁이 필요 없으신가요? "Opt Out"이라고 답장하시면 더는 보내지 않을게요.',
		rankWatchOptOutDone = "알겠어요, 이 일로 다시 연락하지 않을게요!",
		listSeparator = ", ",
		listPair = "%s, %s",
		listLast = "%s, %s",
		listOrPair = "%s 또는 %s",
		listOrLast = "%s 또는 %s",
		askPeople = "%d명",
	},
	{
		locale = "ptBR",
		name = "Português (BR)",
		buffAsk = "Pode ajudar {names} com {spell}, por favor?",
		buffAskOne = "Pode ajudar {names} com {spell}, por favor?",
		buffAskCount = "Pode ajudar {count} pessoas com {spell}, por favor?",
		partyAskOne = "Alguém pode ajudar {names} com {spell}, por favor?",
		partyAskNames = "Alguém pode ajudar {names} com {spell}, por favor?",
		partyAskCount = "Alguém pode ajudar {count} pessoas com {spell}, por favor?",
		buffAskTarget = "Opa, rola um {spells}? Por favorzinho?",
		rankWatchTip = "Só um toque, nada demais, mas você usou {spell}. Tem um grau mais novo no nível {level}. Atualize suas barras de ação ou visite seu instrutor e você vai estar Good to Go.",
		rankWatchTipPet = "Só um toque, nada demais, mas seu ajudante {pet} usou {spell}. Tem um grau mais novo no nível {level} do ajudante. Ensine com Treinamento de Feras e você vai estar Good to Go.",
		rankWatchTipDemon = "Só um toque, nada demais, mas seu {pet} usou {spell}. Tem um grau mais novo no nível {level}. Pegue o grimório com um instrutor de demônios e você vai estar Good to Go.",
		rankWatchOptOut = 'Não é a sua? Responda "Opt Out" e eu paro de mandar.',
		rankWatchOptOutDone = "Entendido, não vou mais te mandar mensagem sobre isso!",
		listSeparator = ", ",
		listPair = "%s e %s",
		listLast = "%s e %s",
		listOrPair = "%s ou %s",
		listOrLast = "%s ou %s",
		askPeople = "%d pessoas",
	},
	{
		locale = "ruRU",
		name = "Русский",
		buffAsk = "Можешь наложить {spell} на {names}, пожалуйста?",
		buffAskOne = "Можешь наложить {spell} на {names}, пожалуйста?",
		buffAskCount = "{count} чел. без {spell}. Поможешь, пожалуйста?",
		partyAskOne = "Кто-нибудь может наложить {spell} на {names}, пожалуйста?",
		partyAskNames = "Кто-нибудь может наложить {spell} на {names}, пожалуйста?",
		partyAskCount = "{count} чел. без {spell}. Кто-нибудь поможет, пожалуйста?",
		buffAskTarget = "Привет! Не подкинешь {spells}? Ну пожалуйста?",
		rankWatchTip = "Вы применили {spell}, а с {level} ур. есть ранг выше. Обновите панели или зайдите к учителю, и будете Good to Go.",
		rankWatchTipPet = "Ваш питомец {pet} применил {spell}, а с {level} ур. есть ранг выше. Обучите его, и будете Good to Go.",
		rankWatchTipDemon = "Ваш {pet} применил {spell}, а с {level} ур. есть ранг выше. Купите гримуар у учителя демонов, и будете Good to Go.",
		rankWatchOptOut = 'Не нужно? Ответьте "Opt Out", и я перестану их присылать.',
		rankWatchOptOutDone = "Принято, больше не буду писать вам об этом!",
		listSeparator = ", ",
		listPair = "%s и %s",
		listLast = "%s и %s",
		listOrPair = "%s или %s",
		listOrLast = "%s или %s",
		askPeople = "%d чел.",
	},
	{
		locale = "zhCN",
		name = "简体中文",
		buffAsk = "能麻烦你给{names}加个{spell}吗？",
		buffAskOne = "能麻烦你给{names}加个{spell}吗？",
		buffAskCount = "能麻烦你给{count}名玩家加个{spell}吗？",
		partyAskOne = "麻烦谁能给{names}加个{spell}吗？",
		partyAskNames = "麻烦谁能给{names}加个{spell}吗？",
		partyAskCount = "麻烦谁能给{count}名玩家加个{spell}吗？",
		buffAskTarget = "你好！能给我加个{spells}吗？拜托啦？",
		rankWatchTip = "友情提示，没啥大不了的，你刚才用的是{spell}，{level}级就有更新的等级了。更新一下动作条或者去找训练师，马上就 Good to Go。",
		rankWatchTipPet = "友情提示，没啥大不了的，你的宠物{pet}刚才用的是{spell}，宠物{level}级就有更新的等级了。用训练野兽教给它，马上就 Good to Go。",
		rankWatchTipDemon = "友情提示，没啥大不了的，你的{pet}刚才用的是{spell}，{level}级就有更新的等级了。去恶魔训练师那里买本魔典，马上就 Good to Go。",
		rankWatchOptOut = '不需要这些提示？回复 "Opt Out"，我就不再发了。',
		rankWatchOptOutDone = "收到，我不会再为这事给你发消息了！",
		listSeparator = "、",
		listPair = "%s和%s",
		listLast = "%s和%s",
		listOrPair = "%s或%s",
		listOrLast = "%s或%s",
		askPeople = "%d 名玩家",
	},
	{
		locale = "zhTW",
		name = "繁體中文",
		buffAsk = "能麻煩你幫{names}加個{spell}嗎？",
		buffAskOne = "能麻煩你幫{names}加個{spell}嗎？",
		buffAskCount = "能麻煩你幫{count}名玩家加個{spell}嗎？",
		partyAskOne = "麻煩誰能幫{names}加個{spell}嗎？",
		partyAskNames = "麻煩誰能幫{names}加個{spell}嗎？",
		partyAskCount = "麻煩誰能幫{count}名玩家加個{spell}嗎？",
		buffAskTarget = "你好！能幫我加個{spells}嗎？拜託啦？",
		rankWatchTip = "小提醒，沒什麼大不了的，你剛剛用的是{spell}，{level}級就有更新的等級了。更新一下快捷列或去找訓練師，馬上就 Good to Go。",
		rankWatchTipPet = "小提醒，沒什麼大不了的，你的寵物{pet}剛剛用的是{spell}，寵物{level}級就有更新的等級了。用訓練野獸教牠，馬上就 Good to Go。",
		rankWatchTipDemon = "小提醒，沒什麼大不了的，你的{pet}剛剛用的是{spell}，{level}級就有更新的等級了。去惡魔訓練師那裡買本魔典，馬上就 Good to Go。",
		rankWatchOptOut = '不需要這些提示？回覆 "Opt Out"，我就不再傳了。',
		rankWatchOptOutDone = "收到，我不會再為這件事傳訊息給你了！",
		listSeparator = "、",
		listPair = "%s和%s",
		listLast = "%s和%s",
		listOrPair = "%s或%s",
		listOrLast = "%s或%s",
		askPeople = "%d 名玩家",
	},
}

-- English unless the player picks another, whatever the client's own language.
Data.DEFAULT_MESSAGE_LANGUAGE = "enUS"

--[[
    Where each editable whisper keeps the player's own text, by its field in
    Data.MESSAGE_LANGUAGES: the ns.db.global table and the key in it. A key
    left unset means the whisper goes out in the chosen language's default;
    an empty string sends nothing.
]]
Data.EDITABLE_MESSAGES = {
	buffAsk = { scope = "buffWindow", key = "askMessage" },
	buffAskTarget = { scope = "buffWindow", key = "askTargetMessage" },
	rankWatchTip = { scope = "rankWatch", key = "tipMessage" },
	rankWatchTipPet = { scope = "rankWatch", key = "tipMessagePet" },
	rankWatchTipDemon = { scope = "rankWatch", key = "tipMessageDemon" },
	rankWatchOptOut = { scope = "rankWatch", key = "optOutMessage" },
	rankWatchOptOutDone = { scope = "rankWatch", key = "optOutDoneMessage" },
}

local languageByLocale = {}
for _, language in ipairs(Data.MESSAGE_LANGUAGES) do
	languageByLocale[language.locale] = language
end

-- The row for a locale code, or nil when Good to Go has no whispers in it (enGB, for one).
function ns.GetMessageLanguageInfo(locale)
	return locale and languageByLocale[locale] or nil
end

-- A saved code no longer listed reads as the default, so a whisper never goes out with no text.
function ns.GetMessageLanguage()
	local saved = ns.db and ns.db.global.messageLanguage
	if languageByLocale[saved] then
		return saved
	end
	return Data.DEFAULT_MESSAGE_LANGUAGE
end

-- A language not listed, or a row missing the field, reads as the default language's text.
function ns.GetDefaultMessage(field, locale)
	local fallback = languageByLocale[Data.DEFAULT_MESSAGE_LANGUAGE]
	local language = languageByLocale[locale or ns.GetMessageLanguage()] or fallback
	return language[field] or fallback[field]
end

local function MessageSettings(field)
	local message = Data.EDITABLE_MESSAGES[field]
	return ns.db and ns.db.global[message.scope], message.key
end

function ns.GetMessageText(field)
	local settings, key = MessageSettings(field)
	local saved = settings and settings[key]
	if saved == nil then
		return ns.GetDefaultMessage(field)
	end
	return saved
end

-- Nil or the language's default clears the key so it follows the language; an empty string is kept and sends nothing.
function ns.SetMessageText(field, text)
	local settings, key = MessageSettings(field)
	if not settings then
		return
	end
	if text ~= nil then
		text = text:match("^%s*(.-)%s*$")
	end
	if text == ns.GetDefaultMessage(field) then
		text = nil
	end
	settings[key] = text
end

-- A whisper still holding the old language's default follows to the new one; the player's own text is never replaced.
function ns.SetMessageLanguage(locale)
	if not ns.db or not languageByLocale[locale] then
		return
	end
	local current = ns.GetMessageLanguage()
	for field in pairs(Data.EDITABLE_MESSAGES) do
		local settings, key = MessageSettings(field)
		if settings and settings[key] == ns.GetDefaultMessage(field, current) then
			settings[key] = nil
		end
	end
	ns.db.global.messageLanguage = locale
end
