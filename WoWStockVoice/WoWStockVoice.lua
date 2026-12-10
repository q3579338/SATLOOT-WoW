local _, ns = ...
-- Report the Lua build actually running, even if /reload kept an older TOC.
local version = "1.10.2"
-- Keep translations in an existing TOC entry so upgrades work on /reload.
local I={options={"zhCN","zhTW","enUS","deDE","frFR","esES","ptBR","itIT","ruRU","koKR"},
  native={"简体中文","繁體中文","English","Deutsch","Français","Español","Português","Italiano","Русский","한국어"},
  alias={auto="auto",default="auto",cn="zhCN",zh="zhCN",tw="zhTW",en="enUS",engb="enUS",
    esmx="esES",ptpt="ptBR",kr="koKR",pt="ptBR"}, bindings={}, toTrad={}, toSimp={}}
for i,code in ipairs(I.options) do
  I.alias[code:lower()]=code
  if i>2 then I.alias[code:sub(1,2)]=code end
end
function I.mapChars(a,b)
  for i=1,#a,3 do
    local s,t=a:sub(i,i+2),b:sub(i,i+2)
    I.toTrad[s],I.toSimp[t]=t,s
  end
  I.toSimp["台"]="台"
end
-- BEGIN generated SATLOOT locales
-- zhTW, enUS, deDE, frFR, esES, ptBR, itIT, ruRU, koKR
I.words = {
  ["本次仍使用原有缓存，下次启动游戏识别按需模块。"]={"本次仍使用原有快取，下次啟動游戲識別按需模組。","Cached quotes only. Restart WoW to load data modules.","Nur Cache. WoW für Datenmodule neu starten.","Cache seul. Relancez le jeu pour les modules.","Solo caché. Reinicia WoW para cargar los módulos.","Só cache. Reinicie o jogo para carregar os módulos.","Solo cache. Riavvia WoW per i moduli.","Только кэш. Перезапустите игру для загрузки модулей.","저장된 시세만 표시합니다. 모듈을 쓰려면 게임을 재시작하세요."},
  ["[SATLOOT行情]"]={"[SATLOOT行情]","[SATLOOT]","[SATLOOT]","[SATLOOT]","[SATLOOT]","[SATLOOT]","[SATLOOT]","[SATLOOT]","[SATLOOT]"},
  ["暴风城商会"]={"暴風城商會","Stormwind Trade","Sturmwind Handel","Négoce de Hurlevent","Comercio de Ventormenta","Comércio de Ventobravo","Commercio di Roccavento","Торговля Штормграда","스톰윈드 상회"},
  ["奥格瑞玛重工"]={"奧格瑪重工","Orgrimmar Works","Orgrimmar Werke","Forges d’Orgrimmar","Forjas de Orgrimmar","Forjas de Orgrimmar","Fucine di Orgrimmar","Заводы Оргриммара","오그리마 중공업"},
  ["铁炉堡矿业"]={"鐵爐堡礦業","Ironforge Mining","Eisenschmiede Erz","Mines de Forgefer","Minas de Forjaz","Minas de Altaforja","Miniere di Forgiardente","Рудники Стальгорна","아이언포지 광업"},
  ["达纳苏斯林业"]={"達納蘇斯林業","Darnassus Timber","Darnassus Holz","Bois de Darnassus","Madera de Darnassus","Madeira de Darnassus","Legname di Darnassus","Лес Дарнаса","다르나서스 임업"},
  ["幽暗城药业"]={"幽暗城藥業","Undercity Pharma","Unterstadt Pharma","Apothicaires","Farmacia de Entrañas","Botica da Cidade Baixa","Speziali di Sepulcra","Аптеки Подгорода","언더시티 제약"},
  ["雷霆崖牧业"]={"雷霆崖牧業","Thunder Bluff Herds","Donnerfels Weiden","Élevage des Pitons","Ganado de Cima del Trueno","Gado do Penhasco","Mandrie di Picco del Tuono","Стада Громового Утёса","썬더 블러프 목축"},
  ["热砂财团"]={"熱砂企業","Steamwheedle","Dampfdruck","Gentepression","Bonvapor","Bondebico","Spargifumo","Хитрая Шестерёнка","스팀휘들"},
  ["黑水海运"]={"黑水海運","Blackwater Lines","Schwarzmeer","Flotte des Flots noirs","Flota Aguasnegras","Frota Aguanegra","Flotta Acquanera","Флот Чёрной Воды","검은바다 해운"},
  ["肯瑞托"]={"祈倫托","Kirin Tor","Kirin Tor","Kirin Tor","Kirin Tor","Kirin Tor","Kirin Tor","Kirin Tor","Kirin Tor"},
  ["银色黎明"]={"銀色黎明","Argent Dawn","Argentumdämmerung","Aube d’argent","Alba Argenta","Aurora Argêntea","Alba d’Argento","Серебряный Рассвет","은빛 여명회"},
  ["每日定价"]={"每日定價","Daily fix","Tageskurs","Cours du jour","Precio diario","Cotação diária","Prezzo del giorno","Курс дня","일일 기준가"},
  ["上期定价（停用）"]={"上期定價（停用）","Expired fix","Kurs abgelaufen","Cours expiré","Precio vencido","Cotação vencida","Prezzo scaduto","Курс устарел","이전 가격 만료"},
  ["收盘后报价"]={"收盤后報價","After close","Nach Schluss","Après clôture","Tras el cierre","Após o fechamento","Dopo la chiusura","После закрытия","마감 후"},
  ["行情"]={"行情","Quote","Kurs","Cours","Precio","Cotação","Prezzo","Курс","시세"},
  ["缓存价（%d分%02d秒前）"]={"快取價（%d分%02d秒前）","Cached (%dm %02ds ago)","Cache (%dm %02ds alt)","Cache (il y a %dm %02ds)","Caché (hace %dm %02ds)","Cache (há %dm %02ds)","Cache (%dm %02ds fa)","Кэш (%dм %02dс назад)","저장가 (%d분 %02d초 전)"},
  ["最近报价"]={"最近報價","Last quote","Letzter Kurs","Dernier cours","Último precio","Última cotação","Ultimo prezzo","Последний курс","최근 시세"},
  ["%.2f 点"]={"%.2f 點","%.2f pts","%.2f pts","%.2f pts","%.2f pts","%.2f pts","%.2f pts","%.2f pts","%.2f pts"},
  ["%.2f 美元/盎司"]={"%.2f 美元/盎司","%.2f USD/oz","%.2f USD/oz","%.2f USD/oz","%.2f USD/oz","%.2f USD/oz","%.2f USD/oz","%.2f USD/oz","%.2f USD/oz"},
  ["%.2f 美元/桶"]={"%.2f 美元/桶","%.2f USD/bbl","%.2f USD/bbl","%.2f USD/bbl","%.2f USD/bbl","%.2f USD/bbl","%.2f USD/bbl","%.2f USD/bbl","%.2f USD/bbl"},
  ["%.3f 美元/百万英热单位"]={"%.3f 美元/百萬英熱單位","%.3f USD/MMBtu","%.3f USD/MMBtu","%.3f USD/MMBtu","%.3f USD/MMBtu","%.3f USD/MMBtu","%.3f USD/MMBtu","%.3f USD/MMBtu","%.3f USD/MMBtu"},
  ["%.2f 美元"]={"%.2f 美元","%.2f USD","%.2f USD","%.2f USD","%.2f USD","%.2f USD","%.2f USD","%.2f USD","%.2f USD"},
  ["%.4f 模拟金"]={"%.4f 模擬金","%.4f sim G","%.4f Sim-G","%.4f or fictif","%.4f oro sim.","%.4f ouro sim.","%.4f oro sim.","%.4f вирт. з.","%.4f 모의 골드"},
  ["年化 %.3f%%"]={"年化 %.3f%%","APR %.3f%%","APR %.3f%%","APR %.3f%%","APR %.3f%%","APR %.3f%%","APR %.3f%%","APR %.3f%%","APR %.3f%%"},
  ["%.2f 元"]={"%.2f 元","%.2f CNY","%.2f CNY","%.2f CNY","%.2f CNY","%.2f CNY","%.2f CNY","%.2f CNY","%.2f CNY"},
  ["%.3f 元"]={"%.3f 元","%.3f CNY","%.3f CNY","%.3f CNY","%.3f CNY","%.3f CNY","%.3f CNY","%.3f CNY","%.3f CNY"},
  ["%+.1f 基点"]={"%+.1f 基點","%+.1f bp","%+.1f bp","%+.1f bp","%+.1f bp","%+.1f bp","%+.1f bp","%+.1f bp","%+.1f bp"},
  [" · 本机补查"]={" · 本機補查"," · Local"," · Lokal"," · Local"," · Local"," · Local"," · Locale"," · Локально"," · 로컬"},
  ["[艾泽拉斯模拟] "]={"[艾澤拉斯模擬] ","[Azeroth SIM] ","[Azeroth SIM] ","[Azeroth SIM] ","[Azeroth SIM] ","[Azeroth SIM] ","[Azeroth SIM] ","[Azeroth SIM] ","[Azeroth SIM] "},
  ["，等待今日定价，旧价已停用。"]={"，等待今日定價，舊價已停用。"," — Waiting for today’s fix. Old price disabled."," — Neuer Kurs fehlt. Alter ungültig."," — En attente du cours du jour."," — A la espera del precio del día."," — Aguardando o preço de hoje."," — In attesa del prezzo di oggi."," — Ждём новый курс. Старый недоступен."," — 오늘의 가격 대기 중. 이전 가격 만료."},
  ["[艾泽拉斯模拟] %s %s，%s %s，较上期 %+.2f%%（北京时间 %s）"]={"[艾澤拉斯模擬] %s %s，%s %s，較上期 %+.2f%%（北京時間 %s）","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)","[Azeroth SIM] %s %s · %s %s · %+.2f%% (UTC+8 %s)"},
  ["%s %s，%s %s，%s（北京时间 %s）%s"]={"%s %s，%s %s，%s（北京時間 %s）%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s","%s %s · %s %s · %s (UTC+8 %s)%s"},
  ["|cff73dec1SATLOOT 行情 v"]={"|cff73dec1SATLOOT 行情 v","SATLOOT v","SATLOOT v","SATLOOT v","SATLOOT v","SATLOOT v","SATLOOT v","SATLOOT v","SATLOOT v"},
  ["插件已加载"]={"插件已載入","Loaded","Geladen","Chargé","Cargado","Carregado","Caricato","Загружен","불러옴"},
  ["公会自动回复"]={"公會自動回覆","Guild replies ","Gildenantworten ","Réponses guilde ","Respuesta de hermandad ","Respostas da guilda ","Risposte gilda ","Ответы гильдии ","길드 응답 "},
  [" · 只私聊提问者"]={" · 只私聊提問者"," · Whispers only"," · Nur flüstern"," · Chuchotements seuls"," · Solo susurros"," · Só sussurros"," · Solo sussurri"," · Только лично"," · 귓속말만"},
  ["|cffffd36a名录 %d|r  A股 %d · ETF %d · LOF %d · REITs %d"]={"|cffffd36a名錄 %d|r  A股 %d · ETF %d · LOF %d · REITs %d","Catalog %d · CN %d · ETF %d · LOF %d · REITs %d","Katalog %d · CN %d · ETF %d · LOF %d · REITs %d","Catalogue %d · CN %d · ETF %d · LOF %d · REITs %d","Catálogo %d · CN %d · ETF %d · LOF %d · REITs %d","Catálogo %d · CN %d · ETF %d · LOF %d · REITs %d","Elenco %d · CN %d · ETF %d · LOF %d · REITs %d","Каталог %d · CN %d · ETF %d · LOF %d · REITs %d","목록 %d · CN %d · ETF %d · LOF %d · REITs %d"},
  ["可转债 %d · 指数 %d · 逆回购 %d · 其他基金 %d · 海外 %d (/wst us)"]={"可轉債 %d · 指數 %d · 逆回購 %d · 其他基金 %d · 海外 %d (/wst us)","Bonds %d · Indices %d · Repo %d · Funds %d · Global %d (/wst us)","Anleihen %d · Indizes %d · Repo %d · Fonds %d · Welt %d (/wst us)","Oblig. %d · Indices %d · Repo %d · Fonds %d · Monde %d (/wst us)","Bonos %d · Índices %d · Repo %d · Fondos %d · Global %d (/wst us)","Títulos %d · Índices %d · Repo %d · Fundos %d · Global %d (/wst us)","Bond %d · Indici %d · Repo %d · Fondi %d · Mondo %d (/wst us)","Облигации %d · Индексы %d · РЕПО %d · Фонды %d · Мир %d (/wst us)","채권 %d · 지수 %d · RP %d · 펀드 %d · 해외 %d (/wst us)"},
  ["启动时本地报价 "]={"啟動時本地報價 ","Saved quotes ","Lokale Kurse ","Cours locaux ","Precios locales ","Cotações locais ","Prezzi locali ","Котировки в кэше ","저장된 시세 "},
  [" 条"]={" 條"," "," "," "," "," "," "," "," "},
  ["  |cff73dec1/wstock 面板 · /wst az 交易所 · /wst help 命令|r"]={"  |cff73dec1/wstock 面板 · /wst az 交易所 · /wst help 命令|r","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help","  /wst · /wst az · /wst lang · /wst help"},
  ["公会"]={"公會","Guild","Gilde","Guilde","Hermandad","Guilda","Gilda","Гильдия","길드"},
  ["小队"]={"小隊","Party","Gruppe","Groupe","Grupo","Grupo","Gruppo","Группа","파티"},
  ["团队"]={"團隊","Raid","Schlachtzug","Raid","Banda","Raide","Incursione","Рейд","공격대"},
  ["私聊"]={"私聊","Whisper","Flüstern","Chuchoter","Susurro","Sussurro","Sussurro","Шёпот","귓속말"},
  [" · 回复“关闭”停用所有频道对你的自动回复，回“开启”恢复"]={" · 回覆“關閉”停用所有頻道對你的自動回覆，回“開啟”恢復"," · Reply STOP to mute all quotes, START to resume."," · STOP für alle Kurse aus, START für ein."," · STOP coupe tous les cours, START les réactive."," · Responde STOP para silenciar todo, START para volver."," · STOP silencia tudo, START reativa."," · STOP disattiva tutte le quote, START le riattiva."," · STOP отключит все ответы, START вернёт их."," · STOP 답장으로 모든 시세 끄기, START로 다시 켜기"},
  ["未开启"]={"未開啟","off","aus","non","no","não","no","выкл.","꺼짐"},
  ["客户端已暂停"]={"用戶端已暫停","Blocked","Blockiert","Bloqué","Bloqueado","Bloqueado","Bloccato","Блокировка","차단됨"},
  ["已开启"]={"已開啟","On","An","Actif","Sí","Sim","Sì","Вкл.","켜짐"},
  ["密我查价"]={"密我查價","DM","Direkt","MP","Privado","Direto","Diretto","ЛС","귓속말"},
  ["暂停"]={"暫停"," paused"," pausiert"," en pause"," en pausa"," em pausa"," in pausa"," пауза"," 중지"},
  ["开"]={"開"," on"," an"," oui"," sí"," sim"," sì"," вкл."," 켜짐"},
  ["关"]={"關"," off"," aus"," non"," no"," não"," no"," выкл."," 꺼짐"},
  ["最近处理 "]={"最近處理 ","Latest ","Zuletzt ","Dernier ","Último ","Último ","Ultimo ","Последнее ","최근 "},
  [" · 排队 "]={" · 排隊 "," · Queued "," · Wartend "," · En file "," · En cola "," · Na fila "," · In coda "," · В очереди "," · 대기 "},
  ["最近处理  "]={"最近處理  ","Latest ","Zuletzt ","Dernier ","Último ","Último ","Ultimo ","Последнее ","최근 "},
  ["全部来源"]={"全部來源","All sources","Alle Quellen","Toutes sources","Todas las fuentes","Todas as fontes","Tutte le fonti","Все источники","모든 채널"},
  ["公会、小队、团队"]={"公會、小隊、團隊","Guild / Party / Raid","Gilde / Gruppe / Raid","Guilde / Groupe / Raid","Hermandad / Grupo / Banda","Guilda / Grupo / Raide","Gilda / Gruppo / Raid","Гильдия / Группа / Рейд","길드 / 파티 / 공격대"},
  ["查价"]={"查價"," · "," · "," · "," · "," · "," · "," · "," · "},
  ["已开启，只私聊提问者。"]={"已開啟，只私聊提問者。","On. Replies by whisper only.","An. Nur per Flüstern.","Actif. En privé uniquement.","Activo. Solo por susurro.","Ativo. Só por sussurro.","Attivo. Solo sussurri.","Вкл. Только лично.","켜짐. 귓속말로만 답합니다."},
  ["已关闭。"]={"已關閉。","Off.","Aus.","Inactif.","Desactivado.","Desativado.","Disattivato.","Выкл.","꺼짐."},
  ["没有可私聊的提问者。"]={"沒有可私聊的提問者。","No valid recipient.","Kein gültiger Empfänger.","Aucun destinataire valide.","Sin destinatario válido.","Sem destinatário válido.","Nessun destinatario valido.","Нет получателя.","받는 사람이 없습니다."},
  ["有多个同名品种，请指定六位代码或带交易所的代码。"]={"有多個同名品種，請指定六位代碼或帶交易所的代碼。","Ambiguous. Use a full ticker.","Mehrdeutig. Börsenkürzel angeben.","Plusieurs résultats. Précisez le code.","Varios resultados. Usa el código completo.","Vários resultados. Use o código completo.","Più risultati. Usa il codice completo.","Уточните код с биржей.","종목 코드를 입력하세요."},
  ["当前没有可准备的报价。"]={"當前沒有可準備的報價。","No quote to draft.","Kein Kurs für Entwurf.","Aucun cours disponible.","Sin precio disponible.","Sem cotação disponível.","Nessun prezzo disponibile.","Нет курса для черновика.","시세가 없습니다."},
  ["无法确认私聊全名，未填入报价。"]={"無法確認私聊全名，未填入報價。","Recipient unverified. Draft empty.","Empfänger unklar. Entwurf leer.","Destinataire non vérifié. Brouillon vide.","Destinatario sin verificar. Borrador vacío.","Destinatário incerto. Rascunho vazio.","Destinatario incerto. Bozza vuota.","Адресат не подтверждён. Черновик пуст.","대상이 확인되지 않아 입력하지 않았습니다."},
  [" 输入 /wst reply 准备私聊草稿，按回车确认。"]={" 輸入 /wst reply 準備私聊草稿，按回車確認。"," /wst reply to draft a whisper."," /wst reply für Entwurf."," /wst reply pour préparer un MP."," /wst reply para preparar un susurro."," /wst reply para preparar um sussurro."," /wst reply per una bozza."," /wst reply для черновика."," /wst reply 로 귓속말 준비"},
  ["客户端阻止了自动私聊，已暂停此来源。"]={"用戶端阻止了自動私聊，已暫停此來源。","Whisper blocked. Source paused.","Flüstern blockiert. Quelle pausiert.","Envoi bloqué. Source en pause.","Susurro bloqueado. Origen en pausa.","Sussurro bloqueado. Origem em pausa.","Sussurro bloccato. Fonte in pausa.","Шёпот заблокирован. Источник на паузе.","귓속말 차단. 해당 채널 일시 중지."},
  ["已尝试发送，等待私聊回显"]={"已嘗試傳送，等待私聊回顯","Waiting for outgoing whisper","Warte auf Bestätigung","En attente de l’écho privé","Esperando eco del susurro","Aguardando eco do sussurro","Attesa conferma locale","Ждём эхо шёпота","보낸 귓속말 확인 중"},
  ["客户端未接受私聊，已暂停此来源。"]={"用戶端未接受私聊，已暫停此來源。","Whisper blocked. Source paused.","Flüstern blockiert. Quelle pausiert.","Envoi bloqué. Source en pause.","Susurro bloqueado. Origen en pausa.","Sussurro bloqueado. Origem em pausa.","Sussurro bloccato. Fonte in pausa.","Шёпот заблокирован. Источник на паузе.","귓속말 차단. 해당 채널 일시 중지."},
  ["没有收到私聊回显，已取消该玩家的排队"]={"沒有收到私聊回顯，已取消該玩家的排隊","No echo. Recipient queue cleared.","Kein Echo. Anfragen gelöscht.","Pas d’écho. File du joueur vidée.","Sin eco. Cola del jugador vaciada.","Sem eco. Fila do jogador limpa.","Nessuna eco. Coda del giocatore vuota.","Нет эха. Очередь игрока очищена.","응답 확인 안 됨. 해당 플레이어 대기열 비움."},
  ["没有收到私聊回显，未向频道补发。输入 /wst reply 可准备私聊草稿。"]={"沒有收到私聊回顯，未向頻道補發。輸入 /wst reply 可準備私聊草稿。","No whisper echo. Nothing posted. /wst reply for a draft.","Kein Echo. Kein Kanalbeitrag. /wst reply für Entwurf.","Aucun écho ni envoi public. Brouillon avec /wst reply.","Sin eco ni envío al canal. Borrador con /wst reply.","Sem eco nem envio público. Rascunho com /wst reply.","Nessuna eco o invio pubblico. Bozza con /wst reply.","Нет эха. В чат ничего не отправлено. Черновик /wst reply.","귓속말 확인 안 됨. 채널로 전송하지 않음. 초안 /wst reply"},
  ["等待过久或频道已变更，已取消"]={"等待過久或頻道已變更，已取消","Expired or group changed","Abgelaufen oder Gruppenwechsel","Délai ou changement de groupe","Expiró o cambió el grupo","Expirou ou o grupo mudou","Scaduto o gruppo cambiato","Истёк срок или сменилась группа","시간 초과 또는 그룹 변경"},
  ["暂无可用报价"]={"暫無可用報價","No quote","Kein Kurs","Indisponible","Sin precio","Sem preço","Nessun dato","Нет цены","시세 없음"},
  ["同股冷却还剩 "]={"同股冷卻還剩 ","Cooldown ","Wartezeit ","Délai ","Espera ","Espera ","Attesa ","Задержка ","재요청 대기 "},
  [" 秒"]={" 秒"," s"," s"," s"," s"," s"," s"," s"," s"},
  ["已在等待队列中，合并重复请求"]={"已在等待隊列中，合并重復請求","Duplicate already queued","Schon in Warteliste","Déjà en file","Ya en cola","Já na fila","Già in coda","Уже в очереди","이미 대기 중"},
  ["等待队列已满"]={"等待隊列已滿","Queue full","Warteliste voll","File pleine","Cola llena","Fila cheia","Coda piena","Очередь полна","대기열 가득 참"},
  ["客户端无法安排延迟回复"]={"用戶端無法安排延遲回覆","Timer unavailable","Kein Timer","Minuteur indisponible","Sin temporizador","Sem temporizador","Timer non disponibile","Нет таймера","타이머 없음"},
  ["已排队，等待发言间隔"]={"已排隊，等待發言間隔","Queued for whisper","Flüstern vorgemerkt","MP en file","Susurro en cola","Sussurro na fila","Sussurro in coda","Шёпот в очереди","귓속말 대기 중"},
  [" 已排队，将私聊提问者。"]={" 已排隊，將私聊提問者。"," queued for whisper."," vorgemerkt."," en file privée."," en cola privada."," na fila privada."," in coda privata."," в очереди."," 귓속말 대기 중."},
  ["无法确认提问者全名，已跳过"]={"無法確認提問者全名，已跳過","Recipient unknown. Skipped.","Empfänger unbekannt. Übersprungen.","Destinataire inconnu. Ignoré.","Receptor desconocido. Omitido.","Destinatário incerto. Ignorado.","Destinatario incerto. Ignorato.","Адресат неизвестен. Пропуск.","대상 확인 실패. 건너뜀."},
  ["已收到私聊回显"]={"已收到私聊回顯","Outgoing whisper seen","Flüstern im Chat bestätigt","Écho privé reçu","Eco de susurro recibido","Eco de sussurro recebido","Eco del sussurro ricevuta","Получено эхо шёпота","보낸 귓속말 확인됨"},
  ["关闭"]={"關閉","Close","Zu","Fermer","Cerrar","Fechar","Chiudi","Закрыть","닫기"},
  ["开启"]={"開啟","Enable","An","Activer","Activar","Ativar","Attiva","Вкл.","켜기"},
  ["当前角色的"]={"當前角色的"," "," "," "," "," "," "," "," "},
  ["回复未开启。输入 /wst "]={"回覆未開啟。輸入 /wst "," off · /wst "," aus · /wst "," inactif · /wst "," inactivo · /wst "," inativo · /wst "," inattivo · /wst "," выкл. · /wst "," 꺼짐 · /wst "},
  [" on 开启。"]={" on 開啟。"," on"," on"," on"," on"," on"," on"," on"," on"},
  ["查价已暂停。输入 /wst chat 查看设置。"]={"查價已暫停。輸入 /wst chat 查看設定。"," paused · /wst chat"," pausiert · /wst chat"," en pause · /wst chat"," en pausa · /wst chat"," em pausa · /wst chat"," in pausa · /wst chat"," на паузе · /wst chat"," 중지 · /wst chat"},
  ["行情时间（北京时间） "]={"行情時間（北京時間） ","Time (UTC+8) ","Zeit (UTC+8) ","Heure (UTC+8) ","Hora (UTC+8) ","Hora (UTC+8) ","Ora (UTC+8) ","Время (UTC+8) ","시각 (UTC+8) "},
  ["来源：本机补查"]={"來源：本機補查","Local source","Lokale Quelle","Source locale","Fuente local","Fonte local","Fonte locale","Локальный источник","로컬 시세"},
  ["当前快照没有该品种的报价。"]={"當前快照沒有該品種的報價。","No quote in this snapshot.","Kein Kurs in diesem Stand.","Cours absent de cet instantané.","Sin precio en estos datos.","Sem preço neste lote.","Prezzo assente dai dati.","В снимке нет цены.","시세 데이터가 없습니다."},
  ["单发 "]={"單發 ","Send alone ","Einzeln ","Seul ","Solo ","Só ","Solo ","Отдельно ","단독 전송 "},
  [" 或 $"]={" 或 $"," / $"," / $"," / $"," / $"," / $"," / $"," / $"," / $"},
  [" 或 US:"]={" 或 US:"," / US:"," / US:"," / US:"," / US:"," / US:"," / US:"," / US:"," / US:"},
  ["聊天查询  "]={"聊天查詢  ","Ask in chat ","Im Chat ","Demande ","Consulta ","Consulta ","Richiesta ","Запрос ","채팅 조회 "},
  ["Shift+左键点击〔行情〕加入自选  ·  /wstock 打开面板"]={"Shift+左鍵點選〔行情〕加入自選  ·  /wstock 打開面板","Shift-click a quote link to watch · /wst opens the panel","Umschalt-Klick zum Merken · /wst öffnet die Liste","Maj-clic pour suivre · /wst ouvre le panneau","Mayús-clic para seguir · /wst abre el panel","Shift-clique para seguir · /wst abre o painel","Maiusc-clic per seguire · /wst apre il pannello","Shift-клик в список · /wst открывает панель","Shift+클릭으로 관심 목록 추가 · /wst 패널"},
  ["等待今日定价，旧报价禁止交易。"]={"等待今日定價，舊報價禁止交易。","Waiting for today’s fix. Trading paused.","Neuer Tageskurs fehlt. Handel pausiert.","Cours du jour absent. Échanges en pause.","Falta el precio de hoy. Operaciones en pausa.","Sem preço de hoje. Negociação suspensa.","Prezzo di oggi assente. Scambi sospesi.","Ждём курс дня. Сделки приостановлены.","오늘 가격 대기 중. 거래 중지."},
  ["角色信息尚未就绪。"]={"角色資訊尚未就緒。","Character not ready.","Charakter fehlt.","Personnage indisponible.","Personaje no disponible.","Personagem indisponível.","Personaggio non disponibile.","Персонаж недоступен.","캐릭터 정보 대기 중."},
  ["没有可卖出的持仓。"]={"沒有可賣出的持倉。","Nothing to sell.","Kein Bestand.","Rien à vendre.","Nada para vender.","Nada a vender.","Nulla da vendere.","Нечего продавать.","매도 수량 없음."},
  ["请重新选择买价或卖价。"]={"請重新選擇買價或賣價。","Select a price again.","Kurs erneut wählen.","Resélectionnez un prix.","Elige un precio de nuevo.","Escolha o preço novamente.","Riseleziona il prezzo.","Выберите цену заново.","가격을 다시 선택하세요."},
  ["请输入 1 至 9999999 的整数数量。"]={"請輸入 1 至 9999999 的整數數量。","Enter 1–9,999,999 whole units.","Ganze Zahl von 1 bis 9999999.","Entrez un entier de 1 à 9999999.","Usa un entero de 1 a 9999999.","Use um inteiro de 1 a 9999999.","Usa un intero da 1 a 9999999.","Введите целое число от 1 до 9999999.","1~9999999 사이의 정수를 입력하세요."},
  ["报价或角色已变更，请重新选价确认。"]={"報價或角色已變更，請重新選價確認。","Price or character changed. Select again.","Kurs oder Charakter geändert. Neu wählen.","Prix ou personnage modifié. Resélectionnez.","Cambió el precio o personaje. Elige de nuevo.","Preço ou personagem mudou. Escolha de novo.","Prezzo o personaggio cambiato. Riseleziona.","Цена или герой изменились. Выберите заново.","가격 또는 캐릭터 변경. 다시 선택하세요."},
  ["可用模拟金币不足。"]={"可用模擬金幣不足。","Not enough simulated gold.","Nicht genug Spielkapital.","Or fictif insuffisant.","Falta oro simulado.","Ouro simulado insuficiente.","Oro simulato insufficiente.","Мало виртуального золота.","모의 골드 부족."},
  ["可卖数量不足。"]={"可賣數量不足。","Not enough units.","Bestand zu klein.","Quantité insuffisante.","Cantidad insuficiente.","Quantidade insuficiente.","Quantità insufficiente.","Мало активов.","보유 수량 부족."},
  ["金额超出可结算范围。"]={"金額超出可結算范圍。","Amount too large.","Betrag zu groß.","Montant trop élevé.","Importe excesivo.","Valor excessivo.","Importo eccessivo.","Слишком большая сумма.","금액 한도 초과."},
  ["模拟买入 "]={"模擬買入 ","Sim buy ","Sim-Kauf ","Achat fictif ","Compra sim. ","Compra sim. ","Acquisto sim. ","Вирт. покупка ","모의 매수 "},
  ["模拟卖出 "]={"模擬賣出 ","Sim sell ","Sim-Verkauf ","Vente fictive ","Venta sim. ","Venda sim. ","Vendita sim. ","Вирт. продажа ","모의 매도 "},
  ["，成交 "]={"，成交 "," · "," · "," · "," · "," · "," · "," · "," · "},
  [" 模拟金，手续费 0。"]={" 模擬金，手續費 0。"," G · 0%"," G · 0%"," G · 0%"," G · 0%"," G · 0%"," G · 0%"," G · 0%"," G · 0%"},
  ["海外"]={"海外","Global","Welt","Monde","Global","Global","Mondo","Мир","해외"},
  [" 已加入个人自选。"]={" 已加入個人自選。"," added."," hinzugefügt."," ajouté."," añadido."," adicionado."," aggiunto."," добавлено."," 추가됨."},
  [" 已在个人自选中。"]={" 已在個人自選中。"," already watched."," bereits gemerkt."," déjà suivi."," ya en la lista."," já na lista."," già in lista."," уже в списке."," 이미 추가됨."},
  [" /wstock 查看"]={" /wstock 查看"," · /wst"," · /wst"," · /wst"," · /wst"," · /wst"," · /wst"," · /wst"," · /wst"},
  ["暂无报价"]={"暫無報價","No quote","Kein Kurs","Indisponible","Sin precio","Sem preço","Nessun dato","Нет цены","시세 없음"},
  ["已停用"]={"已停用","Expired","Abgelaufen","Expiré","Vencido","Vencido","Scaduto","Истёк","만료"},
  ["08:00 定价"]={"08:00 定價","08:00 UTC+8","08:00 UTC+8","08:00 UTC+8","08:00 UTC+8","08:00 UTC+8","08:00 UTC+8","08:00 UTC+8","08:00 UTC+8"},
  ["%.4f 金"]={"%.4f 金","%.4f G","%.4f G","%.4f G","%.4f G","%.4f G","%.4f G","%.4f G","%.4f G"},
  ["收盘 "]={"收盤 ","Close ","Schluss ","Clôture ","Cierre ","Fecho ","Fine ","Закр. ","마감 "},
  ["缓存 "]={"快取 ","Saved ","Cache ","Cache ","Caché ","Cache ","Cache ","Кэш ","저장 "},
  ["   自选 "]={"   自選 "," · "," · "," · "," · "," · "," · "," · "," · "},
  ["真实股票"]={"真實股票","Real markets","Börsenkurse","Marchés réels","Mercados reales","Mercados reais","Mercati reali","Рынки","실제 시세"},
  ["艾泽拉斯交易所"]={"艾澤拉斯交易所","Azeroth Exchange","Börse von Azeroth","Bourse d’Azeroth","Bolsa de Azeroth","Bolsa de Azeroth","Borsa di Azeroth","Биржа Азерота","아제로스 거래소"},
  ["模拟  ·  "]={"模擬  ·  ","Sim · ","Sim · ","Sim · ","Sim · ","Sim · ","Sim · ","Sim · ","Sim · "},
  [" 定价"]={" 定價"," UTC+8"," UTC+8"," UTC+8"," UTC+8"," UTC+8"," UTC+8"," UTC+8"," UTC+8"},
  ["模拟  ·  等待定价"]={"模擬  ·  等待定價","Sim · Pending","Sim · Offen","Sim · Attente","Sim · En espera","Sim · Pendente","Sim · Attesa","Сим · Ждём","모의 · 대기"},
  ["暂无自选，点击此处打开面板添加"]={"暫無自選，點選此處打開面板添加","Empty. Click to add a ticker.","Leer. Klicken zum Hinzufügen.","Vide. Cliquez pour ajouter.","Vacía. Haz clic para añadir.","Vazia. Clique para adicionar.","Vuota. Clicca per aggiungere.","Пусто. Нажмите для добавления.","클릭하여 관심 종목 추가"},
  ["左键打开   ·   "]={"左鍵打開   ·   ","Click to open · ","Klick öffnet · ","Clic pour ouvrir · ","Clic para abrir · ","Clique para abrir · ","Clic per aprire · ","Клик открыть · ","클릭 열기 · "},
  ["右键取消常驻"]={"右鍵取消常駐","Right-click to unpin","Rechtsklick löst","Clic droit pour détacher","Clic derecho para soltar","Clique direito solta","Clic destro sgancia","ПКМ открепить","우클릭 고정 해제"},
  ["浮球右键常驻"]={"浮球右鍵常駐","Right-click orb to pin","Rechtsklick fixiert","Clic droit pour fixer","Clic derecho para fijar","Clique direito fixa","Clic destro fissa","ПКМ закрепить","우클릭 고정"},
  ["   ·   浮球滚轮翻页"]={"   ·   浮球滾輪翻頁"," · Wheel"," · Mausrad"," · Molette"," · Rueda"," · Roda"," · Rotella"," · Колесо"," · 휠"},
  ["   ·   Shift+拖动"]={"   ·   Shift+拖動"," · Shift + drag"," · Umschalt + ziehen"," · Maj + glisser"," · Mayús + arrastrar"," · Shift + arrastar"," · Maiusc + trascina"," · Shift + мышь"," · Shift + 드래그"},
  ["已找回旧版隐藏的浮球并固定自选小窗。按住 Shift 拖动浮球可移位。"]={"已找回舊版隱藏的浮球并固定自選小窗。按住 Shift 拖動浮球可移位。","Orb restored. Shift-drag to move.","Kugel wieder da. Mit Umschalt ziehen.","Bulle rétablie. Maj-glisser pour déplacer.","Icono restaurado. Mayús y arrastra.","Ícone restaurado. Shift e arraste.","Icona ripristinata. Maiusc e trascina.","Кнопка восстановлена. Перетащите с Shift.","아이콘 복원됨. Shift로 이동하세요."},
  ["置顶"]={"置頂","To top","Hoch","En tête","Arriba","Topo","In cima","Вверх","맨 위"},
  ["移除"]={"移除","Remove","Löschen","Retirer","Quitar","Remover","Rimuovi","Убрать","삭제"},
  ["加入自选"]={"加入自選","Watch","Merken","Suivre","Seguir","Seguir","Segui","В список","관심 추가"},
  ["返回行情"]={"返回行情","Back","Zurück","Retour","Volver","Voltar","Indietro","Назад","돌아가기"},
  ["模拟金   ·   零手续费   ·   总点差 0.2%"]={"模擬金   ·   零手續費   ·   總點差 0.2%","Sim G · Fee 0 · Spread 0.2%","Sim G · Kosten 0 · Spread 0,2%","Or fictif · Frais 0 · Écart 0,2 %","Sim · Tarifa 0 · Margen 0,2%","Sim · Taxa 0 · Spread 0,2%","Sim · Costi 0 · Spread 0,2%","Вирт. · Сбор 0 · Спред 0,2%","모의 골드 · 수수료 0 · 스프레드 0.2%"},
  ["势力行情"]={"勢力行情","Factions","Fraktionen","Factions","Facciones","Facções","Fazioni","Фракции","진영 시세"},
  ["我的模拟盘"]={"我的模擬盤","Portfolio","Depot","Portefeuille","Cartera","Carteira","Portafoglio","Портфель","모의 계좌"},
  ["成交记录"]={"成交記錄","Trades","Umsätze","Historique","Operaciones","Operações","Operazioni","Сделки","거래 기록"},
  ["自动打开"]={"自動打開","Auto-open","Auto-Öffnen","Ouverture auto","Apertura auto.","Abrir auto.","Apertura auto","Автооткрытие","자동 열기"},
  ["上一页"]={"上一頁","Prev","Zurück","Préc.","Ant.","Ant.","Prec.","Назад","이전"},
  ["下一页"]={"下一頁","Next","Weiter","Suiv.","Sig.","Próx.","Succ.","Далее","다음"},
  ["自选"]={"自選","Watch","Merken","Suivi","Lista","Lista","Lista","Список","관심"},
  ["数量"]={"數量","Qty","Anz.","Qté","Cant.","Qtd.","Qtà","Кол.","수량"},
  ["模拟成交总额 "]={"模擬成交總額 ","Sim total ","Sim-Wert ","Total fictif ","Total sim. ","Total sim. ","Totale sim. ","Сумма ","모의 합계 "},
  [" 金"]={" 金"," G"," G"," G"," G"," G"," G"," G"," G"},
  ["   ·   手续费 0   ·   定价 "]={"   ·   手續費 0   ·   定價 "," · Fee 0 · Fix "," · Gebühr 0 · Kurs "," · Frais 0 · Cours "," · Tarifa 0 · Precio "," · Taxa 0 · Preço "," · Costi 0 · Prezzo "," · Сбор 0 · Курс "," · 수수료 0 · 가격 "},
  ["确认模拟买入"]={"確認模擬買入","Confirm buy","Kauf bestätigen","Confirmer achat","Confirmar compra","Confirmar compra","Conferma acquisto","Купить","매수 확인"},
  ["取消"]={"取消","Cancel","Abbruch","Annuler","Cancelar","Cancelar","Annulla","Отмена","취소"},
  ["乘坐飞行点航班"]={"乘坐飛行點航班","Flight path","Flugroute","Trajet aérien","Ruta de vuelo","Rota de voo","Rotta aerea","Перелёт","비행 경로"},
  ["登机后打开交易所，普通飞行坐骑不触发。"]={"登機后打開交易所，普通飛行坐騎不觸發。","Opens on flight paths, not on flying mounts.","Nur auf Flugrouten, nicht auf Flugreittieren.","Sur les trajets aériens, hors montures volantes.","Solo en rutas de vuelo, sin monturas voladoras.","Apenas em rotas de voo, sem montarias voadoras.","Solo sulle rotte aeree, escluse le cavalcature.","Только на маршрутах, без личного транспорта.","비행 경로 이용 시에만 열립니다."},
  ["坐船"]={"坐船","Boat","Schiff","Bateau","Barco","Barco","Nave","Корабль","선박"},
  ["仅在客户端明确报告船上区域时触发，部分航线无法识别。"]={"僅在用戶端明確報告船上區域時觸發，部分航線無法識別。","Requires a ship zone reported by the game. Some routes lack one.","Nur bei erkannter Schiffszone. Manche Routen fehlen.","Si le jeu détecte le bateau. Certains trajets sont exclus.","Solo si el juego reconoce la zona del barco.","Só se o jogo detectar a área do barco.","Solo se il gioco riconosce la zona della nave.","Только если игра сообщает о посадке на корабль.","게임에서 선박 구역을 감지해야 합니다."},
  ["专业制造"]={"專業制造","Crafting","Herstellung","Artisanat","Fabricación","Criação","Creazione","Ремесло","제작"},
  ["开始制作配方时打开，单独打开专业窗口不会触发。"]={"開始制作配方時打開，單獨打開專業窗口不會觸發。","Opens when crafting starts, not when viewing recipes.","Öffnet sich beim Herstellen, nicht beim Durchsuchen.","À la fabrication, pas à la lecture des recettes.","Al fabricar, no al consultar recetas.","Ao criar, não ao ver receitas.","All’avvio della creazione, non sfogliando le ricette.","При создании предмета, не при просмотре рецептов.","제작을 시작하면 열립니다. 목록 열기는 제외됩니다."},
  ["已打开其他页面时保持当前页面。手动关闭后，本次行程不再弹出。"]={"已打開其他頁面時保持當前頁面。手動關閉后，本次行程不再彈出。","Keeps your current page. Close once to hide for the rest of the trip.","Aktuelle Ansicht bleibt. Schließen gilt für die ganze Fahrt.","La page actuelle reste ouverte. Fermer vaut pour le trajet.","Se conserva la vista. Al cerrar se oculta durante el viaje.","Mantém a tela atual. Feche para ocultar até o fim da viagem.","La pagina resta aperta. Chiudi per nascondere fino all’arrivo.","Текущая вкладка сохранится. Закрытие действует до конца пути.","현재 화면을 유지합니다. 닫으면 이번 이동 중 다시 열리지 않습니다."},
  ["已关闭"]={"已關閉","Off","Aus","Inactif","No","Não","No","Выкл.","꺼짐"},
  ["势力"]={"勢力","Faction","Fraktion","Faction","Facción","Facção","Fazione","Фракция","진영"},
  ["成交时间"]={"成交時間","Time","Zeit","Heure","Hora","Hora","Ora","Время","시각"},
  ["方向"]={"方向","Side","Art","Sens","Tipo","Tipo","Tipo","Тип","종류"},
  ["数量 × 成交价 = 总额"]={"數量 × 成交價 = 總額","Qty × Price = Total","Stück × Kurs = Wert","Qté × Prix = Total","Cant. × Precio = Total","Qtd. × Preço = Total","Qtà × Prezzo = Totale","Кол. × Цена = Сумма","수량 × 가격 = 합계"},
  ["我的持仓"]={"我的持倉","Positions","Bestand","Positions","Posiciones","Posições","Posizioni","Позиции","보유 종목"},
  ["持有数量"]={"持有數量","Units","Anzahl","Quantité","Cantidad","Qtd.","Quantità","Кол-во","보유량"},
  ["浮动盈亏"]={"浮動盈虧","Open P/L","Offen +/−","P/L latent","G/P abierta","G/P aberto","P/L aperto","Доход","평가 손익"},
  ["买入价"]={"買入價","Buy","Kauf","Achat","Compra","Compra","Acquisto","Покупка","매수가"},
  ["卖出价"]={"賣出價","Sell","Verkauf","Vente","Venta","Venda","Vendita","Продажа","매도가"},
  ["势力 / 代码"]={"勢力 / 代碼","Faction / ID","Fraktion / ID","Faction / ID","Facción / ID","Facção / ID","Fazione / ID","Фракция / ID","진영 / 코드"},
  ["今日定价"]={"今日定價","Daily fix","Tageskurs","Prix du jour","Precio","Preço","Prezzo","Курс дня","오늘 가격"},
  ["日涨跌"]={"日漲跌","Day %","Tag %","Jour %","Día %","Dia %","Oggi %","День %","일간 %"},
  ["买入"]={"買入","Buy","Kauf","Achat","Compra","Compra","Acquisto","Купить","매수"},
  ["卖出"]={"賣出","Sell","Verkauf","Vente","Venta","Venda","Vendita","Продать","매도"},
  ["待定价"]={"待定價","Pending","Offen","Attente","En espera","Pendente","Attesa","Ждём","대기 중"},
  ["暂停买入"]={"暫停買入","Buy off","Gesperrt","Suspendu","Pausa","Pausa","Sospeso","Закрыто","매수 중지"},
  ["暂停卖出"]={"暫停賣出","Sell off","Gesperrt","Suspendu","Pausa","Pausa","Sospeso","Закрыто","매도 중지"},
  ["移出自选"]={"移出自選","Unwatch","Entfernen","Retirer","Quitar","Remover","Rimuovi","Убрать","관심 삭제"},
  ["还没有模拟成交记录"]={"還沒有模擬成交記錄","No trades yet","Noch keine Umsätze","Aucune opération","Sin operaciones","Sem operações","Nessuna operazione","Сделок пока нет","거래 기록 없음"},
  ["暂时没有持仓，可前往势力行情选择买入价"]={"暫時沒有持倉，可前往勢力行情選擇買入價","No positions. Pick a buy price under Factions.","Keine Positionen. Bei Fraktionen Kaufpreis wählen.","Aucune position. Choisissez un achat dans Factions.","Sin posiciones. Elige un precio en Facciones.","Sem posições. Escolha um preço em Facções.","Nessuna posizione. Scegli un prezzo in Fazioni.","Нет позиций. Выберите цену покупки во фракциях.","보유 종목 없음. 진영 시세에서 매수가를 선택하세요."},
  ["累计已实现盈亏  "]={"累計已實現盈虧  ","Realized P/L ","Realisiert ","P/L réalisé ","G/P realizada ","G/P realizado ","P/L realizzato ","Прибыль ","실현 손익 "},
  ["总资产  "]={"總資產  ","Assets ","Vermögen ","Actif ","Activos ","Ativos ","Attivo ","Активы ","자산 "},
  ["    总盈亏  "]={"    總盈虧  "," · Total P/L "," · Gesamt "," · P/L total "," · G/P total "," · G/P total "," · P/L totale "," · Итог "," · 총 손익 "},
  ["可用模拟金  "]={"可用模擬金  ","Cash (sim) ","Sim-Gold ","Or fictif ","Oro sim. ","Ouro sim. ","Oro sim. ","Вирт. золото ","모의 잔액 "},
  ["等待当前角色信息"]={"等待當前角色資訊","Waiting for character","Charakter wird geladen","Chargement du personnage","Esperando personaje","Aguardando personagem","Attendo il personaggio","Загрузка персонажа","캐릭터 대기 중"},
  ["定价或角色已变更，原订单已取消，请重新选价。"]={"定價或角色已變更，原訂單已取消，請重新選價。","Price or character changed. Order cancelled.","Kurs oder Charakter geändert. Auftrag storniert.","Prix ou personnage modifié. Ordre annulé.","Precio o personaje distinto. Orden cancelada.","Preço ou personagem mudou. Ordem cancelada.","Prezzo o personaggio cambiato. Ordine annullato.","Изменение цены или героя. Заявка отменена.","가격 또는 캐릭터 변경. 주문 취소."},
  ["确认模拟"]={"確認模擬","Confirm ","Bestätige ","Confirmer ","Confirmar ","Confirmar ","Conferma ","ОК · ","모의 확인 "},
  ["显示本角色最近 50 笔成交，时间为北京时间"]={"顯示本角色最近 50 筆成交，時間為北京時間","Last 50 trades for this character · UTC+8","Letzte 50 Geschäfte · UTC+8","50 dernières opérations de ce personnage · UTC+8","Últimas 50 operaciones del personaje · UTC+8","Últimas 50 operações do personagem · UTC+8","Ultime 50 operazioni del personaggio · UTC+8","Последние 50 сделок персонажа · UTC+8","이 캐릭터의 최근 거래 50건 · UTC+8"},
  ["点击买入价或卖出价，输入数量后确认模拟交易"]={"點選買入價或賣出價，輸入數量后確認模擬交易","Pick a buy or sell price, enter units and confirm the simulated trade.","Kurs wählen, Anzahl eingeben und Simulation bestätigen.","Choisissez un prix et une quantité, puis confirmez la simulation.","Elige precio y cantidad. Confirma la operación simulada.","Escolha preço e quantidade. Confirme a simulação.","Scegli prezzo e quantità, poi conferma la simulazione.","Выберите цену и количество, затем подтвердите сделку.","매수 또는 매도가를 누르고 수량을 입력한 뒤 확인하세요."},
  ["模拟账户仅保存在本机，不影响游戏金币。"]={"模擬賬戶僅保存在本機，不影響游戲金幣。","Saved locally. Your in-game gold is never used.","Lokal gespeichert. Spielgold bleibt unberührt.","Compte local. Aucun or du jeu utilisé.","Guardado local. No usa oro del juego.","Salvo localmente. Não usa ouro do jogo.","Salvataggio locale. Nessun oro di gioco usato.","Локальное хранение. Игровое золото не используется.","로컬 저장. 게임 골드를 사용하지 않습니다."},
  ["每日北京时间 08:00 定价   ·   到点旧价停用   ·   持仓按卖出价估值"]={"每日北京時間 08:00 定價   ·   到點舊價停用   ·   持倉按賣出價估值","Daily fix 08:00 UTC+8 · Old prices expire · Positions valued at sell price","Täglich 08:00 UTC+8 · Alte Kurse verfallen · Bewertung zum Verkaufskurs","Cours à 08 h UTC+8 · Anciens cours expirés · Valeur au prix de vente","Precio diario 08:00 UTC+8 · Caduca el anterior · Valor al precio de venta","Preço às 08:00 UTC+8 · Preço anterior expira · Avaliação pelo preço de venda","Prezzo alle 08:00 UTC+8 · Il precedente scade · Valore al prezzo di vendita","Курс в 08:00 UTC+8 · Старый истекает · Оценка по цене продажи","매일 08:00 UTC+8 · 이전 가격 만료 · 매도가로 평가"},
  ["常用命令"]={"常用命令","Commands","Befehle","Commandes","Comandos","Comandos","Comandi","Команды","명령어"},
  ["点击填入聊天框，修改后按回车执行"]={"點選填入聊天框，修改后按回車執行","Click to edit in chat. Press Enter to run.","Klicken, bearbeiten und Eingabe drücken.","Cliquez, modifiez puis validez avec Entrée.","Haz clic, edita y pulsa Intro.","Clique, edite e pressione Enter.","Clicca, modifica e premi Invio.","Нажмите, измените и нажмите Enter.","클릭 후 채팅창에서 편집하고 Enter를 누르세요."},
  ["查价与同步"]={"查價與同步","Quotes & sync","Kurse & Sync","Cours et synchro","Precios y datos","Cotações e dados","Prezzi e dati","Цены и данные","시세 및 동기화"},
  ["按代码查行情"]={"按代碼查行情","Look up ticker","Kurs abfragen","Voir le cours","Ver precio","Ver cotação","Cerca prezzo","Запрос по коду","코드 조회"},
  ["海外品种清单"]={"海外品種清單","Global list","Weltliste","Liste mondiale","Lista global","Lista global","Lista globale","Мировые рынки","해외 목록"},
  ["查看同步状态"]={"查看同步狀態","Sync status","Sync-Status","État synchro","Estado de sinc.","Estado da sinc.","Stato dati","Синхронизация","동기화 상태"},
  ["用一次读取额度"]={"用一次讀取額度","Use one slot","1 Abruf nutzen","Utiliser 1 lot","Usar 1 carga","Usar 1 leitura","Usa 1 lettura","Занять 1 слот","1회 불러오기"},
  ["查看加载详情"]={"查看載入詳情","Build info","Version","Version","Versión","Versão","Versione","Версия","버전 정보"},
  ["拟给提问者的私聊"]={"擬給提問者的私聊","Draft whisper","Entwurf","Préparer un MP","Borrador privado","Rascunho privado","Bozza privata","Черновик ЛС","귓속말 초안"},
  ["我的自选"]={"我的自選","Watchlist","Merkliste","Suivi","Mi lista","Favoritos","Preferiti","Список","관심 목록"},
  ["打开自选面板"]={"打開自選面板","Open watchlist","Liste öffnen","Ouvrir le suivi","Abrir lista","Abrir lista","Apri preferiti","Открыть список","목록 열기"},
  ["本角色模拟盘"]={"本角色模擬盤","My portfolio","Mein Depot","Portefeuille","Mi cartera","Minha carteira","Portafoglio","Мой портфель","내 모의 계좌"},
  ["自动打开设置"]={"自動打開設定","Auto-open options","Auto-Öffnen","Ouverture auto","Apertura auto.","Abertura auto.","Apertura auto","Автооткрытие","자동 열기 설정"},
  ["悬浮球与标记"]={"懸浮球與標記","Orb & tags","Kugel & Links","Bulle et liens","Icono y enlaces","Ícone e links","Icona e link","Кнопка и ссылки","아이콘 및 표시"},
  ["显示浮球"]={"顯示浮球","Show orb","Kugel zeigen","Afficher la bulle","Ver icono","Exibir ícone","Mostra icona","Показать кнопку","아이콘 표시"},
  ["隐藏浮球和小窗"]={"隱藏浮球和小窗","Hide both","Beide ausblenden","Masquer les deux","Ocultar ambos","Ocultar ambos","Nascondi tutto","Скрыть оба","모두 숨기기"},
  ["固定自选小窗"]={"固定自選小窗","Pin mini view","Fenster fixieren","Épingler","Fijar ventana","Fixar janela","Fissa finestra","Закрепить окно","작은 창 고정"},
  ["复位并找回悬浮窗"]={"復位并找回懸浮窗","Reset position","Position zurück","Recentrer","Restablecer","Redefinir posição","Reimposta","Сброс позиции","위치 초기화"},
  ["切换队伍标记"]={"切換隊伍標記","Toggle group tags","Gruppenlinks","Liens de groupe","Enlaces de grupo","Links de grupo","Link di gruppo","Ссылки группы","그룹 표시 전환"},
  ["切换编号频道标记"]={"切換編號頻道標記","Toggle channel tags","Kanallinks","Liens des canaux","Enlaces de canal","Links de canal","Link canali","Ссылки каналов","채널 표시 전환"},
  ["只回私聊  ·  单独关闭用 off"]={"只回私聊  ·  單獨關閉用 off","Private replies · use off to disable","Privat · mit off abschalten","MP · off pour désactiver","Susurros · off desactiva","Sussurros · off desativa","Sussurri · off disattiva","Личные ответы · off выкл.","귓속말 · off로 끄기"},
  ["私聊设置"]={"私聊設定","Whispers","Flüstern","Chuchoter","Susurros","Sussurros","Sussurri","Личные","귓속말 설정"},
  ["公会提问转私聊"]={"公會提問轉私聊","Guild requests","Gildenanfragen","Requêtes guilde","Hermandad","Pedidos da guilda","Richieste gilda","Из гильдии","길드 요청"},
  ["小队提问转私聊"]={"小隊提問轉私聊","Party requests","Gruppenanfragen","Requêtes groupe","Grupo","Pedidos do grupo","Richieste gruppo","Из группы","파티 요청"},
  ["团队提问转私聊"]={"團隊提問轉私聊","Raid requests","Raidanfragen","Requêtes raid","Banda","Pedidos da raide","Richieste raid","Из рейда","공격대 요청"},
  ["接受私聊查价"]={"接受私聊查價","Whisper requests","Direktanfragen","Requêtes privées","Mensajes privados","Pedidos privados","Richieste private","Из личных","귓속말 요청"},
  ["关闭全部回复"]={"關閉全部回覆","Stop all replies","Alle stoppen","Tout arrêter","Detener todo","Parar tudo","Disattiva tutto","Отключить всё","모든 응답 끄기"},
  ["开启三频道私聊"]={"開啟三頻道私聊","Enable all 3 groups","Alle 3 aktivieren","Activer les 3 groupes","Activar los 3 grupos","Ativar os 3 grupos","Attiva i 3 gruppi","Включить 3 канала","세 채널 모두 켜기"},
  ["个人标记  ·  仅自己可见"]={"個人標記  ·  僅自己可見","Local links · only you","Lokale Links · nur für dich","Liens locaux · vous seul","Enlaces solo para ti","Links só para você","Link solo per te","Ссылки только для вас","나만 보는 시세 링크"},
  ["只私聊提问者"]={"只私聊提問者","Whisper replies only","Nur privat antworten","Réponse privée seule","Solo por susurro","Só por sussurro","Solo in privato","Только лично","귓속말로만 답변"},
  ["全部关闭"]={"全部關閉","All off","Alle aus","Tout couper","Desactivar","Desativar","Disattiva","Всё выкл.","모두 끄기"},
  ["公会标记"]={"公會標記","Guild links","Gildenlinks","Liens de guilde","Hermandad","Links da guilda","Link gilda","Ссылки гильдии","길드 링크"},
  ["小队与团队标记"]={"小隊與團隊標記","Party and raid links","Gruppe und Raid","Groupe et raid","Grupo y banda","Grupo e raide","Gruppo e raid","Группа и рейд","파티 및 공격대 링크"},
  ["私聊标记"]={"私聊標記","Whisper links","Private Links","Liens privés","Susurros","Links privados","Link privati","Личные ссылки","귓속말 링크"},
  ["世界等编号频道标记"]={"世界等編號頻道標記","Numbered channels","Nummerierte Kanäle","Canaux numérotés","Canales numerados","Canais numerados","Canali numerati","Номерные каналы","번호 채널 링크"},
  ["直接密我查价"]={"直接密我查價","Direct whispers","Direkte Nachrichten","Messages privés","Susurros directos","Sussurros diretos","Sussurri diretti","Личные запросы","직접 귓속말 요청"},
  ["所有报价只密提问者。私聊失败也不会发到公会、小队或团队。"]={"所有報價只密提問者。私聊失敗也不會發到公會、小隊或團隊。","Only the asker gets a whisper. Failed replies never go to group chat.","Nur der Fragende erhält die Antwort. Kein Versand in Gruppenchats.","Seul le demandeur reçoit un MP. Aucun renvoi public en cas d’échec.","Solo se susurra a quien pregunta. Nunca se reenvía al grupo.","Só quem pergunta recebe o sussurro. Sem reenvio ao grupo.","Risposta privata solo a chi chiede. Nessun invio in gruppo.","Ответ получит только автор запроса. В общий чат он не уйдёт.","질문자에게만 귓속말로 보냅니다. 실패해도 채널로 보내지 않습니다."},
  ["对方单独发“关闭”，四个频道都停止响应该角色。单独发“开启”恢复。"]={"對方單獨發“關閉”，四個頻道都停止響應該角色。單獨發“開啟”恢復。","Reply STOP to stop all quotes for your character. START resumes them.","STOP beendet Antworten an deinen Charakter. START aktiviert sie.","STOP coupe toutes les réponses pour votre personnage. START les réactive.","STOP silencia todo para tu personaje. START reactiva las respuestas.","STOP silencia as respostas ao personagem. START reativa.","STOP disattiva le risposte al personaggio. START le riattiva.","STOP отключает ответы персонажу везде. START включает их снова.","STOP은 해당 캐릭터의 모든 응답을 끄고 START는 다시 켭니다."},
  ["等待查价 · 〔行情〕仅为本机标记，私聊处理结果会显示在这里。"]={"等待查價 · 〔行情〕僅為本機標記，私聊處理結果會顯示在這裡。","Waiting for a query. Links are local. Whisper status will appear here.","Warte auf Anfrage. Links sind lokal. Status erscheint hier.","En attente. Les liens sont locaux. L’état du MP s’affichera ici.","Esperando consulta. Enlaces locales. Aquí verás el estado del susurro.","Aguardando consulta. Links locais. Estado do sussurro aqui.","In attesa. I link sono locali. Qui apparirà lo stato dei sussurri.","Ожидание запроса. Ссылки локальные. Здесь появится статус.","조회 대기 중. 링크는 나만 보이며 귓속말 결과가 여기에 표시됩니다."},
  ["已开  ·  关闭"]={"已開  ·  關閉","On · Disable","An · Aus","Actif · Couper","Sí · Desactivar","Sim · Desativar","Sì · Disattiva","Вкл. · Выкл.","켜짐 · 끄기"},
  ["已关  ·  开启"]={"已關  ·  開啟","Off · Enable","Aus · An","Inactif · Activer","No · Activar","Não · Ativar","No · Attiva","Выкл. · Вкл.","꺼짐 · 켜기"},
  ["其他角色 · 接管"]={"其他角色 · 接管","Take over","Übernehmen","Reprendre","Asumir","Assumir","Subentra","Перехватить","권한 가져오기"},
  ["暂停  ·  关闭"]={"暫停  ·  關閉","Paused · Off","Pause · Aus","Pause · Couper","Pausa · No","Pausa · Não","Pausa · No","Пауза · Выкл.","중지 · 끄기"},
  ["私聊间隔 "]={"私聊間隔 ","Interval ","Abstand ","Intervalle ","Intervalo ","Intervalo ","Intervallo ","Интервал ","간격 "},
  [" 秒  ·  同一人查同一品种间隔 "]={" 秒  ·  同一人查同一品種間隔 "," s · Same ticker and player "," s · Gleicher Titel und Spieler "," s · Même titre et joueur "," s · Mismo valor y jugador "," s · Mesmo ativo e jogador "," s · Stesso titolo e giocatore "," с · Один актив и игрок ","초 · 같은 사람과 종목 "},
  [" 秒  ·  不同玩家分别回复"]={" 秒  ·  不同玩家分別回覆"," s · Separate replies"," s · Einzelantworten"," s · Réponses séparées"," s · Respuestas separadas"," s · Respostas separadas"," s · Risposte separate"," с · Ответы отдельно","초 · 개별 응답"},
  ["字号"]={"字號","Font","Font","Taille","Letra","Fonte","Testo","Шрифт","크기"},
  ["找回悬浮窗"]={"找回懸浮窗","Restore orb","Zurücksetzen","Restaurer","Restaurar","Restaurar","Ripristina","Вернуть","위치 복구"},
  ["代码、简称或输入「海外」"]={"代碼、簡稱或輸入「海外」","Name, ticker or US","Name, Kürzel oder US","Nom, symbole ou US","Nombre, código o US","Nome, código ou US","Nome, codice o US","Имя, тикер или US","이름, 종목 코드 또는 US"},
  ["查找"]={"查找","Find","Suche","Chercher","Buscar","Buscar","Cerca","Найти","검색"},
  ["代码"]={"代碼","Ticker","Kürzel","Code","Código","Código","Codice","Тикер","종목"},
  ["最新价"]={"最新價","Last","Kurs","Dernier","Último","Último","Ultimo","Цена","현재가"},
  ["涨跌"]={"漲跌","Change","Änd.","Var.","Cambio","Var.","Var.","Изм.","등락"},
  ["北京时间"]={"北京時間","UTC+8","UTC+8","UTC+8","UTC+8","UTC+8","UTC+8","UTC+8","UTC+8"},
  ["操作"]={"操作","Actions","Aktionen","Actions","Acciones","Ações","Azioni","Действия","작업"},
  ["同步详情"]={"同步詳情","Sync info","Sync-Info","Synchro","Detalles","Detalhes","Dettagli","Данные","동기화"},
  ["我的自选 "]={"我的自選 ","Watchlist ","Merkliste ","Suivi ","Mi lista ","Favoritos ","Preferiti ","Список ","관심 목록 "},
  ["搜索结果  "]={"搜索結果  ","Results ","Treffer ","Résultats ","Resultados ","Resultados ","Risultati ","Найдено ","결과 "},
  ["自选品种  "]={"自選品種  ","Watchlist ","Merkliste ","Suivi ","Mi lista ","Favoritos ","Preferiti ","Список ","관심 목록 "},
  ["已加入"]={"已加入","Added","Gemerkt","Ajouté","Añadido","Adicionado","Aggiunto","В списке","추가됨"},
  ["没有匹配的品种"]={"沒有匹配的品種","No matches","Keine Treffer","Aucun résultat","Sin resultados","Sem resultados","Nessun risultato","Не найдено","검색 결과 없음"},
  ["还没有自选行情"]={"還沒有自選行情","Your watchlist is empty","Deine Liste ist leer","Votre liste est vide","Tu lista está vacía","Sua lista está vazia","Lista vuota","Список пуст","관심 목록이 비어 있습니다"},
  ["试试六位代码、公司简称或带交易所的代码"]={"試試六位代碼、公司簡稱或帶交易所的代碼","Try a ticker, a name or an exchange prefix.","Kürzel, Name oder Börsenpräfix suchen.","Essayez un nom, un code ou un préfixe de marché.","Prueba un código, un nombre o una bolsa.","Tente um código, nome ou bolsa.","Prova codice, nome o prefisso di borsa.","Введите тикер, название или код биржи.","코드, 이름 또는 거래소 접두어를 입력하세요."},
  ["在上方输入代码或名称，点查找后加入自选"]={"在上方輸入代碼或名稱，點查找后加入自選","Search by ticker or name above, then select Watch.","Oben suchen und Merken wählen.","Faites une recherche puis cliquez sur Suivre.","Busca arriba y elige Seguir.","Busque acima e clique em Seguir.","Cerca in alto e scegli Segui.","Найдите актив и нажмите «В список».","위에서 검색 후 관심 추가를 누르세요."},
  ["例如 SH000001 查上证指数，SZ000001 查平安银行"]={"例如 SH000001 查上證指數，SZ000001 查平安銀行","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA","SH000001 · SZ000001 · NVDA"},
  ["也能按住 Shift 点击聊天里的〔行情〕直接添加"]={"也能按住 Shift 點選聊天里的〔行情〕直接添加","Shift-click a quote in chat to add it.","Umschalt-Klick auf den Kurs fügt ihn hinzu.","Maj-clic sur un cours pour l’ajouter.","Mayús-clic en la cotización para añadirla.","Shift-clique na cotação para adicionar.","Maiusc-clic sul prezzo per aggiungerlo.","Shift-клик по цене в чате для добавления.","채팅 시세를 Shift+클릭하여 추가하세요."},
  ["悬停看发法  ·  $ 为美元，bp 为基点"]={"懸停看發法  ·  $ 為美元，bp 為基點","Hover for syntax · $ USD · bp basis points","Maus darüber · $ USD · bp Basispunkte","Survolez pour l’aide · $ USD · bp points de base","Pasa el cursor · $ USD · bp puntos básicos","Passe o mouse · $ USD · bp pontos-base","Passa il mouse · $ USD · bp punti base","Наведите курсор · $ USD · bp базисные пункты","마우스로 확인 · $ USD · bp 베이시스 포인트"},
  ["同名品种分开显示，核对交易所后加入。"]={"同名品種分開顯示，核對交易所后加入。","Check the exchange for duplicate names.","Bei gleichen Namen Börse prüfen.","Vérifiez la place des homonymes.","Verifica la bolsa si se repite el nombre.","Confira a bolsa em caso de nomes iguais.","Verifica la borsa per nomi identici.","Сверяйте биржу при совпадении имён.","이름이 같으면 거래소를 확인하세요."},
  ["自选仅自己可见  ·  红涨绿跌  ·  橙色为缓存"]={"自選僅自己可見  ·  紅漲綠跌  ·  橙色為快取","Private · Red up · Green down · Amber cached","Privat · Rot steigt · Grün fällt · Orange Cache","Privé · Hausse rouge · Baisse verte · Cache orange","Privada · Sube rojo · Baja verde · Caché ámbar","Privada · Alta vermelha · Baixa verde · Cache laranja","Privato · Su rosso · Giù verde · Cache ambra","Личное · Рост красный · Спад зелёный · Кэш жёлтый","비공개 · 상승 빨강 · 하락 초록 · 저장 주황"},
  ["改为悬停"]={"改為懸停","Hover only","Bei Maus","Au survol","Al pasar","Ao passar","Al passaggio","Наведение","마우스 오버"},
  ["固定小窗"]={"固定小窗","Pin window","Fixieren","Épingler","Fijar","Fixar","Fissa","Закрепить","고정"},
  ["解锁浮球"]={"解鎖浮球","Unlock orb","Freigeben","Débloquer","Desbloq.","Destravar","Sblocca","Отпереть","잠금 해제"},
  ["锁定浮球"]={"鎖定浮球","Lock orb","Sperren","Verrouiller","Bloquear","Travar","Blocca","Запереть","잠금"},
  ["仅基础缓存"]={"僅基礎快取","Cache only","Nur Cache","Cache seul","Solo caché","Só cache","Solo cache","Только кэш","저장값만"},
  ["末批 "]={"末批 ","Final ","Ende ","Final ","Final ","Final ","Finale ","Итог ","마지막 "},
  ["批次 "]={"批次 ","Batch ","Stand ","Lot ","Lote ","Lote ","Lotto ","Пакет ","배치 "},
  ["快照 "]={"快照 ","Snapshot ","Stand ","Instantané ","Datos ","Dados ","Dati ","Снимок ","스냅샷 "},
  ["本地缓存"]={"本地快取","Local cache","Lokaler Cache","Cache local","Caché local","Cache local","Cache locale","Локальный кэш","로컬 저장"},
  ["国内 "]={"國內 ","CN ","CN ","CN ","CN ","CN ","CN ","CN ","CN "},
  ["海外 "]={"海外 ","US ","US ","US ","US ","US ","US ","US ","US "},
  ["海外本地缓存"]={"海外本地快取","US cache","US-Cache","Cache US","Caché US","Cache EUA","Cache USA","Кэш США","해외 저장"},
  ["势力定价 "]={"勢力定價 ","Fix ","Kurs ","Cours ","Precio ","Preço ","Prezzo ","Курс ","가격 "},
  ["等待今日定价"]={"等待今日定價","Waiting for fix","Kurs fehlt","Cours en attente","Esperando precio","Aguardando preço","Attesa prezzo","Ждём курс","가격 대기 중"},
  ["   ·   已用 "]={"   ·   已用 "," · "," · "," · "," · "," · "," · "," · "," · "},
  ["   ·   下次定价 "]={"   ·   下次定價 "," · Next fix "," · Neu "," · Prochain "," · Próximo "," · Próximo "," · Prossimo "," · Следующий "," · 다음 가격 "},
  ["   ·   今日国内行情已收盘"]={"   ·   今日國內行情已收盤"," · CN closed"," · CN zu"," · CN fermé"," · CN cerrado"," · CN fechado"," · CN chiuso"," · Китай закрыт"," · 중국 마감"},
  ["   ·   下次检查 "]={"   ·   下次檢查 "," · Next check "," · Prüfung "," · Vérif. "," · Revisión "," · Verificar "," · Controllo "," · Проверка "," · 다음 확인 "},
  ["   ·   无需读取"]={"   ·   無需讀取"," · Idle"," · Inaktiv"," · En veille"," · En espera"," · Em espera"," · In attesa"," · Простой"," · 대기"},
  ["  可代替 /wstock   ·   Shift+左键点击聊天中的〔行情〕加入自选"]={"  可代替 /wstock   ·   Shift+左鍵點選聊天中的〔行情〕加入自選"," = /wstock · Shift-click a quote to watch"," = /wstock · Umschalt-Klick zum Merken"," = /wstock · Maj-clic pour suivre"," = /wstock · Mayús-clic para seguir"," = /wstock · Shift-clique para seguir"," = /wstock · Maiusc-clic per seguire"," = /wstock · Shift-клик в список"," = /wstock · Shift+클릭으로 관심 추가"},
  ["   ·   个人自选不会发布到聊天频道"]={"   ·   個人自選不會發布到聊天頻道"," · Watchlist stays private"," · Merkliste bleibt privat"," · Suivi privé"," · Lista privada"," · Lista privada"," · Lista privata"," · Список виден только вам"," · 관심 목록은 비공개"},
  ["浮球和小窗已隐藏。输入 /wst reset 找回，或打开 /wst 点「找回悬浮窗」。"]={"浮球和小窗已隱藏。輸入 /wst reset 找回，或打開 /wst 點「找回懸浮窗」。","Orb hidden. /wst reset restores it.","Kugel aus. Zurück mit /wst reset.","Bulle masquée. Retour avec /wst reset.","Icono oculto. Usa /wst reset.","Ícone oculto. Use /wst reset.","Icona nascosta. Usa /wst reset.","Кнопка скрыта. Вернуть /wst reset.","아이콘 숨김. /wst reset 으로 복원."},
  ["请指定唯一品种。可用 /wstock 打开面板，在搜索结果中选择。"]={"請指定唯一品種。可用 /wstock 打開面板，在搜索結果中選擇。","Choose a unique ticker in /wst.","Eindeutiges Kürzel in /wst wählen.","Choisissez un code dans /wst.","Elige un código en /wst.","Escolha um código em /wst.","Scegli un codice in /wst.","Выберите код в /wst.","/wst 에서 종목을 선택하세요."},
  [" 已移出个人自选。"]={" 已移出個人自選。"," removed."," entfernt."," retiré."," eliminado."," removido."," rimosso."," удалено."," 삭제됨."},
  ["该品种不在自选中。"]={"該品種不在自選中。","Not on watchlist.","Nicht gemerkt.","Non suivi.","No está en la lista.","Fora da lista.","Fuori lista.","Нет в списке.","관심 목록에 없음."},
  ["已开启聊天日志。请启动本机播报助手。"]={"已開啟聊天日志。請啟動本機播報助手。","Chat logging on.","Chatprotokoll an.","Journal activé.","Registro activado.","Registro ativo.","Registro attivo.","Запись чата вкл.","채팅 기록 켜짐."},
  ["已关闭聊天日志。"]={"已關閉聊天日志。","Chat logging off.","Chatprotokoll aus.","Journal désactivé.","Registro desactivado.","Registro inativo.","Registro disattivato.","Запись чата выкл.","채팅 기록 꺼짐."},
  ["已开启小队和团队标记。"]={"已開啟小隊和團隊標記。","Group links on.","Gruppenlinks an.","Liens de groupe actifs.","Enlaces de grupo activos.","Links de grupo ativos.","Link gruppo attivi.","Ссылки группы вкл.","그룹 링크 켜짐."},
  ["已关闭小队和团队标记。"]={"已關閉小隊和團隊標記。","Group links off.","Gruppenlinks aus.","Liens de groupe coupés.","Enlaces de grupo inactivos.","Links de grupo inativos.","Link gruppo disattivati.","Ссылки группы выкл.","그룹 링크 꺼짐."},
  ["已标注编号频道。"]={"已標注編號頻道。","Channel links on.","Kanallinks an.","Liens de canal actifs.","Enlaces de canal activos.","Links de canal ativos.","Link canale attivi.","Ссылки каналов вкл.","채널 링크 켜짐."},
  ["已关闭编号频道标注。"]={"已關閉編號頻道標注。","Channel links off.","Kanallinks aus.","Liens de canal coupés.","Enlaces de canal inactivos.","Links de canal inativos.","Link canale disattivati.","Ссылки каналов выкл.","채널 링크 꺼짐."},
  ["读取 "]={"讀取 ","Error · ","Fehler · ","Erreur · ","Error · ","Erro · ","Errore · ","Ошибка · ","오류 · "},
  [" 时出错，请用 /wstock status 查看加载状态。"]={" 時出錯，請用 /wstock status 查看載入狀態。"," · /wst status"," · /wst status"," · /wst status"," · /wst status"," · /wst status"," · /wst status"," · /wst status"," · /wst status"},
  [" 暂无报价。"]={" 暫無報價。"," · No quote"," · Kein Kurs"," · Indisponible"," · Sin precio"," · Sem preço"," · Nessun dato"," · Нет цены"," · 시세 없음"},
  ["有多个同名品种，请用六位代码、交易所前缀或完整简称查询。"]={"有多個同名品種，請用六位代碼、交易所前綴或完整簡稱查詢。","Ambiguous. Use a full ticker.","Mehrdeutig. Börsenkürzel angeben.","Plusieurs résultats. Précisez le code.","Varios resultados. Usa el código completo.","Vários resultados. Use o código completo.","Più risultati. Usa il codice completo.","Уточните код с биржей.","종목 코드를 입력하세요."},
  ["未识别股票代码或简称。可输入 /wst 510300、/wst NVDA 或 /wst us 查看海外品种。"]={"未識別股票代碼或簡稱。可輸入 /wst 510300、/wst NVDA 或 /wst us 查看海外品種。","Unknown ticker. Try /wst 510300, /wst NVDA or /wst us.","Unbekannt. Versuche /wst 510300, /wst NVDA oder /wst us.","Code inconnu. Essayez /wst 510300, /wst NVDA ou /wst us.","Código desconocido. Prueba /wst 510300, /wst NVDA o /wst us.","Código desconhecido. Tente /wst 510300, /wst NVDA ou /wst us.","Codice ignoto. Prova /wst 510300, /wst NVDA o /wst us.","Неизвестный код. Введите /wst 510300, /wst NVDA или /wst us.","알 수 없는 코드. /wst 510300, /wst NVDA 또는 /wst us"},
  [" · 只私聊提问者 · "]={" · 只私聊提問者 · "," · Whispers only · "," · Nur flüstern · "," · Chuchotements seuls · "," · Solo susurros · "," · Só sussurros · "," · Solo sussurri · "," · Только лично · "," · 귓속말만 · "},
  ["/wstock 自选面板 · add/del 代码 增删自选 · pin 常驻 · hide/show 浮球 · reset 复位"]={"/wstock 自選面板 · add/del 代碼 增刪自選 · pin 常駐 · hide/show 浮球 · reset 復位","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang","/wst · /wst add NVDA · /wst del NVDA · /wst pin · /wst reset · /wst lang"},
  ["/wst chat 私聊设置 · /wst private on 开启三频道私聊 · /wst auto off 全关 · /wst reply 私聊草稿"]={"/wst chat 私聊設定 · /wst private on 開啟三頻道私聊 · /wst auto off 全關 · /wst reply 私聊草稿","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply","/wst chat · /wst private on · /wst auto off · /wst reply"},
  ["等待首次查询"]={"等待首次查詢","Awaiting first query","Erste Anfrage ausstehend","Première demande en attente","Esperando consulta","Aguardando consulta","Attesa prima richiesta","Ждём первый запрос","첫 조회 대기"},
  ["刚刚检查过，请稍后再试。"]={"剛剛檢查過，請稍后再試。","Just checked. Try later.","Gerade geprüft. Später erneut versuchen.","Déjà vérifié. Réessayez plus tard.","Comprobado. Reintenta luego.","Já verificado. Tente depois.","Già verificato. Riprova dopo.","Недавно проверено. Повторите позже.","방금 확인했습니다. 잠시 후 시도하세요."},
  ["本次登录的按需模块已用完，保留最后报价"]={"本次登錄的按需模組已用完，保留最后報價","Slots exhausted. Keeping last quotes.","Abrufe verbraucht. Letzte Kurse bleiben.","Lots épuisés. Derniers cours conservés.","Sin cargas. Se conservan los precios.","Sem leituras. Mantendo preços anteriores.","Letture esaurite. Ultimi prezzi conservati.","Слоты исчерпаны. Сохранены прошлые цены.","슬롯 소진. 이전 가격 유지."},
  ["客户端没有按需加载接口"]={"用戶端沒有按需載入接口","On-demand loading unavailable","Kein Nachladen","Chargement indisponible","Carga no disponible","Leitura indisponível","Caricamento non disponibile","Загрузка недоступна","불러오기 미지원"},
  ["本次登录的按需模块已用完"]={"本次登錄的按需模組已用完","No slots left","Keine Abrufe","Lots épuisés","Sin cargas","Sem leituras","Slot esauriti","Нет слотов","슬롯 소진"},
  ["战斗中未能读取 "]={"戰斗中未能讀取 ","Combat blocked ","Im Kampf gesperrt ","Bloqué en combat ","Bloqueado en combate ","Bloqueado em combate ","Bloccato in combattimento ","Блокировка в бою ","전투 중 차단 "},
  ["，暂用缓存"]={"，暫用快取"," · Cache"," · Cache"," · Cache"," · Caché"," · Cache"," · Cache"," · Кэш"," · 저장값"},
  ["加载失败 "]={"載入失敗 ","Load failed ","Ladefehler ","Échec ","Error de carga ","Erro de leitura ","Errore dati ","Сбой загрузки ","불러오기 실패 "},
  ["数据尚未写入或校验失败，保留缓存"]={"資料尚未寫入或校驗失敗，保留快取","No valid update. Using saved prices.","Keine gültigen Daten. Cache aktiv.","Aucune mise à jour valide. Cache utilisé.","Sin datos válidos. Se usa caché.","Sem dados válidos. Usando cache.","Nessun dato valido. Uso cache.","Нет новых данных. Используем кэш.","새 데이터 없음. 저장값 사용."},
  ["批次时间异常，保留缓存"]={"批次時間異常，保留快取","Invalid batch. Cache kept.","Ungültiger Stand. Cache bleibt.","Lot invalide. Cache conservé.","Lote inválido. Se usa caché.","Lote inválido. Cache mantido.","Lotto non valido. Cache attiva.","Неверный пакет. Кэш сохранён.","시각 오류. 저장값 유지."},
  ["势力定价时间异常，保留缓存"]={"勢力定價時間異常，保留快取","Invalid fix. Cache kept.","Kursdatum ungültig. Cache bleibt.","Fixation invalide. Cache conservé.","Precio diario inválido. Se usa caché.","Preço diário inválido. Cache mantido.","Prezzo non valido. Cache attiva.","Неверное время курса. Кэш сохранён.","기준가 시각 오류. 저장값 유지."},
  ["海外行情批次异常，保留缓存"]={"海外行情批次異常，保留快取","Invalid global batch. Cache kept.","Auslandsdaten ungültig. Cache bleibt.","Lot mondial invalide. Cache conservé.","Lote global inválido. Se usa caché.","Lote global inválido. Cache mantido.","Lotto globale non valido. Cache attiva.","Неверный пакет США. Кэш сохранён.","해외 데이터 오류. 저장값 유지."},
  ["忽略较早的快照"]={"忽略較早的快照","Older snapshot ignored","Ältere Daten ignoriert","Ancien lot ignoré","Datos antiguos omitidos","Dados antigos ignorados","Dati precedenti ignorati","Старые данные пропущены","오래된 데이터 무시"},
  ["（北京）"]={"（北京）"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"},
  [" · 战斗中读取成功"]={" · 戰斗中讀取成功"," · Loaded in combat"," · Im Kampf geladen"," · Chargé en combat"," · Cargado en combate"," · Lido em combate"," · Caricato in battaglia"," · Загружено в бою"," · 전투 중 불러옴"},
  ["尚未成功"]={"尚未成功","None yet","Noch nie","Aucun","Ninguna","Nenhuma","Nessuno","Нет","없음"},
  [" · 本机写入 "]={" · 本機寫入 "," · Written "," · Lokal "," · Écrit "," · Guardado "," · Salvo "," · Salvato "," · Запись "," · 저장 "},
  [" 后有查询时读取"]={" 后有查詢時讀取"," on request"," bei Anfrage"," sur demande"," a petición"," sob demanda"," su richiesta"," по запросу"," 이후 요청 시"},
  ["下次查询时可读取"]={"下次查詢時可讀取","Ready on request","Bereit auf Anfrage","Prêt sur demande","Listo a petición","Pronto sob demanda","Pronto su richiesta","Готово по запросу","다음 요청 시 가능"},
  ["模块已用完"]={"模組已用完","No slots left","Keine Abrufe","Lots épuisés","Sin cargas","Sem leituras","Slot esauriti","Нет слотов","슬롯 소진"},
  ["脱战后自动补读"]={"脫戰后自動補讀","Retry after combat","Nach Kampf erneut","Après le combat","Tras el combate","Após o combate","Dopo il combattimento","Повтор после боя","전투 후 재시도"},
  ["上次读取 "]={"上次讀取 ","Last read ","Letzter Abruf ","Lecture ","Lectura ","Leitura ","Lettura ","Чтение ","마지막 읽기 "},
  ["（北京时间）"]={"（北京時間）"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"," (UTC+8)"},
  ["已读到登录后写入的数据"]={"已讀到登錄后寫入的資料","Post-login update loaded","Neue Daten seit Login","Mise à jour après connexion","Actualizado tras entrar","Atualizado após entrar","Aggiornato dopo l’accesso","Обновлено после входа","접속 후 새 데이터 확인"},
  ["等待登录后新数据"]={"等待登錄后新資料","No new data since login","Keine Daten seit Login","Aucune nouveauté depuis la connexion","Sin cambios desde el inicio","Sem atualização desde a entrada","Nessun dato dopo l’accesso","Нет обновлений после входа","접속 후 새 데이터 대기"},
  [" 条报价"]={" 條報價"," quotes"," Kurse"," cours"," precios"," cotações"," prezzi"," котировок","개 시세"},
  ["按需加载 %d/%d · %s%s · %s"]={"按需載入 %d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s","%d/%d · %s%s · %s"},
  ["本次读取次数已用完"]={"本次讀取次數已用完","No slots left","Keine Abrufe","Lots épuisés","Sin cargas","Sem leituras","Slot esauriti","Нет слотов","슬롯 소진"},
  ["脱战后更新"]={"脫戰后更新","Retry after combat","Nach Kampf erneut","Après le combat","Tras el combate","Após o combate","Dopo il combattimento","Повтор после боя","전투 후 재시도"},
  ["仅本地缓存"]={"僅本地快取","Cache only","Nur Cache","Cache seul","Solo caché","Só cache","Solo cache","Только кэш","저장값만"},
  ["语言"]={"語言","Language","Sprache","Langue","Idioma","Idioma","Lingua","Язык","언어"},
  ["跟随客户端"]={"跟隨用戶端","Use game language","Spielsprache","Langue du jeu","Idioma del juego","Idioma do jogo","Lingua di gioco","Язык игры","게임 언어 사용"},
  ["当前语言"]={"當前語言","Current language","Aktiv","Langue actuelle","Idioma actual","Idioma atual","Lingua attuale","Текущий язык","현재 언어"},
  ["没有同步行情。仍可搜索、管理自选和使用聊天标记。"]={"沒有同步行情。仍可搜索、管理自選和使用聊天標記。","No feed yet. Search, watchlists and local links still work.","Ohne Daten bleiben Suche, Merkliste und Links verfügbar.","Sans données, la recherche, le suivi et les liens restent actifs.","Sin datos aún. Búsqueda, lista y enlaces disponibles.","Sem dados. Busca, lista e links seguem ativos.","Senza dati puoi usare ricerca, lista e link.","Нет данных. Доступны поиск, списки и ссылки.","시세 없음. 검색과 관심 목록 및 링크를 사용할 수 있습니다."},
  ["无行情数据"]={"無行情資料","No price feed","Keine Kurse","Sans données","Sin precios","Sem preços","Senza dati","Нет цен","시세 없음"},
  ["界面语言"]={"界面語言","Interface language","Anzeigesprache","Langue de l’interface","Idioma de interfaz","Idioma da interface","Lingua interfaccia","Язык интерфейса","인터페이스 언어"},
  ["行情同步需要独立助手和可用的数据源。"]={"行情同步需要獨立助手和可用的資料源。","Price updates need a separate helper and a data source.","Kursdaten benötigen eine Begleit-App und eine Datenquelle.","Les cours nécessitent un outil séparé et une source de données.","Los precios requieren un programa aparte y una fuente de datos.","As cotações exigem app separado e fonte de dados.","Per i prezzi servono app separata e fonte dati.","Для цен нужны отдельная программа и источник данных.","시세 업데이트에는 별도 도우미와 데이터 소스가 필요합니다."},
  ["当前客户端无法访问此聊天功能。"]={"當前用戶端無法訪問此聊天功能。","This chat feature is unavailable.","Chatfunktion nicht verfügbar.","Fonction de discussion indisponible.","Función de chat no disponible.","Função de chat indisponível.","Funzione chat non disponibile.","Функция чата недоступна.","채팅 기능을 사용할 수 없습니다."},
  ["切换语言不会改变自选、模拟持仓或私聊开关。"]={"切換語言不會改變自選、模擬持倉或私聊開關。","Watchlists, trades and reply settings stay unchanged.","Listen, Depot und Antworten bleiben erhalten.","Listes, opérations et réponses restent inchangées.","Se conservan listas, operaciones y respuestas.","Listas, operações e respostas não mudam.","Liste, operazioni e risposte restano invariate.","Списки, сделки и ответы не изменятся.","관심 목록, 거래, 답변 설정은 유지됩니다."},
  ["日度参考"]={"日度參考","Daily reference","Tagesreferenz","Référence du jour","Referencia diaria","Referência diária","Riferimento giornaliero","Дневной ориентир","일일 기준"},
  ["日线 "]={"日線 ","Day ","Tag ","Jour ","Día ","Dia ","Gg ","День ","일별 "},
  ["查价帮助"]={"查價幫助","Quote help","Kurshilfe","Aide aux cours","Ayuda de cotizaciones","Ajuda de cotações","Guida alle quotazioni","Справка по котировкам","시세 도움말"},
  ["帮助冷却还剩 "]={"幫助冷卻還剩 ","Help cooldown ","Hilfe wieder in ","Aide disponible dans ","Ayuda disponible en ","Ajuda disponível em ","Guida disponibile tra ","Справка доступна через ","도움말 재사용 대기 "},
  ["已对 %d 个角色停用自动回复"]={"已對 %d 個角色停用自動回覆","Characters opted out of auto-replies: %d","Automatische Antworten abbestellt: %d","Réponses désactivées pour %d personnages","Respuestas desactivadas para %d personajes","Respostas desativadas para %d personagens","Risposte disattivate per %d personaggi","Автоответы отключены для %d персонажей","자동 답변을 거부한 캐릭터 %d명"},
  ["私聊发代码或名称查行情，如 300750、宁德时代、510300 或 NVDA。"]={"私聊發代碼或名稱查行情，如 300750、寧德時代、510300 或 NVDA。","Whisper a symbol or name for a quote, e.g. 300750, 510300, NVDA or NVIDIA.","Flüstere mir ein Kürzel oder einen Namen für den Kurs, z. B. 300750, 510300, NVDA oder NVIDIA.","Envoie un code ou un nom en message privé pour obtenir le cours, par ex. 300750, 510300, NVDA ou NVIDIA.","Susúrrame un código o nombre para consultar su precio, por ejemplo 300750, 510300, NVDA o NVIDIA.","Envie um código ou nome por sussurro para consultar o preço, como 300750, 510300, NVDA ou NVIDIA.","Sussurrami un codice o un nome per la quotazione, ad esempio 300750, 510300, NVDA o NVIDIA.","Для курса пришли в личку код или название, например 300750, 510300, NVDA или NVIDIA.","시세를 확인하려면 종목 코드나 이름을 귓속말로 보내세요. 예시 300750, 510300, NVDA, NVIDIA."},
  ["只私聊提问者。开启直接查价后，对方单独私聊“帮助”可看用法。"]={"只私聊提問者。開啟直接查價后，對方單獨私聊“幫助”可看用法。","Whispers only. Enable direct queries so players can whisper HELP for tips.","Nur Flüstern. Bei direkten Anfragen zeigt HILFE die Anleitung.","Réponse privée. Activez les demandes directes pour accepter le mot AIDE.","Solo susurros. Activa las consultas directas para responder a AYUDA.","Só sussurros. Ative consultas diretas para responder a AJUDA.","Solo sussurri. Abilita le richieste dirette per rispondere ad AIUTO.","Только личные ответы. При включённых запросах можно написать «помощь».","질문자에게만 귓속말합니다. 직접 문의를 켜면 ‘도움말’에 답합니다."},
}
I.mapChars("万与专业丛东丝两严个丰临为丽义乐乔乡书买争亏亚产亿仅从仑仓仪价众优会伟传伦体侨债储儿兑兖兰关兴养内冈写军农净准凤凯击划则刚创删别剑办务动励劲劳势区医华协单卖卧卫却厂压厦厨参双发变台叶号启吴响哔团园围国图圆场块坚坛垒垦墙壮声壳壶处备复头奋奥妆娱婴学宁宝实宠宫宽宾对导寿将尔尝层属屿岁岛岩岭峡嵘币帅师带帮广庄庆库应废开异张弹强当录彦徕态总恺悦悬戏战户执扬抚护报拟择换据携数斋断无旧时旷显晋晓晖暂术朴机权条来杨极构枪枫标树栖桥桩梦检楼榈横欢欧毕气汇汉汤没沧沪泸泽洁测济浔涛润涨渔温湾滚满滦滨潍潜澜灏灵灿炀炉炜点炼烁烧烨热爱状独狮猎猫玑玛玮环现珑琏琼瑶电畅疗盐盖盘矿码础硕确碱礼祯禄离种积称税稳竞笔筹简类粤粮红纤约级纪纬纯纳纵纸纺纽线组绅细织绍经绒结绘给络绝统继绩绪续绳维绸综绿缀缆缓编缘缤网罗翘联肃胀胜胶脉脑脱脸腾艺节芦芸苏苹荆荣药莱莲萤营萧蓝补装见观规觅视觉触誉计订认讯记许设访证识诊试诗诚话询该详语请诺读调谊谋谐谛谢谱贝贡财责贤败账货质购贵贷贸费贺赁资赋赐赛赞赢赣趋跃车轨轩转轮软轴轻载较辅辆辉辐输辽达迁过迈运还这进远连迟选逊递遥邮邺邻郑针钒钛钜钟钠钢钦钧钨钰钱钴钶钻钼钽钾铀铁铂铃铅铖铜铝铭银铸铺链铿销锁锂锅锆锈锋锌锐锗错锚锡锦键锴锶锻镁镇镑镜镭长门闪闭问闰间闻闽阀阅队阳阴阵际陆陇陕险随隐雾韦韩韬韵页顶顺顾顿颀领频颖题额风飘飞饭饮饰饲马驰驱驶驻驼驾驿骄骆验骏骐骑鱼鲁鲍鳌鸟鸡鸣鸥鸽鸿鹄鹅鹏鹞鹤鹭鹰麦黄齐齿龄龙","萬與專業叢東絲兩嚴個豐臨為麗義樂喬鄉書買爭虧亞產億僅從侖倉儀價眾優會偉傳倫體僑債儲兒兌兗蘭關興養內岡寫軍農凈準鳳凱擊劃則剛創刪別劍辦務動勵勁勞勢區醫華協單賣臥衛卻廠壓廈廚參雙發變臺葉號啟吳響嗶團園圍國圖圓場塊堅壇壘墾墻壯聲殼壺處備復頭奮奧妝娛嬰學寧寶實寵宮寬賓對導壽將爾嘗層屬嶼歲島巖嶺峽嶸幣帥師帶幫廣莊慶庫應廢開異張彈強當錄彥徠態總愷悅懸戲戰戶執揚撫護報擬擇換據攜數齋斷無舊時曠顯晉曉暉暫術樸機權條來楊極構槍楓標樹棲橋樁夢檢樓櫚橫歡歐畢氣匯漢湯沒滄滬瀘澤潔測濟潯濤潤漲漁溫灣滾滿灤濱濰潛瀾灝靈燦煬爐煒點煉爍燒燁熱愛狀獨獅獵貓璣瑪瑋環現瓏璉瓊瑤電暢療鹽蓋盤礦碼礎碩確堿禮禎祿離種積稱稅穩競筆籌簡類粵糧紅纖約級紀緯純納縱紙紡紐線組紳細織紹經絨結繪給絡絕統繼績緒續繩維綢綜綠綴纜緩編緣繽網羅翹聯肅脹勝膠脈腦脫臉騰藝節蘆蕓蘇蘋荊榮藥萊蓮螢營蕭藍補裝見觀規覓視覺觸譽計訂認訊記許設訪證識診試詩誠話詢該詳語請諾讀調誼謀諧諦謝譜貝貢財責賢敗賬貨質購貴貸貿費賀賃資賦賜賽贊贏贛趨躍車軌軒轉輪軟軸輕載較輔輛輝輻輸遼達遷過邁運還這進遠連遲選遜遞遙郵鄴鄰鄭針釩鈦鉅鐘鈉鋼欽鈞鎢鈺錢鈷鈳鉆鉬鉭鉀鈾鐵鉑鈴鉛鋮銅鋁銘銀鑄鋪鏈鏗銷鎖鋰鍋鋯銹鋒鋅銳鍺錯錨錫錦鍵鍇鍶鍛鎂鎮鎊鏡鐳長門閃閉問閏間聞閩閥閱隊陽陰陣際陸隴陜險隨隱霧韋韓韜韻頁頂順顧頓頎領頻穎題額風飄飛飯飲飾飼馬馳驅駛駐駝駕驛驕駱驗駿騏騎魚魯鮑鰲鳥雞鳴鷗鴿鴻鵠鵝鵬鷂鶴鷺鷹麥黃齊齒齡龍")
-- END generated SATLOOT locales
function I.apply(value)
  local code=I.alias[tostring(value or "auto"):lower()] or "auto"
  local game=GetLocale and GetLocale() or "zhCN"
  I.chosen=code
  if code=="auto" then code=I.alias[game:lower()] or "enUS" end
  for i,c in ipairs(I.options) do
    if c==code then I.active,I.column,I.nativeName=code,i-1,I.native[i]; break end
  end
end
I.apply("auto")
local function L(key)
  local cols=I.column>0 and I.words[key]
  return cols and cols[I.column] or key
end
ns.L=L
function I.owner()
  local id=UnitGUID("player")
  if not (issecretvalue and issecretvalue(id)) and type(id)=="string" and id~="" then return id end
end
function I.simplify(s)
  if not s:find("[\228-\233]") then return s end
  return (s:gsub("[\228-\233][\128-\191][\128-\191]",I.toSimp))
end
function I.display(s)
  local pre,key,post=s:match("^(|c%x%x%x%x%x%x%x%x)(.*)(|r)$")
  return pre and (pre..L(key)..post) or L(s)
end
function I.bind(widget,s)
  if s and s~="" then
    local raw=s:match("^|c%x%x%x%x%x%x%x%x(.*)|r$") or s
    if I.words[raw] then I.bindings[#I.bindings+1]={widget,s} end
  end
  widget:SetText(I.display(s or ""))
end
function I.rebind()
  for _,b in ipairs(I.bindings) do b[1]:SetText(I.display(b[2])) end
end
local internationalNames={NVDA="NVIDIA",AAPL="Apple",AMD="AMD",AMZN="Amazon",MSFT="Microsoft",
  GOOGL="Alphabet",GOOG="Alphabet",META="Meta",TSLA="Tesla",INTC="Intel",NFLX="Netflix",BABA="Alibaba",
  PDD="PDD",QQQ="Invesco QQQ",SPY="SPDR S&P 500",SOX="PHLX Semiconductor",IXIC="NASDAQ Composite",
  NDX="NASDAQ 100",DXY="US Dollar Index",SPX="S&P 500",DJI="Dow Jones",US10Y="US 10Y",XAUUSD="Gold",
  XAGUSD="Silver",TSM="TSMC",AVGO="Broadcom",PLTR="Palantir",COIN="Coinbase",DIS="Disney",V="Visa"}
local function displayName(stock)
  if stock.kind=="az" then return L(stock.name) end
  if I.active=="zhTW" then return (stock.name:gsub("[\228-\233][\128-\191][\128-\191]",I.toTrad)) end
  if I.column>1 and stock.kind=="world" then return internationalNames[stock.code] or stock.name end
  return stock.name
end

-- An already running client may still have the previous TOC in memory.
if not ns.latestQuote then
  ns.beginQuotes = function() end
  ns.latestQuote = function(ticker) return WoWStockQuoteCache[ticker] end
  ns.quoteStatus = function() return L("本次仍使用原有缓存，下次启动游戏识别按需模块。") end
end
local replyTag = "[SATLOOT行情]"
local legacyReplyTag = "[股票行情]"
local function localPrefix() return "|cff73dec1"..L(replyTag).." |r" end
local names, lookup, numbers, byName = {}, {}, {}, {}
local counts = {stock=0, etf=0, lof=0, fund=0, reit=0, bond=0, index=0, repo=0}
local catalogSize, startupQuotes = 0, 0
local replyGap, stockGap = 12, 60
local Watch = {}
local Replies = {}
local function normalize(text)
  -- Quoted exchange names sometimes use full-width ASCII (万科Ａ).
  return (text:gsub("\239\188[\129-\191]", function(s) return string.char(s:byte(3) - 96) end)
    :gsub("\239\189[\128-\158]", function(s) return string.char(s:byte(3) - 32) end)):lower()
end

-- Keep the full ticker as the key, including in the queue and cooldowns.
-- A bare code keeps its original A-share meaning. Ambiguous funds never
-- choose an issuer by file order. The two feeds for 沪深300 are equivalent.
local function register(map, key, ticker)
  local old = map[key]
  if old == nil or old == ticker then map[key] = ticker return end
  if old == false then return end
  local a, b = lookup[old].kind, lookup[ticker].kind
  if a == "stock" and b ~= "stock" then return end
  if b == "stock" and a ~= "stock" then map[key] = ticker return end
  if map == byName and a == "index" and b == "index" then
    local sh, sz = old, ticker
    if sh > sz then sh, sz = sz, sh end
    if sh:sub(1,5) == "sh000" and sz == "sz399" .. sh:sub(-3) then map[key] = sh return end
  end
  map[key] = false
end

for row in WoWStockSymbols:gmatch("[^\r\n]+") do
  local ticker, name, kind, aliases = row:match("^([a-z][a-z]%d%d%d%d%d%d)\t([^\t]+)\t?([a-z]*)\t?(.*)$")
  if ticker then
    lookup[ticker] = {ticker = ticker, name = name, kind = kind ~= "" and kind or "stock"}
    register(numbers, ticker:sub(3), ticker)
    register(byName, normalize(name), ticker)
    for alias in aliases:gmatch("[^,]+") do register(byName, normalize(alias), ticker) end
  end
end
for ticker, stock in pairs(lookup) do
  stock.code = (stock.kind == "index" or numbers[ticker:sub(3)] ~= ticker) and ticker:upper() or ticker:sub(3)
  counts[stock.kind] = (counts[stock.kind] or 0) + 1
  catalogSize = catalogSize + 1
  local quote = WoWStockQuoteCache and WoWStockQuoteCache[ticker]
  if type(quote) == "table" and type(quote.price) == "number" and quote.price > 0
    and type(quote.epoch) == "number" and quote.epoch > 0 then startupQuotes = startupQuotes + 1 end
end
-- International identifiers have their own namespace. Ordinary short English
-- words never enter the Chinese substring matcher or the domestic number map.
local World = {list={}, codes={}, aliases={}, words={}, exact={}}
for row in (WoWStockWorld or ""):gmatch("[^\r\n]+") do
  local key,code,name,unit,rule,aliases = row:match("^(us[a-z0-9]+)\t([A-Z0-9.]+)\t([^\t]+)\t(%a+)\t(%a+)\t(.*)$")
  if key then
    lookup[key]={ticker=key,code=code,name=name,kind="world",unit=unit,rule=rule,aliases=normalize(aliases)}
    World.list[#World.list+1]=key
    World.codes[code:lower()]=key
    local quote=WoWStockQuoteCache and WoWStockQuoteCache[key]
    if type(quote)=="table" and (tonumber(quote.price) or 0)>0 and (tonumber(quote.epoch) or 0)>0 then
      startupQuotes=startupQuotes+1
    end
    local function alias(value,chat)
      local token=normalize(value)
      register(World.aliases,token,key)
      if chat and token:find("[\128-\255]") and byName[token]==nil then
        -- Longest match wins, e.g. 纳斯达克综合指数 over 综合指数.
        register(byName,token,key)
      end
    end
    alias(name, unit~="etfUS" and unit~="etn")
    for a in aliases:gmatch("[^,]+") do alias(a,true) end
  end
end
WoWStockWorld=nil
do
  local ordered,first={},{}
  for _,code in ipairs({"nvda","qqq","ixic","ndx","sox","xauusd","dxy","us10y","spx","dji"}) do
    local k=World.codes[code]
    if k then ordered[#ordered+1]=k; first[k]=true end
  end
  for _,k in ipairs(World.list) do if not first[k] then ordered[#ordered+1]=k end end
  World.list=ordered
end
World.words.nvidia=World.codes.nvda
World.exact.nivida=World.codes.nvda
for name, ticker in pairs(byName) do
  local key = name:sub(1, 3)
  names[key] = names[key] or {}
  local exact = #name < 9 or (ticker and lookup[ticker].kind == "index"
    and not name:find("指数", 1, true) and not name:find("%d") and not name:find("指$"))
  table.insert(names[key], {code = ticker, name = name, exact = exact})
end
for _, group in pairs(names) do
  table.sort(group, function(a, b) return #a.name > #b.name end)
end
WoWStockSymbols = nil

-- Fictional identifiers are never resolved as bare domestic codes or as
-- locations in ordinary guild conversation. Only the server knows the feed.
local factions = {}
for i, name in ipairs({"暴风城商会","奥格瑞玛重工","铁炉堡矿业","达纳苏斯林业","幽暗城药业",
    "雷霆崖牧业","热砂财团","黑水海运","肯瑞托","银色黎明"}) do
  local ticker = string.format("az%03d",i)
  factions[i] = ticker
  lookup[ticker] = {ticker=ticker, code=ticker:upper(), kind="az", name=name}
  byName[name] = ticker
end

local function resolve(term)
  term = I.simplify(normalize(term)):gsub("^(%d%d%d%d%d%d)%.([a-z][a-z])$", "%2%1")
  local explicit=term:match("^%$(.+)") or term:match("^us:(.+)")
  if explicit then return World.codes[explicit] or World.words[explicit] end
  if lookup[term] then return term end
  if I.column>1 then
    for _,t in ipairs(factions) do if displayName(lookup[t]):lower()==term then return t end end
  end
  if numbers[term] ~= nil then return numbers[term] end
  if byName[term] ~= nil then return byName[term] end
  return World.codes[term] or World.aliases[term]
end

local function addMatch(matches, seen, code)
  if lookup[code] and not seen[code] and #matches < 3 then
    matches[#matches + 1] = code
    seen[code] = true
  end
end

local function worldMatches(plain, original, matches, seen)
  -- e.g. "黄金和美元指数". A game sentence such as "去挖黄金和铁矿"
  -- must never promote an ambiguous two-character word to a stock query.
  if plain:find("黄金",1,true) or plain:find("白银",1,true) then
    local parts=plain:gsub("和",","):gsub("与",","):gsub("、",",")
    local group={}
    for part in parts:gmatch("[^,]+") do
      local k=resolve(part:match("^%s*(.-)%s*$"))
      if not k or lookup[k].kind~="world" then group={} break end
      group[#group+1]=k
    end
    if #group>1 and #group<=3 then for _,k in ipairs(group) do addMatch(matches,seen,k) end end
  end
  if World.exact[plain] then addMatch(matches,seen,World.exact[plain]) end
  for start,word,finish in plain:gmatch("()([a-z0-9_]+%.?[a-z0-9_]*)()") do
    word=word:gsub("%.$","")
    local k=World.codes[word] or World.words[word]
    if k then
      local before=plain:sub(1,start-1)
      local marker=before:match("us:$") or before:match("%$$")
      local head=marker and before:sub(1,#before-#marker) or before
      local rule=lookup[k].rule
      if not head:find("[a-z0-9_$.]$") and not plain:sub(finish):find("^%.[a-z0-9_]")
          and (marker or rule=="word" or (rule=="solo" and original==lookup[k].code)) then
        addMatch(matches,seen,k)
      end
    end
  end
end

local function findMatches(message)
  if (issecretvalue and issecretvalue(message)) or type(message) ~= "string" then return {} end
  local plain = message:gsub("|H.-|h.-|h", " "):gsub("|[TA].-|[ta]", " ")
    :gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("^%s+", "")
  -- Other chat filters can prepend a level and zone to an outgoing quote.
  if plain:find(replyTag,1,true) or plain:find(legacyReplyTag,1,true)
    or plain:find("[SATLOOT]",1,true) then return {} end
  local original=plain:gsub("^%[%s*%d+%s*·[^%]]*%]%s*",""):gsub("https?://%S+"," "):gsub("%s+$", "")
  plain = I.simplify(normalize(original))
  local matches, seen = {}, {}
  for start, digits, finish in plain:gmatch("()(%d+)()") do
    if #digits == 3 and start>2 and plain:sub(start-2,start-1)=="az"
        and not plain:sub(1,start-3):find("[a-z0-9_$]$") and not plain:sub(finish,finish):find("[a-z_]") then
      addMatch(matches,seen,"az"..digits)
    elseif #digits == 6 and not plain:sub(finish, finish):find("[a-z_]") then
      local before = plain:sub(1, start - 1)
      local market = before:match("([a-z][a-z])$") or ""
      local head = before:sub(1, #before - #market)
      local tail = plain:sub(finish)
      local suffix = tail:match("^%.([a-z][a-z])")
      if tail:find("^%.[a-z]") and (not suffix or market ~= "" or tail:sub(4,4):find("[a-z0-9_]")) then
        market = "invalid"
      elseif suffix then
        market = suffix
      end
      if not head:find("[a-z0-9_$]$") and not head:find("us:$") then
        addMatch(matches, seen, resolve(market .. digits))
      end
    end
  end
  worldMatches(plain,original,matches,seen)
  local pos = 1
  while pos <= #plain and #matches < 3 do
    local found
    local group = names[plain:sub(pos, pos + 2)]
    if group then
      for _, stock in ipairs(group) do
        local name = stock.name
        if (not stock.exact or plain == name) and plain:sub(pos, pos + #name - 1) == name then
          local tail = plain:sub(pos + #name, pos + #name + 3)
          if stock.code and not tail:find("^etf") and not tail:find("^lof") and not tail:find("^reit") then
            addMatch(matches, seen, stock.code)
          end
          found = #name
          break
        end
      end
    end
    pos = pos + (found or 1)
  end
  return matches
end

local function annotate(_, event, message, ...)
  if event == "CHAT_MSG_GUILD" then
    if WoWStockVoiceSettings.hideGuildLinks then return end
  elseif event == "CHAT_MSG_WHISPER" then
    if not WoWStockVoiceSettings.whisperLinks then return end
  elseif event == "CHAT_MSG_CHANNEL" then
    if not WoWStockVoiceSettings.public then return end
  elseif not WoWStockVoiceSettings.groups then
    return
  end
  local matches = findMatches(message)
  if #matches == 0 then return end
  for _, code in ipairs(matches) do
    message = message .. " |Hwowstockvoice:" .. code .. "|h|cff73dec1〔"..L("行情").."〕|r|h"
  end
  return false, message, ...
end

local function azDay(now) return now - now % 86400 end
local function afterClose(stock,quote,now)
  if not stock or stock.kind=="az" or stock.kind=="world" or not quote or not quote.epoch then return false end
  local midnight=now-(now+28800)%86400
  -- Require an actual same-day, post-auction quote: a frozen intraday
  -- quote must retain its stale warning after the session ends.
  local endMinute=stock.kind=="stock" and 900 or 930
  return now>=midnight+endMinute*60 and quote.epoch>=midnight+endMinute*60 and quote.epoch<=now
end
local feedNames = {"Tencent","Eastmoney","ECB","Bank of Canada","US Treasury"}
local function dailySource(q)
  return q.sourceId==3 or q.sourceId==4 or q.sourceId==5
end
local function quoteLabel(quote, now, stock)
  if dailySource(quote) then return L("日度参考") end
  if stock and stock.kind=="az" then
    return quote.server and quote.epoch==azDay(now) and L("每日定价") or L("上期定价（停用）")
  end
  if afterClose(stock,quote,now) then return L("收盘后报价") end
  local age = now - (quote.epoch or 0)
  if age >= -60 and age <= 180 then return L("行情") end
  if age > 180 and age < 3600 then
    return string.format(L("缓存价（%d分%02d秒前）"), math.floor(age / 60), age % 60)
  end
  return L("最近报价")
end

local function priceText(stock, price, short)
  if stock.kind=="world" then
    local unit=stock.unit
    if unit=="points" then return string.format(L("%.2f 点"),price) end
    if unit=="yield" then return string.format("%.3f%%",price) end
    if unit=="fx" then return string.format("%.5f",price) end
    if short then return string.format(unit=="gas" and "$%.3f" or "$%.2f",price) end
    if unit=="metal" then return string.format(L("%.2f 美元/盎司"),price) end
    if unit=="oil" then return string.format(L("%.2f 美元/桶"),price) end
    if unit=="gas" then return string.format(L("%.3f 美元/百万英热单位"),price) end
    return string.format(L("%.2f 美元"),price)
  end
  if stock.kind == "az" then return string.format(L("%.4f 模拟金"),price) end
  if stock.kind == "index" then return string.format(L("%.2f 点"), price) end
  if stock.kind == "repo" then return string.format(L("年化 %.3f%%"), price) end
  return string.format(stock.kind == "stock" and L("%.2f 元") or L("%.3f 元"), price)
end

local function changeText(stock, change, short)
  if stock.unit=="yield" then return string.format(short and "%+.1fbp" or L("%+.1f 基点"),change) end
  return string.format("%+.2f%%",change)
end

local function quoteText(code, automatic, now)
  local stock = lookup[code]
  local quote = stock and ns.latestQuote(stock.ticker, now)
  if not quote then return end
  if automatic and (not quote.epoch or quote.epoch <= 0 or quote.epoch > now + 60) then return end
  if automatic and stock.kind=="world" and now-quote.epoch>7*86400 then return end
  local label = quoteLabel(quote, now, stock)
  local source = quote.server and "" or L(" · 本机补查")
  if feedNames[quote.sourceId] then source=" · "..feedNames[quote.sourceId] end
  if dailySource(quote) then
    return string.format("%s %s · %s %s · %s · %s%s",displayName(stock),stock.code,label,
      priceText(stock,quote.price),changeText(stock,quote.change),quote.time:sub(1,10),source)
  end
  if stock.kind=="az" then
    if quote.epoch~=azDay(now) or not quote.server then
      return L("[艾泽拉斯模拟] ") .. displayName(stock) .. " " .. stock.code .. L("，等待今日定价，旧价已停用。")
    end
    return string.format(L("[艾泽拉斯模拟] %s %s，%s %s，较上期 %+.2f%%（北京时间 %s）"),
      displayName(stock),stock.code,label,priceText(stock,quote.price),quote.change,quote.time)
  end
  return string.format(L("%s %s，%s %s，%s（北京时间 %s）%s"),
    displayName(stock), stock.code, label, priceText(stock, quote.price), changeText(stock,quote.change), quote.time, source)
end

local function chatLine(text)
  local chat = SELECTED_CHAT_FRAME or DEFAULT_CHAT_FRAME
  if chat and chat.AddMessage then
    chat:AddMessage(text)
  else
    print(text)
  end
end

local function localNotice(text)
  chatLine(localPrefix() .. text)
end

local function check(ok, text)
  local mark = ok and "Ready:14:14|t|cff63eb83" or "NotReady:14:14|t|cffff8279"
  return "|TInterface\\RaidFrame\\ReadyCheck-" .. mark .. text .. "|r"
end

local function loadedNotice()
  local state, enabled = Replies.status("GUILD")
  chatLine(L("|cff73dec1SATLOOT 行情 v") .. version .. "|r  " .. check(true, L("插件已加载"))
    .. "  " .. check(enabled, L("公会自动回复") .. state) .. "  " .. Replies.summary(true) .. L(" · 只私聊提问者"))
  chatLine(string.format(L("|cffffd36a名录 %d|r  A股 %d · ETF %d · LOF %d · REITs %d"),
    catalogSize, counts.stock, counts.etf, counts.lof, counts.reit))
  chatLine(string.format(L("可转债 %d · 指数 %d · 逆回购 %d · 其他基金 %d · 海外 %d (/wst us)"),
    counts.bond, counts.index, counts.repo, counts.fund,#World.list))
  chatLine(check(startupQuotes > 0, L("启动时本地报价 ") .. startupQuotes .. L(" 条"))
    .. L("  |cff73dec1/wstock 面板 · /wst az 交易所 · /wst help 命令|r"))
end

-- The route controls who can ask. A response always goes to one player,
-- even for retries and drafts. Never fall back to the source channel.
do
  local R = Replies
  local order = {"GUILD","PARTY","RAID","WHISPER"}
  local routes = {
    GUILD={label="公会",field="sender"},
    PARTY={label="小队",field="partySender"},
    RAID={label="团队",field="raidSender"},
    WHISPER={label="私聊",field="whisperSender"}
  }
  R.events = {
    CHAT_MSG_GUILD="GUILD", CHAT_MSG_PARTY="PARTY", CHAT_MSG_PARTY_LEADER="PARTY",
    CHAT_MSG_RAID="RAID", CHAT_MSG_RAID_LEADER="RAID", CHAT_MSG_WHISPER="WHISPER"
  }
  local note = " · 回复“关闭”停用所有频道对你的自动回复，回“开启”恢复"
  -- A help request has its own queue key and never reads a quote module.
  local helpCode = ":help"
  local helpText = "私聊发代码或名称查行情，如 300750、宁德时代、510300 或 NVDA。"
  local helpWords = {["帮助"]=true,["幫助"]=true,help=true,hilfe=true,aide=true,
    ayuda=true,ajuda=true,aiuto=true,["помощь"]=true,["Помощь"]=true,
    ["ПОМОЩЬ"]=true,["도움말"]=true}
  local lastSend, cooldown, blocked = 0, {}, {}
  local queue = {}
  local scheduled, pending, waiting, lastDecision
  local function enabled(ch)
    local owner=WoWStockVoiceSettings[routes[ch].field]
    return owner and owner==I.owner()
  end
  function R.status(ch)
    if not enabled(ch) then return L("未开启"),false,WoWStockVoiceSettings[routes[ch].field]~=nil end
    if blocked[ch] then return L("客户端已暂停"),false end
    return L("已开启"),true
  end
  function R.summary(skipGuild)
    local t={}
    for _,ch in ipairs(order) do
      if ch~="GUILD" or not skipGuild then
        local on=enabled(ch)
        local source=ch=="WHISPER" and L("密我查价") or L(routes[ch].label)
        t[#t+1]=source..(on and (blocked[ch] and L("暂停") or L("开")) or L("关"))
      end
    end
    return table.concat(t," · ")
  end
  function R.details()
    -- GUID entries and name-only opt-outs are true. Full-name aliases point
    -- at the GUID and must not be counted as an additional character.
    local count=0
    for _,value in pairs(WoWStockVoiceSettings.replyOptOut or {}) do
      if value==true then count=count+1 end
    end
    localNotice(string.format(L("已对 %d 个角色停用自动回复"),count))
    if lastDecision then localNotice(L("最近处理 ")..lastDecision..L(" · 排队 ")..#queue..L(" 条")) end
  end
  local recentText, recentLabel
  function R.attachResult(label)
    recentLabel=label
    if recentText then label:SetText(recentText) end
  end
  local function decision(ch,code,reason)
    local source=date("!%H:%M:%S",GetServerTime()+28800).." "..L(routes[ch].label).." · "
    local label=code==helpCode and L("查价帮助") or lookup[code].code
    local full=code==helpCode and label or (displayName(lookup[code]).." "..label)
    lastDecision=source..full.." · "..reason
    recentText=L("最近处理  ")..source..label.." · "..reason
    if recentLabel then recentLabel:SetText(recentText) end
  end
  local function safeString(value)
    return (not issecretvalue or not issecretvalue(value)) and type(value)=="string" and value~=""
  end
  -- Keep the original name for delivery. Compare full realm-qualified names
  -- when a client omits the GUID on an event (notably outgoing whispers).
  local function nameKey(name)
    if not safeString(name) or #name>128 or name:find("[|/%c]") then return end
    -- Forever supplies "given surname" or "given surname-realm". The space
    -- is part of the recipient. Do not strip it or reduce to the first name.
    local short,server=name:match("^([^-]+)%-(.*)$")
    if name:sub(1,1)=="-" or (server and (server=="" or server:find("%s") or server:sub(1,1)=="-")) then return end
    local full=short or name
    if full:find("%s") and not full:match("^%S+ %S+$") then return end
    if not server then
      local realm=(GetNormalizedRealmName and GetNormalizedRealmName()) or (GetRealmName and GetRealmName()) or ""
      name=name.."-"..realm:gsub("%s+","")
    end
    return "name:"..name:lower()
  end
  local function identity(name,guid)
    local key=nameKey(name)
    if not key then return end
    if not safeString(guid) or not guid:match("^Player%-") then guid=nil end
    return {key=key,guid=guid,name=name}
  end
  local function isPlayer(person)
    local owner=I.owner()
    if person.guid and owner then return person.guid==owner end
    -- Some clients omit the sender GUID. Match complete names (including
    -- Forever surnames and realm), never just the first word of a name.
    if GetUnitName and nameKey(GetUnitName("player",true))==person.key then return true end
    if UnitFullName then
      local name,realm=UnitFullName("player")
      if safeString(name) then
        if safeString(realm) then name=name.."-"..realm:gsub("%s+","") end
        if nameKey(name)==person.key then return true end
      end
    end
    return nameKey(UnitName("player"))==person.key
  end
  local function muted(person)
    local m=WoWStockVoiceSettings.replyOptOut
    if not m then return false end
    local alias=m[person.key]
    return (person.guid and m[person.guid]) or alias==true
      or (alias and (not person.guid or alias==person.guid))
  end
  local function discard(test)
    for i=#queue,1,-1 do if test(queue[i]) then table.remove(queue,i) end end
    if #queue==0 then scheduled=nil end
    if pending and test(pending) then pending=nil end
    if waiting and test(waiting) then waiting=nil end
  end
  local function preference(person,off)
    local cfg=WoWStockVoiceSettings
    local m=cfg.replyOptOut or {}
    if off then
      if person.guid then m[person.guid]=true end
      m[person.key]=person.guid or m[person.key] or true
      cfg.replyOptOut=m
      -- Remove this person's requests even if they immediately opt back in.
      discard(function(item) return muted(item.target) end)
    else
      local guid=person.guid or m[person.key]
      if type(guid)=="string" then
        m[guid]=nil
        for key,value in pairs(m) do if value==guid then m[key]=nil end end
      end
      if m[person.key]==true then m[person.key]=nil end
      if not next(m) then cfg.replyOptOut=nil end
    end
  end
  local function covers(scope,ch)
    return scope=="ALL" or scope==ch or (scope=="PRIVATE" and ch~="WHISPER")
  end
  function R.set(ch,on)
    local player=I.owner()
    if on and not player then localNotice(L("角色信息尚未就绪。")); return end
    for _,key in ipairs(order) do
      if covers(ch,key) then
        WoWStockVoiceSettings[routes[key].field]=on and player or nil
        blocked[key]=nil
      end
    end
    if not on then discard(function(item) return covers(ch,item.ch) end) end
    local from=ch=="ALL" and L("全部来源") or ch=="PRIVATE" and L("公会、小队、团队") or L(routes[ch].label)
    localNotice(from..L("查价")..(on and L("已开启，只私聊提问者。") or L("已关闭。")))
    if Watch.update then Watch.update() end
  end
  function R.command(command)
    if command=="auto on" then R.set("GUILD",true); return true end
    if command=="auto off" then R.set("ALL",false); return true end
    local name,state=command:gsub("^auto%s+",""):match("^(%a+)%s+(%a+)$")
    local ch=name and name:upper()
    if (ch=="ALL" or ch=="PRIVATE" or routes[ch]) and (state=="on" or state=="off") then
      R.set(ch,state=="on")
      return true
    end
  end
  local function currentGuild()
    return GetGuildInfo and GetGuildInfo("player") or nil
  end
  local function inContext(item)
    if item.ch=="GUILD" then return (not IsInGuild or IsInGuild()) and item.guild==currentGuild() end
    if item.ch=="RAID" then return not IsInRaid or IsInRaid() end
    if item.ch=="PARTY" then return not IsInGroup or IsInGroup() end
    return item.ch=="WHISPER" and item.target~=nil
  end
  function R.groupChanged()
    -- Never let a queued party/raid request follow us into another group.
    discard(function(item) return item.ch=="PARTY" or item.ch=="RAID" end)
  end
  local function outgoing(item,auto,now)
    local text=item.code==helpCode and L(helpText) or quoteText(item.code,auto,now)
    if not text then return end
    -- Leave the complete opt-out instructions intact on long UTF-8 names.
    local replyPrefix=L(replyTag).." "
    local suffix=L(note)
    if item.code~=helpCode and #replyPrefix+#text+#suffix>255 then
      local first,last=text:find(displayName(lookup[item.code]).." ",1,true)
      if first then text=text:sub(1,first-1)..text:sub(last+1) end
    end
    text=replyPrefix..text..suffix
    if #text<=255 then return text end
  end
  local function fullNameDraft(target,text)
    -- A slash string can split the full name at its internal space. Only
    -- fill a native whisper edit box after verifying the entire recipient.
    local chat=ChatFrameUtil or {}
    local tell=chat.SendTell or ChatFrame_SendTell
    if not tell then return false end
    tell(target.name)
    local active=chat.GetActiveWindow or ChatEdit_GetActiveWindow
    local box=active and active() or ACTIVE_CHAT_EDIT_BOX
    if not box then return false end
    local kind=box.GetChatType and box:GetChatType() or box:GetAttribute("chatType")
    if not safeString(kind) or kind~="WHISPER" then return false end
    local function recipient()
      return box.GetTellTarget and box:GetTellTarget() or box:GetAttribute("tellTarget")
    end
    if nameKey(recipient())~=target.key then
      if box.SetTellTarget then box:SetTellTarget(target.name)
      else box:SetAttribute("tellTarget",target.name) end
      local update=box.UpdateHeader or chat.UpdateHeader or ChatEdit_UpdateHeader
      if not update then return false end
      update(box)
    end
    if nameKey(recipient())~=target.key then return false end
    box:SetText(text)
    return true
  end
  function R.draft(term)
    local item=pending
    if not item or not enabled(item.ch) or not inContext(item) or isPlayer(item.target) or muted(item.target) then
      localNotice(L("没有可私聊的提问者。"))
      return
    end
    if term then
      local code=resolve(term)
      if code==false then localNotice(L("有多个同名品种，请指定六位代码或带交易所的代码。")); return end
      item=code and {code=code,target=item.target}
    end
    local text=item and outgoing(item,false,GetServerTime())
    if not text then localNotice(L("当前没有可准备的报价。")); return end
    if item.target.name:find(" ",1,true) then
      local ok,filled=pcall(fullNameDraft,item.target,text)
      if not ok or not filled then localNotice(L("无法确认私聊全名，未填入报价。")) end
    else
      local open=ChatFrame_OpenChat or (ChatFrameUtil and ChatFrameUtil.OpenChat)
      if open then open("/w "..item.target.name.." "..text) else localNotice(L("当前客户端无法访问此聊天功能。")) end
    end
  end
  local function block(item,why)
    if waiting~=item then return end
    local ch=item.ch
    blocked[ch]=true
    discard(function(q) return q.ch==ch end)
    pending=item
    decision(ch,item.code,why)
    localNotice(why..L(" 输入 /wst reply 准备私聊草稿，按回车确认。"))
    if Watch.update then Watch.update() end
  end
  function R.blockedAction()
    if waiting then block(waiting,L("客户端阻止了自动私聊，已暂停此来源。")) end
  end
  local function send(item,text,now)
    local ch=item.ch
    local api=(C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
    item.text=text
    waiting,pending=item,item
    lastSend=now
    for key,stamp in pairs(cooldown) do if now-stamp>=stockGap then cooldown[key]=nil end end
    cooldown[item.key]=now
    decision(ch,item.code,L("已尝试发送，等待私聊回显"))
    local ok,result=pcall(api,text,"WHISPER",nil,item.target.name)
    if not ok or result==false then
      block(item,L("客户端未接受私聊，已暂停此来源。"))
    elseif waiting==item and C_Timer and C_Timer.After then
      C_Timer.After(8,function()
        if waiting~=item then return end
        -- An unreachable recipient must not silence everyone else.
        discard(function(q) return q.target.key==item.target.key end)
        pending=item
        decision(ch,item.code,L("没有收到私聊回显，已取消该玩家的排队"))
        localNotice(L("没有收到私聊回显，未向频道补发。输入 /wst reply 可准备私聊草稿。"))
      end)
    end
  end
  local function attempt(item,now)
    local ch=item.ch
    if blocked[ch] or not enabled(ch) or isPlayer(item.target) or muted(item.target) then return end
    if now-item.at>45 or not inContext(item) then
      decision(ch,item.code,L("等待过久或频道已变更，已取消"))
      return
    end
    local text=outgoing(item,true,now)
    if not text then decision(ch,item.code,L("暂无可用报价")); return end
    send(item,text,now)
    return true
  end
  local function drain()
    if scheduled or #queue==0 then return end
    local now=GetServerTime()
    local delay=lastSend+replyGap-now
    if delay>0 then
      local ticket={}
      scheduled=ticket
      C_Timer.After(delay,function()
        if scheduled~=ticket then return end
        scheduled=nil
        drain()
      end)
      return
    end
    while #queue>0 do
      local item=table.remove(queue,1)
      if attempt(item,now) then drain(); return end
    end
  end
  local function request(ch,person,code,now)
    local key=person.key..":"..code
    local remaining=(cooldown[key] or 0)+stockGap-now
    if remaining>0 then
      return false,(code==helpCode and L("帮助冷却还剩 ") or L("同股冷却还剩 "))..remaining..L(" 秒")
    end
    for _,item in ipairs(queue) do
      if item.key==key then return false,L("已在等待队列中，合并重复请求") end
    end
    local item={ch=ch,key=key,code=code,at=now,target=person,
      guild=ch=="GUILD" and currentGuild() or nil}
    if #queue==0 and now-lastSend>=replyGap then return attempt(item,now),L("暂无可用报价") end
    if #queue>=3 then return false,L("等待队列已满") end
    if not (C_Timer and C_Timer.After) then return false,L("客户端无法安排延迟回复") end
    queue[#queue+1]=item
    decision(ch,code,L("已排队，等待发言间隔"))
    localNotice((code==helpCode and L("查价帮助") or displayName(lookup[code]))..L(" 已排队，将私聊提问者。"))
    drain()
    return true
  end
  function R.receive(event,message,sender,guid)
    if not safeString(message) then return end
    local inform=event=="CHAT_MSG_WHISPER_INFORM"
    local ch=R.events[event]
    if not inform and not ch then return end
    local person=identity(sender,guid)
    if not person then
      if ch and enabled(ch) then
        local code=findMatches(message)[1]
        if code then decision(ch,code,L("无法确认提问者全名，已跳过")) end
      end
      return
    end
    if inform then
      if waiting and waiting.target.key==person.key and message:find(waiting.text,1,true) then
        decision(waiting.ch,waiting.code,L("已收到私聊回显"))
        waiting=nil
      end
      return
    end
    -- WHISPER_INFORM above identifies the recipient, so handle it first.
    -- Chat links are made by a separate filter and stay visible to the author.
    if isPlayer(person) then return end
    -- Recognize only a stand-alone command, never a sentence or our footer.
    local cmd=message:gsub("|c%x%x%x%x%x%x%x%x",""):gsub("|r","")
      :gsub("^%s*%[%s*%d+%s*·[^%]]*%]",""):match("^%s*(.-)%s*$")
    local stop=cmd=="关闭" or cmd=="關閉" or (ch=="WHISPER" and cmd:upper()=="STOP")
    if stop or cmd=="开启" or cmd=="開啟" or (ch=="WHISPER" and cmd:upper()=="START") then
      preference(person,stop)
      return
    end
    if muted(person) or not enabled(ch) or blocked[ch] then return end
    if ch=="WHISPER" and helpWords[cmd:lower()] then
      local ok,reason=request(ch,person,helpCode,GetServerTime())
      if not ok and not blocked[ch] then decision(ch,helpCode,reason) end
      return
    end
    local matches=findMatches(message)
    if #matches==0 then return end
    local now=GetServerTime()
    local handled,reason=false,nil
    for _,code in ipairs(matches) do
      if handled and (lookup[matches[1]].kind~="world" or lookup[code].kind~="world") then break end
      local ok,why=request(ch,person,code,now)
      if blocked[ch] then return end
      if ok then handled=true elseif not reason then reason=why end
    end
    if not handled and reason then
      decision(ch,matches[1],reason)
    end
  end
end

local function showQuote(code, owner)
  local stock = lookup[code]
  if not stock then return end
  local read = owner and ns.cachedQuote or ns.latestQuote
  local quote = read(stock.ticker, GetServerTime())
  GameTooltip:SetOwner(owner or UIParent, owner and "ANCHOR_RIGHT" or "ANCHOR_CURSOR")
  GameTooltip:SetText(displayName(stock) .. " " .. stock.code, 0.45, 0.87, 0.76)
  if quote then
    local label = quoteLabel(quote, GetServerTime(), stock)
    GameTooltip:AddLine(string.format("%s %s · %s", label, priceText(stock, quote.price), changeText(stock,quote.change)), 1, 1, 1)
    local at = dailySource(quote) and quote.time:sub(1,10) or L("行情时间（北京时间） ") .. quote.time
    GameTooltip:AddLine(at .. (feedNames[quote.sourceId] and " · "..feedNames[quote.sourceId] or ""), 0.85, 0.85, 0.85)
    if not quote.server then GameTooltip:AddLine(L("来源：本机补查"), 0.85, 0.85, 0.85) end
  else
    GameTooltip:AddLine(L("当前快照没有该品种的报价。"), 1, 1, 1, true)
  end
  if stock.kind=="world" then
    local hint=stock.rule=="word" and stock.code or stock.rule=="solo" and (L("单发 ")..stock.code..L(" 或 $")..stock.code) or ("$"..stock.code..L(" 或 US:")..stock.code)
    GameTooltip:AddLine(L("聊天查询  ")..hint,0.48,0.87,0.78,true)
  end
  GameTooltip:AddLine(ns.quoteStatus(), 0.8, 0.8, 0.8, true)
  if not owner then GameTooltip:AddLine(L("Shift+左键点击〔行情〕加入自选  ·  /wstock 打开面板"), 0.48, 0.87, 0.78, true) end
  GameTooltip:Show()
end

-- The local paper ledger stores integer millionths of a simulated coin.
-- No account or order ever leaves the character's local SavedVariables.
local Paper = {}
do
  local unit, initial = 1000000, 100000000000
  function Paper.account()
    local guid = UnitGUID("player")
    if (issecretvalue and issecretvalue(guid)) or not guid then return end
    local cfg = WoWStockVoiceSettings
    cfg.paper = cfg.paper or {}
    if not cfg.paper[guid] then
      cfg.paper[guid] = {cash=initial, positions={}, history={}, realized=0}
    end
    return cfg.paper[guid], guid
  end
  function Paper.money(value)
    if value==nil then return "--" end
    if value%10000==0 then return string.format("%.2f",value/unit) end
    return (string.format("%.6f",value/unit):gsub("0+$",""))
  end
  function Paper.total(value)
    return value and string.format("%.2f",value/unit) or "--"
  end
  function Paper.prices(ticker, now)
    if not lookup[ticker] or lookup[ticker].kind~="az" then return end
    local q = ns.cachedQuote and ns.cachedQuote(ticker,now) or WoWStockQuoteCache[ticker]
    if not q or not q.server or not q.epoch or q.epoch<=0 or q.epoch>now+5 or not q.price or q.price<=0 then return end
    local mid = math.floor(q.price*unit + 0.5)
    local half = math.floor(mid/1000+0.5)
    if mid<=half or half<1 then return end
    return {mid=mid,buy=mid+half,sell=mid-half,epoch=q.epoch,change=q.change,fresh=q.epoch==azDay(now)}
  end
  function Paper.ready(now)
    for _,ticker in ipairs(factions) do
      local p=Paper.prices(ticker,now)
      if not p or not p.fresh then return false end
    end
    return true
  end
  function Paper.value(account, now)
    local net, old = account.cash, false
    for ticker, pos in pairs(account.positions) do
      local p = Paper.prices(ticker,now)
      if not p then return nil, true end
      old = old or not p.fresh
      net = net + pos.qty*p.sell
    end
    return net, old
  end
  function Paper.prepare(ticker, side, now)
    if side~="buy" and side~="sell" then return end
    local p = Paper.prices(ticker,now)
    if not p or not p.fresh or not Paper.ready(now) then return nil,L("等待今日定价，旧报价禁止交易。") end
    local a, guid = Paper.account()
    if not a then return nil,L("角色信息尚未就绪。") end
    if side=="sell" and not a.positions[ticker] then return nil,L("没有可卖出的持仓。") end
    return {ticker=ticker,side=side,price=p[side],epoch=p.epoch,owner=guid}
  end
  function Paper.settle(order, qty, now)
    if not order or order.done then return false,L("请重新选择买价或卖价。") end
    if not qty or qty<1 or qty>9999999 or qty~=math.floor(qty) then return false,L("请输入 1 至 9999999 的整数数量。") end
    local trade, err = Paper.prepare(order.ticker,order.side,now)
    if not trade then return false,err end
    if trade.owner~=order.owner or trade.price~=order.price or trade.epoch~=order.epoch then
      return false,L("报价或角色已变更，请重新选价确认。")
    end
    local a, ticker = Paper.account(), trade.ticker
    local cost = qty*trade.price
    local pos = a.positions[ticker] or {qty=0, cost=0}
    local buy = trade.side=="buy"
    if buy and cost>a.cash then return false,L("可用模拟金币不足。") end
    if not buy and qty>pos.qty then return false,L("可卖数量不足。") end
    if cost>9e15 or a.cash+cost>9e15 or pos.cost+cost>9e15 then return false,L("金额超出可结算范围。") end
    order.done = true
    local realized = 0
    if buy then
      a.cash = a.cash-cost
      pos.qty, pos.cost = pos.qty+qty, pos.cost+cost
      a.positions[ticker] = pos
    else
      local basis = qty==pos.qty and pos.cost or math.floor(pos.cost/pos.qty*qty+0.5)
      a.cash = a.cash+cost
      pos.qty,pos.cost = pos.qty-qty,pos.cost-basis
      if pos.qty==0 then a.positions[ticker]=nil end
      realized = cost-basis
      a.realized = a.realized+realized
    end
    table.insert(a.history,1,{ticker=ticker, side=trade.side, qty=qty, price=trade.price,
      amount=cost, at=now, quoted=trade.epoch, realized=realized})
    if #a.history>50 then table.remove(a.history) end
    return true,(buy and L("模拟买入 ") or L("模拟卖出 ")) .. displayName(lookup[ticker]) .. " × " .. qty ..
      L("，成交 ") .. Paper.money(cost) .. L(" 模拟金，手续费 0。")
  end
end

-- Private watchlist. Keep it in the already registered main Lua file so an
-- existing client can pick it up on /reload without discovering another TOC.
do
  local W = Watch
  local db, orb, card, panel
  local selected, hits, page, compactPage = {}, nil, 1, 1
  local realList, azList = {}, {}
  local rowsPerPage, compactSize, exchangeRows = 10, 6, 10
  local repaint, openPanel, showCard, placeCard, resetPositions, pin
  local pending, hovered, dragging = nil, false, nil
  local overPreview,leaveTicket=false,nil
  local suppressOrbHover=false
  local recoveredHidden = false
  local teal, gold, white, dim = "71e2ce", "f6cf83", "f0f4f8", "aab9c7"
  local up, down, stale = "ff7771", "57dc9c", "ffc170"
  local function ink(hex, text) return "|cff" .. hex .. text .. "|r" end
  local function bj(t, fmt) return date("!" .. (fmt or "%H:%M"), t + 28800) end
  local function visible(f) return f and f:IsShown() end
  local function trim(s) return s:match("^%s*(.-)%s*$") end
  local function pages(n, size) return math.max(1, math.ceil(n / size)) end
  local function indexList()
    selected, realList, azList = {}, {}, {}
    for i, ticker in ipairs(db.list) do
      selected[ticker] = i
      local list=lookup[ticker].kind=="az" and azList or realList
      list[#list+1]=ticker
    end
  end

  function W.init()
    if db then return end
    local saved = WoWStockVoiceSettings.watch
    db = type(saved) == "table" and saved or {}
    WoWStockVoiceSettings.watch = db
    local clean = {}
    if type(db.list) == "table" then
      for _, ticker in ipairs(db.list) do
        if type(ticker) == "string" and lookup[ticker] and not selected[ticker] then
          clean[#clean+1], selected[ticker] = ticker, #clean + 1
        end
      end
    end
    db.list = clean
    indexList()
    db.fontSize=math.min(13,math.max(10,math.floor(tonumber(db.fontSize) or 11)))
    db.flight, db.boat, db.craft = db.flight ~= false, db.boat == true, db.craft == true
    db.hidden, db.pinned = db.hidden == true, db.pinned == true
    db.orbLocked = db.orbLocked ~= false
    -- 1.6.0's status-looking toolbar control hid both views in one click.
    -- Restore those hidden views once. Respect later explicit /wst hide.
    if db.hidden and db.hideConfirmed~=true then
      db.hidden, db.pinned = false, true
      recoveredHidden = true
    end
  end

  -- Only an explicit search scans the directory. In chat ambiguous terms
  -- continue to be ignored. Here each exchange is a separate candidate.
  local function search(term)
    term = I.simplify(normalize(trim(term)))
    if term == "" then return nil end
    if term=="海外" or term=="全球" or term=="us" or term=="global" or term==L("海外"):lower() then return World.list end
    local group=({["美股"]=" equity adr ",["美股etf"]=" etfUS etn ",["中概股"]=" adr ",
      equities=" equity adr ",etfusa=" etfUS etn ",bonds=" yield ",indices=" points ",fx=" fx ",
      commodities=" metal gas oil ",["美债"]=" yield ",["海外指数"]=" points ",["外汇"]=" fx ",["商品"]=" metal gas oil "})[term]
    if group then
      local result={}
      for _,k in ipairs(World.list) do
        if group:find(" "..lookup[k].unit.." ",1,true) then result[#result+1]=k end
      end
      return result
    end
    local exact, prefixMatches, other = resolve(term), {}, {}
    if exact and lookup[exact].kind=="az" then return nil,exact end
    local result = exact and {exact} or {}
    for ticker, stock in pairs(lookup) do
      if ticker ~= exact and stock.kind~="az" then
        local name, digits = stock.name:lower(), ticker:sub(3)
        local a, b, c = name:find(term,1,true), digits:find(term,1,true), ticker:find(term,1,true)
        if a == 1 or b == 1 or c == 1 then prefixMatches[#prefixMatches+1] = ticker
        elseif a or b or (stock.kind=="world" and displayName(stock):lower():find(term,1,true)) or (stock.aliases and stock.aliases:find(term,1,true)) then other[#other+1] = ticker end
      end
    end
    for _, group in ipairs({prefixMatches, other}) do
      table.sort(group)
      for _, ticker in ipairs(group) do result[#result+1] = ticker end
    end
    return result
  end

  local function change(ticker, op)
    if not lookup[ticker] then return end
    local i = selected[ticker]
    if op == "add" then
      if i then return false end
      table.insert(db.list, ticker)
    elseif not i then return false
    elseif op == "del" then table.remove(db.list, i)
    elseif op == "top" then table.remove(db.list, i); table.insert(db.list, 1, ticker)
      page, compactPage = 1, 1
    end
    indexList()
    repaint()
    return true
  end

  function W.add(ticker)
    if not lookup[ticker] then return end
    local added = change(ticker, "add")
    localNotice(displayName(lookup[ticker]) .. (added and L(" 已加入个人自选。") or L(" 已在个人自选中。")) .. L(" /wstock 查看"))
  end

  local function fill(parent, layer, r, g, b, alpha, sub)
    local tex = parent:CreateTexture(nil, layer, nil, sub or 0)
    tex:SetColorTexture(r, g, b, alpha)
    tex:SetAllPoints(parent)
    return tex
  end
  local function box(parent, x, y, w, h, r, g, b, a, sub)
    local line = parent:CreateTexture(nil, "BACKGROUND", nil, sub or 2)
    line:SetColorTexture(r, g, b, a)
    line:SetSize(w, h)
    line:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    return line
  end
  -- Per-widget fonts keep both the Blizzard UI and other addons untouched.
  local fonts={}
  local function applySize(entry)
    local widget=entry.widget
    local size=math.max(10,db.fontSize+entry.extra)
    local face=entry.face
    if I.active=="ruRU" then face="Fonts\\FRIZQT___CYR.TTF"
    elseif I.active=="koKR" then face="Fonts\\2002.TTF"
    elseif I.active=="zhCN" then face="Fonts\\ARHei.ttf"
    elseif I.active=="zhTW" then face="Fonts\\bLEI00D.ttf" end
    local ok,applied=pcall(widget.SetFont,widget,face,size,"")
    if (not ok or applied==false) and entry.fallback then
      face=entry.fallback
      pcall(widget.SetFont,widget,face,size,"")
    end
    entry.current,entry.size=face,size
  end
  local function fit(entry)
    local w=entry.widget
    if not w.GetUnboundedStringWidth or not w.GetWidth or not entry.size then return end
    local width=w:GetWidth()
    if not width or width<=0 then return end
    local measured=w:GetUnboundedStringWidth()
    if measured and measured>width then
      pcall(w.SetFont,w,entry.current,math.max(9,math.floor(entry.size*width/measured)),"")
    end
  end
  local function uiFont(widget,extra)
    if not widget.SetFont then return end
    local face=widget.GetFont and widget:GetFont() or STANDARD_TEXT_FONT
    local entry={widget=widget,extra=extra or 0,fallback=face,
      face=(not GetLocale or GetLocale()=="zhCN") and "Fonts\\ARHei.ttf" or face}
    if not entry.face then return end
    fonts[#fonts+1]=entry
    applySize(entry)
    if widget.SetShadowOffset then widget:SetShadowOffset(0,0) end
  end
  local function adjustSize(step)
    db.fontSize=math.min(13,math.max(10,db.fontSize+step))
    for _,entry in ipairs(fonts) do applySize(entry); fit(entry) end
    repaint()
  end
  local function label(parent, x, y, w, h, font, align, text, extra)
    local f = parent:CreateFontString(nil, "OVERLAY", font or "GameFontHighlight")
    uiFont(f,extra or (font=="GameFontNormalLarge" and 3 or font=="GameFontHighlightSmall" and 0 or 1))
    f:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    f:SetSize(w, h)
    f:SetJustifyH(align or "LEFT")
    f:SetJustifyV("MIDDLE")
    f:SetWordWrap(false)
    if f.SetNonSpaceWrap then f:SetNonSpaceWrap(false) end
    I.bind(f,text)
    if text and text~="" and fonts[#fonts] and fonts[#fonts].widget==f then fit(fonts[#fonts]) end
    return f
  end
  local function button(parent, x, y, w, h, title, action, accent)
    local b = CreateFrame("Button", nil, parent)
    b:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    b:SetSize(w, h)
    fill(b, "BACKGROUND", 0.20, 0.285, 0.35, 0.9)
    if accent then box(b,1,1,w-2,h-2,0.045,0.29,0.27,1)
    else box(b,1,1,w-2,h-2,0.084,0.125,0.17,1) end
    fill(b, "HIGHLIGHT", 0.37, 0.86, 0.79, 0.17)
    b.caption = label(b, 2, 0, w-4, h, "GameFontHighlightSmall", "CENTER", title)
    b:SetScript("OnClick", action)
    return b
  end
  local function surface(f, width, height)
    f:SetSize(width, height)
    f:SetClampedToScreen(true)
    fill(f, "BACKGROUND", 0.035, 0.056, 0.092, 0.985)
    box(f,0,0,width,1,0.32,0.44,0.52,1)
    f.edgeL = box(f,0,0,1,height,0.23,0.32,0.40,1)
    f.edgeR = box(f,width-1,0,1,height,0.23,0.32,0.40,1)
    f.baseLine = box(f,0,height-1,width,1,0.23,0.32,0.40,1)
    f.baseLine:ClearAllPoints()
    f.baseLine:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)
    if f==panel then box(f,1,1,width-2,34,0.065,0.098,0.14,1) end
  end
  local points = {CENTER=true,LEFT=true,RIGHT=true,TOP=true,BOTTOM=true,
    TOPLEFT=true,TOPRIGHT=true,BOTTOMLEFT=true,BOTTOMRIGHT=true}
  local function position(f, key)
    f:ClearAllPoints()
    local p = db[key]
    if type(p) == "table" and points[p[1]] and points[p[2]] and type(p[3]) == "number" and type(p[4]) == "number" then
      local y=p[4]
      if f==panel then
        local ratio=p[1]:find("TOP") and 0 or (p[1]:find("BOTTOM") and 1 or 0.5)
        y=y+((tonumber(p[5]) or 486)-f:GetHeight())*ratio
      end
      f:SetPoint(p[1], UIParent, p[2], p[3], y)
    elseif key == "orbPos" then f:SetPoint("RIGHT", UIParent, "RIGHT", -166, -62)
    else f:SetPoint("CENTER", UIParent, "CENTER", 0, 30+(486-f:GetHeight())/2) end
  end
  local dockLeft,dockBottom,skipClick
  local function shifted() return IsShiftKeyDown and IsShiftKeyDown() end
  local function beginFloat(source)
    if dragging or not orb or db.hidden then return end
    if (source==card or db.orbLocked) and not shifted() then return end
    dragging=orb
    skipClick=true
    orb:StartMoving()
  end
  local function finishFloat()
    if not orb or dragging~=orb then return end
    orb:StopMovingOrSizing()
    local pt,_,rp,x,y=orb:GetPoint(1)
    if points[pt] and type(x)=="number" and type(y)=="number" then
      db.orbPos={pt,rp or pt,x,y}
    end
    if orb.SetUserPlaced then orb:SetUserPlaced(false) end
    dragging=nil
    if orb.IsMouseOver then hovered=orb:IsMouseOver() end
    showCard()
  end
  local function draggable(f, key)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    if f==orb then
      f:SetScript("OnMouseDown",function() skipClick=false end)
      f:SetScript("OnDragStart",beginFloat)
      f:SetScript("OnDragStop",finishFloat)
      f:SetScript("OnMouseUp",function(_,button) if button=="LeftButton" then finishFloat() end end)
    else
      f:SetScript("OnDragStart",function(self)
        if dragging then return end
        dragging=self
        self:StartMoving()
      end)
      f:SetScript("OnDragStop",function(self)
        if dragging~=self then return end
        self:StopMovingOrSizing()
        local pt,_,rp,x,y=self:GetPoint(1)
        db[key]={pt,rp or pt,x,y,self:GetHeight()}
        if self.SetUserPlaced then self:SetUserPlaced(false) end
        dragging=nil
      end)
    end
    position(f,key)
  end
  resetPositions = function()
    db.orbPos, db.panelPos = nil, nil
    if panel then position(panel, "panelPos") end
    if orb then position(orb, "orbPos") end
    if card then placeCard() end
  end

  local function drawPrice(row, stock, quote, now)
    if not quote or not quote.price or quote.price <= 0 or not quote.epoch or quote.epoch <= 0 then
      row.price:SetText(ink(dim, L("暂无报价")))
      row.change:SetText(ink(dim, "--"))
      row.time:SetText(ink(dim, "--"))
      return
    end
    local pct = quote.change
    local color = pct > 0 and up or pct < 0 and down or white
    local old = now - quote.epoch > 180 or quote.epoch > now + 60
    if stock.kind=="az" then old=quote.epoch~=azDay(now) or not quote.server end
    local clock = bj(quote.epoch, "%H:%M:%S")
    if stock.kind=="az" then clock = old and L("已停用") or L("08:00 定价")
    elseif bj(quote.epoch, "%Y%m%d") ~= bj(now, "%Y%m%d") then clock = bj(quote.epoch, "%m-%d") end
    row.price:SetText(ink(white, stock.kind=="az" and string.format(L("%.4f 金"),quote.price) or priceText(stock, quote.price,true)))
    row.change:SetText(ink(color,changeText(stock,pct,true)))
    if dailySource(quote) then row.time:SetText(ink(dim,L("日线 ")..bj(quote.epoch,"%m-%d")))
    elseif afterClose(stock,quote,now) then row.time:SetText(ink(dim,L("收盘 ")..clock))
    else row.time:SetText(ink(old and stale or dim, (old and L("缓存 ") or "") .. clock)) end
  end
  local function clipped(text, maxBytes)
    if #text <= maxBytes then return text end
    local endAt = maxBytes - 2
    while endAt > 0 and text:byte(endAt+1) >= 128 and text:byte(endAt+1) < 192 do endAt = endAt - 1 end
    return text:sub(1,endAt) .. "…"
  end

  -- Keep the preview on the same side while moving through the centre.
  -- Both drag handles move the same anchor. Only change dock at a screen edge.
  placeCard = function()
    if dragging==orb and dockLeft~=nil then return end
    local x,y=orb:GetCenter()
    local w,h=UIParent:GetWidth(),UIParent:GetHeight()
    x,y=x or w-190,y or h/2
    local width,height=card:GetWidth()+30,card:GetHeight()-24
    if dockLeft==nil then dockLeft=db.dockLeft end
    if dockBottom==nil then dockBottom=db.dockBottom end
    if dockLeft==nil or w<width*2 then dockLeft=x>w/2 end
    if x<width and w-x>=width then dockLeft=false
    elseif w-x<width and x>=width then dockLeft=true end
    if dockBottom==nil then dockBottom=y<h/2 end
    if y<height then dockBottom=true
    elseif h-y<height then dockBottom=false end
    db.dockLeft,db.dockBottom=dockLeft,dockBottom
    local side,edge=dockLeft and "RIGHT" or "LEFT",dockLeft and "LEFT" or "RIGHT"
    local vertical=dockBottom and "BOTTOM" or "TOP"
    card:ClearAllPoints()
    card:SetPoint(vertical..side,orb,vertical..edge,dockLeft and -6 or 6,0)
  end
  -- Both markets keep their own headings, price clocks and page ranges.
  -- When one list is short, lend its unused rows to the other market.
  local function cardRanges()
    local realN,azN=#realList,#azList
    local realSize=compactSize-math.min(azN,3)
    local azSize=compactSize-math.min(realN,3)
    local realPages,azPages=pages(realN,realSize),pages(azN,azSize)
    local total=math.max(realPages,azPages)
    compactPage=math.min(compactPage,total)
    local function range(n,size,count)
      local current=math.min(compactPage,count)
      local first=(current-1)*size+1
      return {first=first,n=math.min(size,n-first+1),page=current,total=count}
    end
    return range(realN,realSize,realPages),range(azN,azSize,azPages),total
  end

  -- The orb and panel are separated by a six-pixel gap. Give the pointer
  -- time to cross it, including when the preview is only shown on hover.
  local function leaveFloat()
    local ticket={}
    leaveTicket=ticket
    local function close()
      if ticket~=leaveTicket or hovered or overPreview then return end
      leaveTicket=nil
      showCard()
    end
    if C_Timer and C_Timer.After then C_Timer.After(0.25,close) else close() end
  end
  local function previewClick(_,which)
    if which=="RightButton" and db.pinned and not skipClick and not dragging and visible(card) then
      pin(false)
      return
    end
    if which~="LeftButton" or skipClick or dragging or shifted() or not visible(card) then return end
    for _,row in ipairs(card.lines) do
      if row.ticker and row:IsShown() and row:IsMouseOver() then
        if lookup[row.ticker].kind=="az" then W.exchange(1,false,row.ticker)
        else openPanel(true,false,row.ticker) end
        return
      end
    end
    if visible(card.azBar) and (card.azBar:IsMouseOver() or not visible(card.realBar)) then
      W.exchange(1)
    else openPanel(true) end
  end
  local function createCard()
    card = CreateFrame("Button", "SATLOOTStockPreview", UIParent)
    card:Hide()
    card:SetFrameStrata("HIGH")
    -- A single mouse target covers the headings and every row. Do not
    -- turn a drag, including an early Shift release, into a panel click.
    card:EnableMouse(true)
    card:RegisterForClicks("LeftButtonUp","RightButtonUp")
    card:SetScript("OnEnter",function() overPreview=true; leaveTicket=nil end)
    card:SetScript("OnLeave",function() overPreview=false; leaveFloat() end)
    card:SetScript("OnHide",function() overPreview=false; leaveTicket=nil end)
    card:SetScript("OnMouseDown",function() skipClick=shifted() or dragging~=nil end)
    card:SetScript("OnClick",previewClick)
    card:RegisterForDrag("LeftButton")
    card:SetScript("OnDragStart",function(self) skipClick=true; beginFloat(self) end)
    card:SetScript("OnDragStop",finishFloat)
    card:SetScript("OnMouseUp",function(_,button) if button=="LeftButton" then finishFloat() end end)
    surface(card,384,120)
    card:SetScale(math.min(1,(UIParent:GetWidth()-12)/384))
    local function heading(az)
      local bar=CreateFrame("Frame",nil,card)
      bar:SetSize(380,24)
      if az then
        fill(bar,"BACKGROUND",0.18,0.133,0.077,1)
        box(bar,0,0,3,24,0.96,0.69,0.28,1)
      else
        fill(bar,"BACKGROUND",0.052,0.158,0.18,1)
        box(bar,0,0,3,24,0.26,0.83,0.73,1)
      end
      bar.title=label(bar,10,0,192,24,"GameFontHighlightSmall")
      bar.clock=label(bar,201,0,170,24,"GameFontHighlightSmall","RIGHT")
      return bar
    end
    card.realBar,card.azBar=heading(false),heading(true)
    card.hint=label(card,6,26,372,29,"GameFontHighlightSmall","CENTER")
    card.lines={}
    for i=1,compactSize do
      local r=CreateFrame("Frame",nil,card)
      r:SetSize(380,26)
      if i%2==0 then fill(r,"BACKGROUND",0.085,0.123,0.16,0.58) end
      r.name=label(r,10,0,83,26,"GameFontHighlightSmall")
      r.code=label(r,95,0,57,26,"GameFontHighlightSmall","LEFT",nil,-1)
      r.price=label(r,152,0,74,26,"GameFontHighlightSmall","RIGHT")
      r.change=label(r,228,0,58,26,"GameFontHighlightSmall","RIGHT")
      r.time=label(r,288,0,83,26,"GameFontHighlightSmall","RIGHT",nil,-1)
      card.lines[i]=r
    end
    card.foot=label(card,6,0,372,22,"GameFontHighlightSmall","CENTER",nil,-1)
    card.foot:ClearAllPoints()
    card.foot:SetPoint("BOTTOM",card,"BOTTOM",0,1)
  end
  local function paintCard(now, stamp)
    local real,az,total=cardRanges()
    local y,index=2,0
    local function group(bar,list,range,title,accent,clock)
      if range.n==0 and (#db.list>0 or bar==card.azBar) then bar:Hide(); return end
      bar:ClearAllPoints()
      bar:SetPoint("TOPLEFT",card,"TOPLEFT",2,-y)
      local count=range.total>1 and ("   "..range.page.."/"..range.total) or ""
      bar.title:SetText(ink(accent,title) .. ink(dim,L("   自选 ")..#list..count))
      bar.clock:SetText(ink(dim,clock))
      bar:Show()
      y=y+24
      for i=range.first,range.first+range.n-1 do
        index=index+1
        local ticker=list[i]
        local row,stock=card.lines[index],lookup[ticker]
        row.ticker=ticker
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT",card,"TOPLEFT",2,-y)
        row.name:SetText(ink(white,clipped(displayName(stock),18)))
        row.code:SetText(ink(dim,stock.kind=="world" and stock.code or ticker:upper()))
        drawPrice(row,stock,W.quote(ticker,now),now)
        row:Show()
        y=y+26
      end
    end
    group(card.realBar,realList,real,L("真实股票"),teal,#db.list==0 and "SATLOOT" or stamp)
    if #azList>0 and #realList>0 then y=y+2 end
    group(card.azBar,azList,az,L("艾泽拉斯交易所"),gold,
      #azList>0 and Paper.ready(now) and (L("模拟  ·  ")..bj(azDay(now),"%m-%d %H:%M")..L(" 定价")) or L("模拟  ·  等待定价"))
    for i=index+1,compactSize do card.lines[i].ticker=nil; card.lines[i]:Hide() end
    card.hint:SetText(index==0 and L("暂无自选，点击此处打开面板添加") or "")
    if index==0 then y=y+29 end
    if hovered or (overPreview and card.foot:IsShown()) then
      card.foot:SetText(ink(dim,L("左键打开   ·   ")..(db.pinned and L("右键取消常驻") or L("浮球右键常驻"))..
        (total>1 and L("   ·   浮球滚轮翻页") or "")..L("   ·   Shift+拖动")))
      card.foot:Show()
      y=y+22
    else card.foot:Hide() end
    card:SetHeight(y+2)
    card.edgeL:SetHeight(y+2)
    card.edgeR:SetHeight(y+2)
    placeCard()
  end
  showCard = function()
    if not orb then return end
    if not db.hidden and not orb:IsShown() then orb:Show() end
    local keepForDrag=dragging==orb or (visible(card) and shifted())
    if not db.hidden and (db.pinned or (not suppressOrbHover and (hovered or overPreview or keepForDrag))) then
      if not card then createCard() end
      placeCard()
      card:Show()
    elseif card then card:Hide() end
    repaint()
  end

  function W.modifier()
    if not visible(card) then return end
    if dragging==orb then return end
    if not shifted() and not hovered and not overPreview and not db.pinned then showCard() end
  end

  function W.create()
    if not UIParent or orb then return end
    orb = CreateFrame("Button", "SATLOOTStockOrb", UIParent)
    orb:SetSize(48,48)
    orb:SetFrameStrata("HIGH")
    orb:SetClampedToScreen(true)
    draggable(orb,"orbPos")
    orb:RegisterForClicks("LeftButtonUp","RightButtonUp")
    local function disc(size, sub, r, g, b, a)
      local tex = orb:CreateTexture(nil,"BACKGROUND",nil,sub)
      tex:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
      tex:SetVertexColor(r,g,b,a)
      tex:SetSize(size,size)
      tex:SetPoint("CENTER",orb,"CENTER",0,0)
      return tex
    end
    disc(48,0,0.02,0.04,0.07,0.84)
    orb.ring = disc(45,1,0.4,0.85,0.74,1)
    disc(41,2,0.045,0.10,0.14,1)
    orb.icon = orb:CreateTexture(nil,"ARTWORK")
    orb.icon:SetTexture("Interface\\AddOns\\WoWStockVoice\\Exchange.tga")
    orb.icon:SetSize(45,45)
    orb.icon:SetPoint("CENTER",orb,"CENTER",0,0)
    local badge = disc(20,3,0.04,0.09,0.12,1)
    badge:ClearAllPoints()
    badge:SetPoint("BOTTOMRIGHT",orb,"BOTTOMRIGHT",3,-3)
    badge:SetDrawLayer("OVERLAY",0)
    orb.count = label(orb,30,31,22,19,"GameFontHighlightSmall","CENTER")
    orb:SetScript("OnEnter",function() hovered=true; leaveTicket=nil; showCard() end)
    orb:SetScript("OnLeave",function() hovered=false; suppressOrbHover=false; leaveFloat() end)
    orb:SetScript("OnClick",function(_,which)
      if skipClick or dragging==orb or (which=="LeftButton" and shifted()) then return end
      if which=="RightButton" then pin()
      else openPanel() end
    end)
    orb:EnableMouseWheel(true)
    orb:SetScript("OnMouseWheel",function(_,delta)
      local _,_,total=cardRanges()
      compactPage = math.max(1,math.min(total,compactPage - delta))
      repaint()
    end)
    if db.hidden then orb:Hide() else orb:Show() end
    showCard()
    if recoveredHidden then
      recoveredHidden = false
      localNotice(L("已找回旧版隐藏的浮球并固定自选小窗。按住 Shift 拖动浮球可移位。"))
    end
  end

  local function setOrb(hide)
    suppressOrbHover=false
    db.hidden, hovered, overPreview, leaveTicket = hide, false, false, nil
    db.hideConfirmed = hide and true or nil
    if not orb and UIParent then W.create() end
    if orb then
      if dragging==orb then orb:StopMovingOrSizing(); dragging=nil end
      if hide then orb:Hide() else orb:Show() end
      showCard()
    end
  end
  local function recover(resetPanel)
    if dragging==orb and orb then orb:StopMovingOrSizing(); dragging=nil end
    db.pinned, db.orbPos = true, nil
    dockLeft,dockBottom,db.dockLeft,db.dockBottom=nil,nil,nil,nil
    if resetPanel then resetPositions()
    elseif orb then position(orb,"orbPos") end
    setOrb(false)
  end
  pin = function(enable)
    if type(enable)=="boolean" then db.pinned=enable
    else db.pinned = db.hidden or not db.pinned end
    -- A right-click ends while the cursor is still on the orb. Dismiss
    -- immediately and allow hover previews again only after leaving it.
    suppressOrbHover=not db.pinned and hovered
    if db.hidden then setOrb(false)
    elseif db.pinned then showCard()
    else
      overPreview,leaveTicket=false,nil
      if card then card:Hide() end
      repaint()
    end
  end
  local function turn(delta)
    page = math.max(1,math.min(pages(#(hits or realList),rowsPerPage),page + delta))
    repaint()
  end
  local function runSearch()
    local result,az=search(panel.input:GetText())
    panel.input:ClearFocus()
    if az then hits,page=nil,1; panel.input:SetText(""); W.exchange(1,false,az); return end
    hits,page=result,1
    repaint()
  end
  local function goHome(focus)
    hits, page = nil, 1
    panel.previewFocus=type(focus)=="string" and focus or nil
    if panel.previewFocus then
      for i,key in ipairs(realList) do
        if key==panel.previewFocus then page=math.ceil(i/rowsPerPage); break end
      end
    end
    panel.input:SetText("")
    panel.input:ClearFocus()
    repaint()
  end

  local function createRow(i)
    local row = CreateFrame("Button",nil,panel.real)
    row:SetPoint("TOPLEFT",panel.real,"TOPLEFT",14,-145-(i-1)*26)
    row:SetSize(658,25)
    fill(row,"BACKGROUND",0.112,0.165,0.209,i%2==1 and 0.52 or 0.19)
    fill(row,"HIGHLIGHT",0.35,0.80,0.76,0.12)
    row.name = label(row,9,0,138,25,"GameFontHighlight")
    row.code = label(row,151,0,68,25,"GameFontHighlightSmall","LEFT",nil,-1)
    row.price = label(row,214,0,88,25,"GameFontHighlight","RIGHT")
    row.change = label(row,307,0,68,25,"GameFontHighlight","RIGHT")
    row.time = label(row,379,0,113,25,"GameFontHighlightSmall","RIGHT")
    row.top = button(row,509,2,65,21,"置顶",function() change(row.ticker,"top") end)
    row.del = button(row,580,2,69,21,ink("ffafa6","移除"),function() change(row.ticker,"del") end)
    row.add = button(row,517,2,132,21,"加入自选",function() change(row.ticker,"add") end,true)
    row:SetScript("OnEnter",function(self)
      if self.ticker and GameTooltip then showQuote(self.ticker,self) end
    end)
    row:SetScript("OnLeave",function(self)
      if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end)
    row:SetScript("OnClick",function(self)
      if hits and self.ticker and not selected[self.ticker] then change(self.ticker,"add") end
    end)
    return row
  end

  local function subpage(title)
    local settings = CreateFrame("Frame",nil,panel)
    settings:Hide()
    settings:SetPoint("TOPLEFT",panel,"TOPLEFT",10,-77)
    settings:SetSize(666,366)
    settings:SetFrameLevel(panel:GetFrameLevel()+10)
    settings:EnableMouse(true)
    fill(settings,"BACKGROUND",0.035,0.056,0.092,1)
    if title then
      label(settings,11,4,470,30,"GameFontNormalLarge","LEFT",ink(white,title))
      button(settings,539,5,114,27,"返回行情",function() settings:Hide(); repaint() end,true)
    end
    return settings
  end

  local function ticketOff(ex)
    ex.ticket=nil
    ex.orderArea:Hide()
    ex.amount:ClearFocus()
  end
  local function pickPrice(ex,ticker,side)
    local ticket,err=Paper.prepare(ticker,side,GetServerTime())
    ticketOff(ex)
    ex.note=err and ink(stale,err)
    if ticket then
      ex.ticket=ticket
      ex.amount:SetText("1")
      ex.orderArea:Show()
    end
    repaint()
  end
  local function cancelOrder(ex)
    ticketOff(ex)
    ex.note=nil
    repaint()
  end
  local function submitOrder(ex)
    local ticket=ex.ticket
    if not ticket then return end
    if ns.watchBatch then ns.watchBatch(GetServerTime(),true,"az") end
    local ok, msg=Paper.settle(ticket,tonumber(ex.amount:GetText()),GetServerTime())
    ticketOff(ex)
    ex.note=ink(ok and teal or stale,msg)
    repaint()
  end
  local function switchTab(ex,tab)
    ticketOff(ex)
    ex.tab,ex.page,ex.note,ex.focus=tab,1,nil,nil
    repaint()
  end
  local function createExchange()
    local ex=subpage()
    panel.exchange=ex
    ex.tab,ex.page=1,1
    ex.info=label(ex,435,2,218,29,"GameFontHighlightSmall","RIGHT",ink(gold,"模拟金   ·   零手续费   ·   总点差 0.2%"))
    ex.tabs={}
    for i,title in ipairs({L("势力行情"),L("我的模拟盘"),L("成交记录"),L("自动打开")}) do
      local pos=i
      ex.tabs[i]=button(ex,9+(i-1)*101,3,96,27,title,function() switchTab(ex,pos) end)
    end
    ex.prev=button(ex,447,3,65,27,"上一页",function()
      ex.page=math.max(1,ex.page-1); cancelOrder(ex)
    end)
    ex.number=label(ex,515,3,72,27,"GameFontHighlightSmall","CENTER")
    ex.next=button(ex,589,3,65,27,"下一页",function()
      ex.page=ex.page+1; cancelOrder(ex)
    end)
    ex.body=CreateFrame("Frame",nil,ex)
    ex.body:SetAllPoints(ex)
    box(ex.body,8,34,650,21,0.12,0.14,0.16,1)
    ex.head={}
    for i,def in ipairs({{14,146},{161,86},{248,79},{330,112},{444,112},{558,94}}) do
      ex.head[i]=label(ex.body,def[1],34,def[2],21,"GameFontHighlightSmall",i==1 and "LEFT" or "CENTER")
    end
    ex.rows={}
    for i=1,exchangeRows do
      local row=CreateFrame("Frame",nil,ex.body)
      row:SetPoint("TOPLEFT",ex.body,"TOPLEFT",8,-55-(i-1)*23)
      row:SetSize(650,23)
      row.bg=fill(row,"BACKGROUND",0.13,0.18,0.22,0.4)
      row.title=label(row,6,0,146,23,"GameFontHighlightSmall")
      row.price=label(row,153,0,86,23,"GameFontHighlightSmall","CENTER")
      row.change=label(row,240,0,79,23,"GameFontHighlightSmall","CENTER")
      row.buy=button(row,322,1,112,21,"",function() pickPrice(ex,row.ticker,"buy") end)
      row.sell=button(row,436,1,112,21,"",function() pickPrice(ex,row.ticker,"sell") end)
      row.add=button(row,554,1,88,21,"自选",function()
        change(row.ticker,selected[row.ticker] and "del" or "add")
      end)
      row.history=label(row,322,0,318,23,"GameFontHighlightSmall","RIGHT")
      row:EnableMouse(true)
      row:SetScript("OnEnter",function(self)
        if ex.tab~=3 and self.ticker and GameTooltip then showQuote(self.ticker,self) end
      end)
      row:SetScript("OnLeave",function(self) if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
      ex.rows[i]=row
    end
    ex.blank=label(ex.body,15,139,636,41,"GameFontNormal","CENTER")
    box(ex.body,9,286,648,1,0.26,0.38,0.41,1)
    ex.balance=label(ex.body,14,288,640,21,"GameFontHighlightSmall")
    ex.prompt=label(ex.body,14,310,640,30,"GameFontHighlight","CENTER")
    ex.foot=label(ex.body,14,341,640,24,"GameFontHighlightSmall","CENTER")
    local order=CreateFrame("Frame",nil,ex.body)
    ex.orderArea=order
    order:SetAllPoints(ex.body)
    order:Hide()
    ex.orderTitle=label(order,13,310,257,28,"GameFontHighlightSmall")
    label(order,272,310,42,28,"GameFontHighlightSmall","LEFT",ink(dim,"数量"))
    box(order,316,310,102,28,0.20,0.31,0.35,1)
    box(order,317,311,100,26,0.025,0.045,0.065,1,3)
    local e=CreateFrame("EditBox",nil,order)
    ex.amount=e
    e:SetAutoFocus(false)
    e:SetNumeric(true)
    e:SetMaxLetters(7)
    e:SetFontObject(ChatFontNormal or GameFontHighlight)
    uiFont(e,1)
    e:SetSize(87,26)
    e:SetPoint("TOPLEFT",order,"TOPLEFT",323,-311)
    e:SetScript("OnEscapePressed",function() cancelOrder(ex) end)
    e:SetScript("OnEnterPressed",function(self) self:ClearFocus() end)
    e:SetScript("OnTextChanged",function(self)
      if not ex.ticket then return end
      local n=tonumber(self:GetText()) or 0
      local total=n*ex.ticket.price
      ex.foot:SetText(ink(gold,L("模拟成交总额 ") .. Paper.money(total) .. L(" 金")) ..
        ink(dim,L("   ·   手续费 0   ·   定价 ") .. bj(ex.ticket.epoch,"%m-%d %H:%M")))
    end)
    ex.confirm=button(order,430,310,129,28,"确认模拟买入",function() submitOrder(ex) end,true)
    button(order,566,310,85,28,"取消",function() cancelOrder(ex) end)
    ex.options=CreateFrame("Frame",nil,ex)
    ex.options:SetAllPoints(ex)
    ex.toggles={}
    for i,opt in ipairs({
        {"flight","乘坐飞行点航班","登机后打开交易所，普通飞行坐骑不触发。"},
        {"boat","坐船","仅在客户端明确报告船上区域时触发，部分航线无法识别。"},
        {"craft","专业制造","开始制作配方时打开，单独打开专业窗口不会触发。"}}) do
      local key=opt[1]
      local y=47+(i-1)*80
      box(ex.options,10,y,645,68,0.12,0.18,0.23,0.75)
      label(ex.options,24,y+5,440,27,"GameFontHighlight","LEFT",opt[2])
      label(ex.options,24,y+32,480,27,"GameFontHighlightSmall","LEFT",ink(dim,opt[3]))
      ex.toggles[key]=button(ex.options,527,y+17,116,34,"",function()
        db[key]=not db[key]; repaint()
      end)
    end
    label(ex.options,14,293,638,38,"GameFontHighlightSmall","CENTER",ink(dim,"已打开其他页面时保持当前页面。手动关闭后，本次行程不再弹出。"))
    ex:SetScript("OnHide",function() ticketOff(ex) end)
    ex:SetScript("OnMouseWheel",function(_,d)
      if ex.tab==4 then return end
      ex.page=math.max(1,ex.page-d); cancelOrder(ex)
    end)
    ex:EnableMouseWheel(true)
    return ex
  end

  function W.exchange(tab,auto,focus)
    if not UIParent or (auto and visible(panel)) then return end
    if not visible(panel) then openPanel(true,true) end
    if panel.help then panel.help:Hide() end
    if panel.chat then panel.chat:Hide() end
    panel.input:ClearFocus()
    local ex=panel.exchange or createExchange()
    ex:Show()
    switchTab(ex,tab or 1)
    if focus then ex.focus=focus; repaint() end
  end


  local function shown(f,yes) if yes then f:Show() else f:Hide() end end
  local function signed(n,fmt)
    return ink(n>0 and up or n<0 and down or white,string.format(fmt,n))
  end
  local function paintExchange(now)
    local ex=panel.exchange
    local tab=ex.tab
    for i,title in ipairs({L("势力行情"),L("我的模拟盘"),L("成交记录"),L("自动打开")}) do
      ex.tabs[i].caption:SetText(ink(tab==i and gold or dim,(tab==i and "◆ " or "")..title))
    end
    shown(ex.options,tab==4)
    shown(ex.body,tab~=4)
    if tab==4 then
      ex.prev:Hide(); ex.next:Hide(); ex.number:Hide(); ex.info:Show()
      for key,b in pairs(ex.toggles) do
        b.caption:SetText(db[key] and ink(teal,L("已开启")) or ink(dim,L("已关闭")))
      end
      return
    end
    local a, guid=Paper.account()
    local ready=tab~=3 and Paper.ready(now)
    local history=tab==3
    local list={}
    if history then list=a and a.history or {}
    else
      for _,ticker in ipairs(factions) do
        if tab==1 or (a and a.positions[ticker]) then list[#list+1]=ticker end
      end
    end
    local count=pages(#list,exchangeRows)
    shown(ex.info,count==1)
    ex.page=math.max(1,math.min(ex.page,count))
    ex.number:SetText(ink(white,ex.page.." / "..count))
    shown(ex.number,count>1)
    shown(ex.prev,ex.page>1); shown(ex.next,ex.page<count)
    local headings=history and {L("势力"),L("成交时间"),L("方向"),"",L("数量 × 成交价 = 总额"),""}
      or (tab==2 and {L("我的持仓"),L("持有数量"),L("浮动盈亏"),L("买入价"),L("卖出价"),L("自选")}
      or {L("势力 / 代码"),L("今日定价"),L("日涨跌"),L("买入价"),L("卖出价"),L("自选")})
    for i,s in ipairs(headings) do ex.head[i]:SetText(ink(dim,s)) end
    for i,row in ipairs(ex.rows) do
      local entry=list[(ex.page-1)*exchangeRows+i]
      row.ticker=entry and (history and entry.ticker or entry)
      local ticker=row.ticker
      shown(row,entry~=nil)
      if entry then
        local stock=lookup[ticker]
        local focus=ex.focus==ticker or (ex.ticket and ex.ticket.ticker==ticker)
        if focus then row.bg:SetColorTexture(0.31,0.23,0.10,0.95)
        else row.bg:SetColorTexture(0.13,0.18,0.22,i%2==1 and 0.51 or 0.18) end
        row.title:SetText(ink(focus and gold or white,displayName(stock)).."  "..ink(dim,stock.code))
        shown(row.history,history); shown(row.buy,not history); shown(row.sell,not history); shown(row.add,not history)
        if history then
          row.price:SetText(ink(dim,bj(entry.at,"%m-%d %H:%M")))
          row.change:SetText(entry.side=="buy" and ink(up,L("买入")) or ink(down,L("卖出")))
          row.history:SetText(ink(white,entry.qty.."  ×  "..Paper.money(entry.price).."  =  "..Paper.money(entry.amount)..L(" 金")))
        else
          local price=Paper.prices(ticker,now)
          local pos=a and a.positions[ticker]
          if tab==2 then
            row.price:SetText(tostring(pos.qty))
            row.change:SetText(ready and signed((price.sell*pos.qty-pos.cost)/1e6,"%+.2f") or ink(dim,"--"))
          else
            row.price:SetText(ready and ink(white,Paper.money(price.mid)) or ink(stale,L("待定价")))
            row.change:SetText(ready and signed(price.change,"%+.2f%%") or ink(dim,"--"))
          end
          row.buy.caption:SetText(ready and ink(up,Paper.money(price.buy)) or ink(dim,L("暂停买入")))
          row.sell.caption:SetText(ready and ink(down,Paper.money(price.sell)) or ink(dim,L("暂停卖出")))
          row.add.caption:SetText(selected[ticker] and ink(gold,L("移出自选")) or L("加入自选"))
        end
      end
    end
    ex.blank:SetText(#list==0 and ink(dim,history and L("还没有模拟成交记录") or L("暂时没有持仓，可前往势力行情选择买入价")) or "")
    if a then
      local net,old=Paper.value(a,now)
      local valid=net and not old
      local val=history and (L("累计已实现盈亏  ")..Paper.total(a.realized)) or
        (L("总资产  ")..(valid and Paper.total(net) or L("待定价"))..L("    总盈亏  ")..(valid and Paper.total(net-1e11) or "--"))
      ex.balance:SetText(ink(gold,L("可用模拟金  ")..Paper.total(a.cash))..ink(white,"     "..val))
    else ex.balance:SetText(ink(stale,L("等待当前角色信息"))) end
    local t=ex.ticket
    if t and (not ready or t.owner~=guid or t.epoch~=azDay(now) or t.price~=Paper.prices(t.ticker,now)[t.side]) then
      ticketOff(ex)
      ex.note=ink(stale,L("定价或角色已变更，原订单已取消，请重新选价。"))
      t=nil
    end
    if t then
      ex.prompt:SetText("")
      local side=t.side=="buy" and L("买入") or L("卖出")
      ex.orderTitle:SetText(ink(t.side=="buy" and up or down,side.." "..displayName(lookup[t.ticker]).."  @ "..Paper.money(t.price)))
      ex.confirm.caption:SetText(L("确认模拟")..side)
      ex.foot:SetText(ink(gold,L("模拟成交总额 ")..Paper.money((tonumber(ex.amount:GetText()) or 0)*t.price)..L(" 金"))..
        ink(dim,L("   ·   手续费 0   ·   定价 ")..bj(t.epoch,"%m-%d %H:%M")))
    else
      ex.prompt:SetText((not history and not ready and ink(stale,L("等待今日定价，旧报价禁止交易。"))) or ex.note or (history and ink(dim,L("显示本角色最近 50 笔成交，时间为北京时间"))
        or ink(white,L("点击买入价或卖出价，输入数量后确认模拟交易"))))
      ex.foot:SetText(ink(dim,history and L("模拟账户仅保存在本机，不影响游戏金币。") or
        L("每日北京时间 08:00 定价   ·   到点旧价停用   ·   持仓按卖出价估值")))
    end
  end

  local function showHelp()
    if not visible(panel) then openPanel(true,true) end
    if not panel then return end
    panel.input:ClearFocus()
    if panel.chat then panel.chat:Hide() end
    if panel.exchange then panel.exchange:Hide() end
    if not panel.help then
      local help = subpage("常用命令")
      panel.help = help
      label(help,144,9,386,21,"GameFontHighlightSmall","LEFT",ink(dim,"点击填入聊天框，修改后按回车执行"))
      local function group(x, y, heading, items)
        label(help,x,y,317,22,"GameFontNormal","LEFT",ink(teal,heading))
        for i, item in ipairs(items) do
          local cmd = "/wstock" .. (item[1] ~= "" and " " .. item[1] or "")
          local top = y+22+(i-1)*23
          button(help,x,top,167,22,cmd,function()
            local open=ChatFrame_OpenChat or (ChatFrameUtil and ChatFrameUtil.OpenChat)
            if open then open(cmd) else localNotice(L("当前客户端无法访问此聊天功能。")) end
          end)
          label(help,x+174,top,143,22,"GameFontHighlightSmall","LEFT",item[2])
        end
      end
      group(10,39,"查价与同步",{
        {"603986","按代码查行情"}, {"us","海外品种清单"},
        {"status","查看同步状态"}, {"refresh","用一次读取额度"},
        {"version","查看加载详情"},{"reply 603986","拟给提问者的私聊"}})
      group(340,39,"我的自选",{
        {"","打开自选面板"}, {"add 510300","加入自选"}, {"del 510300","移出自选"},
        {"az","艾泽拉斯交易所"}, {"sim","本角色模拟盘"},{"travel","自动打开设置"}})
      group(10,202,"悬浮球与标记",{
        {"show","显示浮球"}, {"hide","隐藏浮球和小窗"}, {"pin on","固定自选小窗"}, {"reset","复位并找回悬浮窗"},
        {"groups","切换队伍标记"}, {"public","切换编号频道标记"}})
      group(340,202,"只回私聊  ·  单独关闭用 off",{
        {"chat","私聊设置"},{"guild on","公会提问转私聊"},
        {"party on","小队提问转私聊"},{"raid on","团队提问转私聊"},
        {"whisper on","接受私聊查价"},{"auto off","关闭全部回复"}})
    end
    panel.help:Show()
    repaint()
  end

  local function createChatSettings()
    local c=subpage("私聊设置")
    c.private=button(c,367,5,164,27,"开启三频道私聊",function() Replies.set("PRIVATE",true) end)
    label(c,12,42,312,25,"GameFontHighlight","LEFT",ink(teal,"个人标记  ·  仅自己可见"))
    label(c,340,42,195,25,"GameFontHighlight","LEFT",ink(gold,"只私聊提问者"))
    c.allOff=button(c,539,41,114,26,ink("ffb6a7","全部关闭"),function() Replies.set("ALL",false) end)
    local function toggle(x,i,title,fn)
      local y=74+(i-1)*42
      box(c,x,y,318,38,0.113,0.176,0.216,0.72)
      label(c,x+10,y+3,172,32,"GameFontHighlight","LEFT",title)
      return button(c,x+184,y+5,125,28,"",fn)
    end
    c.guild=toggle(10,1,"公会标记",function()
      WoWStockVoiceSettings.hideGuildLinks=not WoWStockVoiceSettings.hideGuildLinks
      repaint()
    end)
    c.groups=toggle(10,2,"小队与团队标记",function() SlashCmdList.WOWSTOCKVOICE("groups") end)
    c.whisperLinks=toggle(10,3,"私聊标记",function()
      WoWStockVoiceSettings.whisperLinks=not WoWStockVoiceSettings.whisperLinks
      repaint()
    end)
    c.public=toggle(10,4,"世界等编号频道标记",function() SlashCmdList.WOWSTOCKVOICE("public") end)
    local function channel(i,title,ch)
      return toggle(337,i,title,function()
        local state,on=Replies.status(ch)
        Replies.set(ch,not on and state~=L("客户端已暂停"))
      end)
    end
    c.auto=channel(1,"公会提问转私聊","GUILD")
    c.party=channel(2,"小队提问转私聊","PARTY")
    c.raid=channel(3,"团队提问转私聊","RAID")
    c.whisper=channel(4,"直接密我查价","WHISPER")
    box(c,10,250,645,1,0.23,0.32,0.40,1)
    c.info=label(c,15,257,636,23,"GameFontHighlightSmall")
    label(c,15,281,636,23,"GameFontHighlightSmall","LEFT",ink(white,"只私聊提问者。开启直接查价后，对方单独私聊“帮助”可看用法。"))
    label(c,15,305,636,23,"GameFontHighlightSmall","LEFT",ink(gold,"对方单独发“关闭”，四个频道都停止响应该角色。单独发“开启”恢复。"))
    c.recent=label(c,15,329,636,23,"GameFontHighlightSmall","LEFT",ink(dim,"等待查价 · 〔行情〕仅为本机标记，私聊处理结果会显示在这里。"))
    Replies.attachResult(c.recent)
    panel.chat=c
  end

  local function paintChatSettings()
    local cfg,chat=WoWStockVoiceSettings,panel.chat
    local function switch(b,on)
      b.caption:SetText(on and ink(teal,L("已开  ·  关闭")) or ink(dim,L("已关  ·  开启")))
    end
    switch(chat.guild,not cfg.hideGuildLinks)
    switch(chat.groups,cfg.groups)
    switch(chat.whisperLinks,cfg.whisperLinks)
    switch(chat.public,cfg.public)
    local function channel(b,ch)
      local state,on,elsewhere=Replies.status(ch)
      if elsewhere then b.caption:SetText(ink(gold,L("其他角色 · 接管")))
      elseif state==L("客户端已暂停") then b.caption:SetText(ink(stale,L("暂停  ·  关闭")))
      else switch(b,on) end
    end
    channel(chat.auto,"GUILD")
    channel(chat.party,"PARTY")
    channel(chat.raid,"RAID")
    channel(chat.whisper,"WHISPER")
    chat.info:SetText(ink(dim,L("私聊间隔 ")..replyGap..L(" 秒  ·  同一人查同一品种间隔 ")..stockGap..L(" 秒  ·  不同玩家分别回复")))
  end

  local function showChatSettings()
    if not visible(panel) then openPanel(true,true) end
    if not panel then return end
    panel.input:ClearFocus()
    if panel.exchange then panel.exchange:Hide() end
    if panel.help then panel.help:Hide() end
    if not panel.chat then createChatSettings() end
    panel.chat:Show()
    repaint()
  end

  local function marketTab(x,title,az,action)
    local b=CreateFrame("Button",nil,panel)
    b:SetPoint("TOPLEFT",panel,"TOPLEFT",x,-39)
    b:SetSize(326,33)
    b.bg=fill(b,"BACKGROUND",0.10,0.15,0.20,1)
    b.line=box(b,0,30,326,3,0.2,0.3,0.4,1)
    fill(b,"HIGHLIGHT",0.61,0.78,0.89,0.11)
    b.caption=label(b,4,0,318,30,"GameFontNormal","CENTER",title,2)
    b:SetScript("OnClick",action)
    function b:Mark(active)
      self.active=active
      if active then
        if az then self.bg:SetColorTexture(0.235,0.171,0.087,1); self.line:SetColorTexture(0.96,0.70,0.29,1)
        else self.bg:SetColorTexture(0.049,0.215,0.225,1); self.line:SetColorTexture(0.27,0.84,0.74,1) end
      else
        self.bg:SetColorTexture(0.088,0.125,0.174,1)
        self.line:SetColorTexture(0.18,0.24,0.30,1)
      end
      self.caption:SetText(ink(active and (az and gold or teal) or white,L(title)))
    end
    return b
  end
  local function showReal()
    if panel.exchange then panel.exchange:Hide() end
    if panel.help then panel.help:Hide() end
    if panel.chat then panel.chat:Hide() end
    repaint()
  end
  local function setLanguage(code)
    local choice=I.alias[code:lower()]
    if not choice then return false end
    WoWStockVoiceSettings.language=choice~="auto" and choice or nil
    I.apply(choice)
    I.rebind()
    if ns.localeChanged then ns.localeChanged() end
    if panel then
      if panel.languages then panel.languages:Hide() end
      if panel.exchange then panel.exchange.note=nil end
    end
    for _,entry in ipairs(fonts) do applySize(entry); fit(entry) end
    repaint()
    localNotice(L("当前语言").." · "..I.nativeName.." · /wst lang")
    return true
  end
  local function showLanguages()
    if not visible(panel) then openPanel(true,true) end
    if not panel then return end
    if visible(panel.languages) then panel.languages:Hide(); return end
    panel.input:ClearFocus()
    if panel.exchange and panel.exchange.amount then panel.exchange.amount:ClearFocus() end
    if not panel.languages then
      local p=CreateFrame("Frame",nil,panel)
      panel.languages=p
      p:SetFrameLevel(panel:GetFrameLevel()+35)
      p:SetClampedToScreen(true)
      p:EnableMouse(true)
      p:SetSize(372,266)
      p:SetPoint("TOPLEFT",panel,"TOPLEFT",94,-34)
      fill(p,"BACKGROUND",0.045,0.077,0.112,1)
      box(p,0,0,372,2,0.34,0.84,0.73,1)
      label(p,13,6,250,24,"GameFontHighlight","LEFT",ink(teal,"界面语言"))
      button(p,283,5,78,24,"关闭",function() p:Hide() end)
      p.auto=button(p,12,34,348,28,"",function() setLanguage("auto") end)
      p.items={}
      for i,code in ipairs(I.options) do
        local x=12+((i-1)%2)*176
        local y=67+math.floor((i-1)/2)*32
        p.items[i]=button(p,x,y,172,28,"",function() setLanguage(code) end)
      end
      label(p,6,228,360,33,"GameFontHighlightSmall","CENTER",ink(dim,"切换语言不会改变自选、模拟持仓或私聊开关。"))
    end
    local p=panel.languages
    local function mark(code,text)
      return I.chosen==code and ink(teal,"✓  "..text) or text
    end
    p.auto.caption:SetText(mark("auto",L("跟随客户端").." · "..(GetLocale and GetLocale() or "zhCN")))
    for i,code in ipairs(I.options) do
      p.items[i].caption:SetText(mark(code,code.."   "..I.native[i]))
    end
    p:Show()
  end
  local function createPanel()
    panel = CreateFrame("Frame","SATLOOTStockPanel",UIParent)
    panel:Hide()
    panel:SetFrameStrata("DIALOG")
    surface(panel,686,486)
    draggable(panel,"panelPos")
    if UISpecialFrames then table.insert(UISpecialFrames,"SATLOOTStockPanel") end
    local icon=panel:CreateTexture(nil,"ARTWORK")
    icon:SetSize(22,22)
    icon:SetTexture("Interface\\AddOns\\WoWStockVoice\\Exchange.tga")
    icon:SetPoint("TOPLEFT",panel,"TOPLEFT",14,-6)
    label(panel,40,1,72,32,"GameFontHighlight","LEFT",ink(white,"SATLOOT"),1)
    panel.language=button(panel,112,5,59,24,"",showLanguages,true)
    panel.fontDown=button(panel,176,5,26,24,"-",function() adjustSize(-1) end)
    panel.fontValue=label(panel,203,4,29,26,"GameFontHighlightSmall","CENTER")
    panel.fontUp=button(panel,233,5,26,24,"+",function() adjustSize(1) end)
    panel.orbButton = button(panel,291,5,102,24,"找回悬浮窗",function() recover(false) end)
    panel.pinButton = button(panel,399,5,104,24,"",function() pin() end)
    panel.lockButton = button(panel,509,5,91,24,"",function()
      db.orbLocked=not db.orbLocked
      repaint()
    end)
    button(panel,606,5,64,24,"关闭",function() panel:Hide() end)
    panel.realButton=marketTab(14,"真实股票",false,showReal)
    panel.exchangeButton=marketTab(346,"艾泽拉斯交易所",true,function()
      if not visible(panel.exchange) then W.exchange(1) end
    end)

    local real=CreateFrame("Frame",nil,panel)
    real:SetAllPoints(panel)
    panel.real=real
    box(real,15,82,237,29,0.19,0.29,0.37,1)
    box(real,16,83,235,27,0.026,0.049,0.075,1,3)
    panel.placeholder = label(real,25,82,218,29,"GameFontHighlightSmall","LEFT",ink(dim,"代码、简称或输入「海外」"))
    local edit = CreateFrame("EditBox",nil,real)
    panel.input = edit
    edit:SetAutoFocus(false)
    edit:SetFontObject(ChatFontNormal or GameFontHighlight)
    uiFont(edit,1)
    edit:SetSize(219,27)
    edit:SetPoint("TOPLEFT",real,"TOPLEFT",24,-83)
    edit:SetMaxLetters(40)
    edit:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
    edit:SetScript("OnEnterPressed",runSearch)
    edit:SetScript("OnTextChanged",function(self)
      if self:GetText()=="" then panel.placeholder:Show() else panel.placeholder:Hide() end
    end)
    panel.find = button(real,258,82,68,29,"查找",runSearch,true)
    panel.home = button(real,332,82,112,29,"我的自选",goHome)
    panel.chatButton = button(real,450,82,107,29,"私聊设置",showChatSettings)
    panel.helpButton = button(real,563,82,108,29,"常用命令",showHelp)

    box(real,14,120,658,24,0.087,0.134,0.18,1)
    panel.heading = label(real,23,120,122,24,"GameFontHighlightSmall")
    label(real,165,120,70,24,"GameFontHighlightSmall","LEFT",ink(dim,"代码"))
    label(real,237,120,79,24,"GameFontHighlightSmall","RIGHT",ink(dim,"最新价"))
    label(real,323,120,66,24,"GameFontHighlightSmall","RIGHT",ink(dim,"涨跌"))
    label(real,393,120,113,24,"GameFontHighlightSmall","RIGHT",ink(dim,"北京时间"))
    label(real,522,120,141,24,"GameFontHighlightSmall","CENTER",ink(dim,"操作"))
    panel.lines = {}
    for i=1,rowsPerPage do panel.lines[i]=createRow(i) end
    panel.empty = label(real,32,197,622,37,"GameFontNormalLarge","CENTER")
    panel.guide = label(real,26,239,634,29,"GameFontHighlight","CENTER")
    panel.tip = label(real,26,270,634,25,"GameFontHighlightSmall","CENTER")
    panel.detail = label(real,18,407,390,29,"GameFontHighlightSmall")
    panel.prev = button(real,413,408,76,26,"上一页",function() turn(-1) end)
    panel.number = label(real,491,407,101,29,"GameFontHighlightSmall","CENTER")
    panel.next = button(real,594,408,76,26,"下一页",function() turn(1) end)
    panel:EnableMouseWheel(true)
    panel:SetScript("OnMouseWheel",function(_,delta)
      if not visible(panel.chat) and not visible(panel.help) and not visible(panel.exchange) then turn(-delta) end
    end)
    local line=box(panel,14,445,658,1,0.35,0.45,0.48,0.65)
    panel.status = label(panel,18,449,562,31,"GameFontHighlightSmall")
    local sync=button(panel,581,451,89,26,"同步详情",function() SlashCmdList.WOWSTOCKVOICE("status") end)
    local function bottom(widget,parent,x,y)
      widget:ClearAllPoints()
      widget:SetPoint("TOPLEFT",parent,"BOTTOMLEFT",x,y)
    end
    bottom(line,panel,14,41)
    bottom(panel.status,panel,18,37)
    bottom(sync,panel,581,35)
    bottom(panel.detail,real,18,79)
    bottom(panel.prev,real,413,78)
    bottom(panel.number,real,491,79)
    bottom(panel.next,real,594,78)
    panel:SetScript("OnHide",function()
      if panel.languages then panel.languages:Hide() end
      edit:ClearFocus()
      if dragging==panel then panel:StopMovingOrSizing(); dragging=nil end
      if panel.chat then panel.chat:Hide() end
      if panel.help then panel.help:Hide() end
      if panel.exchange then panel.exchange:Hide() end
      if GameTooltip then
        for _,r in ipairs(panel.lines) do if GameTooltip:IsOwned(r) then GameTooltip:Hide() end end
      end
      showCard()
    end)
  end
  openPanel = function(force, deferDraw, focus)
    if not UIParent then return end
    if not panel then createPanel() end
    if visible(panel) and not force then panel:Hide(); return end
    local scale = math.min(0.94,(UIParent:GetWidth()-16)/686,(UIParent:GetHeight()-16)/486)
    panel:SetScale(math.max(0.3,scale))
    position(panel,"panelPos")
    panel:Show()
    if panel.chat then panel.chat:Hide() end
    if panel.help then panel.help:Hide() end
    if panel.exchange then panel.exchange:Hide() end
    if not deferDraw then goHome(focus) end
  end

  local function paintPanel(now, status)
    local list = hits or realList
    local count = pages(#list,rowsPerPage)
    page = math.min(page,count)
    local first = (page-1)*rowsPerPage
    panel.home.caption:SetText(L("我的自选 ") .. ink(teal,#realList))
    panel.heading:SetText(ink(teal,(hits and L("搜索结果  ") or L("自选品种  ")) .. #list))
    for i,row in ipairs(panel.lines) do
      local ticker = list[first+i]
      row.ticker = ticker
      if ticker then
        local stock = lookup[ticker]
        row.name:SetText(ink(not hits and panel.previewFocus==ticker and teal or white,clipped(displayName(stock),27)))
        row.code:SetText(ink(dim,stock.kind=="world" and stock.code or ticker:upper()))
        drawPrice(row, stock, W.quote(ticker,now), now)
        if hits then
          row.top:Hide(); row.del:Hide(); row.add:Show()
          row.add.caption:SetText(selected[ticker] and ink(teal,L("已加入")) or L("加入自选"))
        else
          row.add:Hide(); row.del:Show()
          if first+i == 1 then row.top:Hide() else row.top:Show() end
        end
        row:Show()
      else row:Hide() end
    end
    local empty = #list==0
    panel.empty:SetText(empty and ink(gold,hits and L("没有匹配的品种") or L("还没有自选行情")) or "")
    panel.guide:SetText(empty and (hits and L("试试六位代码、公司简称或带交易所的代码") or L("在上方输入代码或名称，点查找后加入自选")) or "")
    panel.tip:SetText(empty and ink(dim,hits and L("例如 SH000001 查上证指数，SZ000001 查平安银行") or L("也能按住 Shift 点击聊天里的〔行情〕直接添加")) or "")
    local abroad=hits and list[first+1] and lookup[list[first+1]].kind=="world"
    panel.detail:SetText(ink(dim,abroad and L("悬停看发法  ·  $ 为美元，bp 为基点") or hits and L("同名品种分开显示，核对交易所后加入。") or L("自选仅自己可见  ·  红涨绿跌  ·  橙色为缓存")))
    panel.number:SetText(ink(white,page .. " / " .. count))
    if page>1 then panel.prev:Show() else panel.prev:Hide() end
    if page<count then panel.next:Show() else panel.next:Hide() end
    panel.status:SetText(status)
  end

  -- Schedule one callback for the whole view. Never poll on every frame or
  -- consume slots for an empty list, a hidden preview, or a closed panel.
  local expires
  function W.quote(ticker, now)
    local q = ns.cachedQuote and ns.cachedQuote(ticker,now) or WoWStockQuoteCache[ticker]
    if lookup[ticker].kind=="az" then
      expires=math.min(expires or math.huge,azDay(now)+86400)
    elseif q and q.epoch and q.epoch + 181 > now then
      expires = math.min(expires or math.huge, q.epoch+181)
    end
    return q
  end
  local function wakeAt(now, when)
    if pending and pending.when == when then return end
    if pending and pending.timer then pending.timer:Cancel() end
    pending = nil
    if not when or not C_Timer then return end
    local ticket = {when=when}
    pending = ticket
    local function wake()
      if ticket ~= pending then return end
      pending = nil
      repaint()
    end
    local delay = math.max(1,when-now)
    if C_Timer.NewTimer then ticket.timer = C_Timer.NewTimer(delay,wake)
    elseif C_Timer.After then C_Timer.After(delay,wake) end
  end
  repaint = function()
    if not db then return end
    if orb then
      orb.count:SetText(#db.list == 0 and "+" or tostring(#db.list))
      if db.pinned then orb.ring:SetVertexColor(0.98,0.78,0.43,1)
      else orb.ring:SetVertexColor(0.4,0.85,0.74,1) end
    end
    local now = GetServerTime()
    local large, small = visible(panel), visible(card)
    -- Capture right-click only while pinned. Retry after combat if needed.
    if small and card.SetPassThroughButtons and card.mousePinned~=db.pinned
        and not (InCombatLockdown and InCombatLockdown()) then
      local ok
      if db.pinned then ok=pcall(card.SetPassThroughButtons,card,"MiddleButton")
      else ok=pcall(card.SetPassThroughButtons,card,"RightButton","MiddleButton") end
      if ok then card.mousePinned=db.pinned end
    end
    if not large and not small then wakeAt(now,nil); return end
    if large then
      panel.language.caption:SetText(I.active=="zhCN" and "语言" or I.active=="zhTW" and "語言" or I.active:sub(1,2):upper().." ▾")
      panel.pinButton.caption:SetText(db.pinned and not db.hidden and L("改为悬停") or L("固定小窗"))
      panel.lockButton.caption:SetText(db.orbLocked and L("解锁浮球") or L("锁定浮球"))
    end
    local preferences = large and (visible(panel.chat) or visible(panel.help))
    local exchange = large and visible(panel.exchange)
    if large then
      -- Keep both market tabs at the same screen coordinates while the
      -- real watchlist grows, or when moving to a full-height subpage.
      local n=#(hits or realList)
      local lines=(exchange or preferences) and rowsPerPage or (n==0 and 6 or math.min(rowsPerPage,math.max(2,n)))
      local height=486-(rowsPerPage-lines)*26
      if panel:GetHeight()~=height and dragging~=panel then
        panel:SetHeight(height)
        panel.edgeL:SetHeight(height); panel.edgeR:SetHeight(height)
        position(panel,"panelPos")
      end
      panel.realButton:Mark(not exchange)
      panel.exchangeButton:Mark(not not exchange)
      panel.fontValue:SetText(ink(white,db.fontSize))
      shown(panel.real,not exchange and not preferences)
    end
    local tracking = exchange and panel.exchange.tab<=2
    local wantAZ,wantCN,wantWorld,live = tracking,false,false,false
    local function include(list,first,n)
      for i=first,math.min(first+n-1,#list) do
        local stock=lookup[list[i]]
        if stock.kind=="az" then wantAZ=true
        elseif stock.kind=="world" then
          wantWorld=true
          local unit=stock.unit
          if unit~="equity" and unit~="adr" and unit~="etfUS" and unit~="etn"
              and not (unit=="points" and stock.code~="DXY" and stock.code:sub(1,2)~="HS") then live=true end
        else wantCN=true end
      end
    end
    if large and not preferences and not exchange then
      local list=hits or realList
      include(list,(math.min(page,pages(#list,rowsPerPage))-1)*rowsPerPage+1,rowsPerPage)
    end
    if small then
      local real,az=cardRanges()
      include(realList,real.first,real.n)
      include(azList,az.first,az.n)
    end
    local active=wantAZ or wantCN or wantWorld
    local mode=wantWorld and {cn=wantCN,az=wantAZ,live=live} or wantAZ and (wantCN and "both" or "az") or nil
    local batch, snapshot, due, used, total, pause, worldBatch
    if ns.watchBatch then
      batch, snapshot, due, used, total, pause, worldBatch = ns.watchBatch(now,active,mode)
    else pause = L("仅基础缓存") end
    local midnight=now-(now+28800)%86400
    local closed=batch and batch>=midnight+933*60 and now>=midnight+935*60
    local stamp = batch and ((closed and L("末批 ") or L("批次 ")) .. bj(batch)) or snapshot and (L("快照 ") .. bj(snapshot,"%H:%M:%S")) or L("本地缓存")
    if wantWorld then
      stamp=(wantCN and batch and (L("国内 ")..bj(batch).."  ") or "")..(worldBatch and (L("海外 ")..bj(worldBatch)) or L("海外本地缓存"))
    end
    local daily=exchange or (wantAZ and not wantCN and not wantWorld)
    local dailyReady=daily and Paper.ready(now)
    local status = daily and ink(gold,dailyReady and (L("势力定价 ")..bj(azDay(now),"%m-%d %H:%M")) or L("等待今日定价")) or ink(teal,stamp)
    if total then status = status .. ink(dim,L("   ·   已用 ") .. used .. "/" .. total) end
    if dailyReady then status=status .. ink(dim,L("   ·   下次定价 ")..bj(azDay(now)+86400,"%m-%d %H:%M"))
    elseif active and closed and not daily and not wantWorld then status=status .. ink(dim,L("   ·   今日国内行情已收盘"))
    elseif active and pause then status = status .. ink(stale,"   ·   " .. pause)
    elseif active and due then
      status = status .. ink(dim, L("   ·   下次检查 ") .. bj(due > now and due or now,"%H:%M:%S"))
    elseif not active then status = status .. ink(dim,L("   ·   无需读取")) end
    if not snapshot and startupQuotes==0 and not daily and not pause then
      status=ink(stale,L("无行情数据"))..ink(dim," · "..L("行情同步需要独立助手和可用的数据源。"))
    end
    expires = nil
    if exchange then
      if tracking then expires=azDay(now)+86400 end
      paintExchange(now)
      panel.status:SetText(status)
    elseif preferences and visible(panel.help) then
      panel.status:SetText(ink(teal,"/wst") .. ink(dim,L("  可代替 /wstock   ·   Shift+左键点击聊天中的〔行情〕加入自选")))
    elseif preferences then
      paintChatSettings()
      panel.status:SetText(ink(teal,"SATLOOT v" .. version) .. ink(dim,L("   ·   个人自选不会发布到聊天频道")))
    elseif large then paintPanel(now,status) end
    if small then paintCard(now,stamp) end
    local tick = active and due and math.max(now+1,due) or nil
    if wantCN and batch and batch>=midnight+933*60 and not closed then
      tick=math.min(tick or math.huge,midnight+935*60)
    end
    if expires and (not tick or expires < tick) then tick = expires end
    wakeAt(now,tick)
  end
  W.update = repaint

  local flight,boat,craftUntil=false,false,0
  local function detectFlight()
    if not UnitOnTaxi then return end
    local ok,value=pcall(UnitOnTaxi,"player")
    if not ok or (issecretvalue and issecretvalue(value)) then return end
    local entered=value and not flight
    flight=not not value
    if entered and db.flight then W.exchange(1,true) end
  end
  local function checkBoat()
    if not db.boat or not GetSubZoneText then boat=false; return end
    local ok,zone=pcall(GetSubZoneText)
    if not ok or (issecretvalue and issecretvalue(zone)) or type(zone)~="string" then return end
    local aboard=false
    if not zone:find("码头",1,true) and not zone:find("港口",1,true) and not zone:find("飞艇",1,true) then
      for _,word in ipairs({"船舱","甲板","船上","渡船","客船","航船"}) do
        if zone:find(word,1,true) then aboard=true; break end
      end
    end
    local entered=aboard and not boat
    boat=aboard
    if entered then W.exchange(1,true) end
  end
  local function crafting(channel)
    local fn=channel and (UnitChannelInfo or ChannelInfo) or (UnitCastingInfo or CastingInfo)
    if not fn then return end
    local ok,name,_,_,startMS,endMS,trade
    if fn==UnitCastingInfo or fn==UnitChannelInfo then
      ok,name,_,_,startMS,endMS,trade=pcall(fn,"player")
    else ok,name,_,_,startMS,endMS,trade=pcall(fn) end
    if not ok or (issecretvalue and (issecretvalue(name) or issecretvalue(trade))) or not name then return end
    if not trade and TradeSkillFrame and TradeSkillFrame:IsShown() and GetTradeSkillSelectionIndex and GetTradeSkillInfo then
      local good,index=pcall(GetTradeSkillSelectionIndex)
      if good and index and index>0 then
        local valid,recipe=pcall(GetTradeSkillInfo,index)
        trade=valid and recipe==name
      end
    end
    if not trade then return end
    local duration=6
    if not (issecretvalue and (issecretvalue(startMS) or issecretvalue(endMS))) and
        type(startMS)=="number" and type(endMS)=="number" then
      duration=math.min(300,math.max(2,math.ceil((endMS-startMS)/1000)+2))
    end
    local now=GetServerTime()
    local first=now>=craftUntil
    craftUntil=now+duration
    if first then W.exchange(1,true) end
  end
  function W.activity(event,unit)
    if not db or not UIParent then return end
    if event=="UNIT_SPELLCAST_START" or event=="UNIT_SPELLCAST_CHANNEL_START" then
      if db.craft and unit=="player" then crafting(event=="UNIT_SPELLCAST_CHANNEL_START") end
    elseif event=="TRADE_SKILL_CLOSE" or event=="CRAFT_CLOSE" then craftUntil=0
    elseif event=="PLAYER_ENTERING_WORLD" or event=="TAXIMAP_CLOSED" or event=="PLAYER_CONTROL_LOST" or event=="PLAYER_CONTROL_GAINED" then
      detectFlight()
      if C_Timer and C_Timer.After and UnitOnTaxi then
        C_Timer.After(0.4,detectFlight)
        C_Timer.After(1.5,detectFlight)
      end
      if event=="PLAYER_ENTERING_WORLD" then checkBoat() end
    else checkBoat() end
  end

  function W.command(command)
    local verb, term = command:match("^(%S+)%s*(.-)$")
    if verb=="lang" or verb=="language" or verb=="语言" or verb=="語言" then
      if term=="" or not setLanguage(term) then
        if UIParent then showLanguages() else localNotice("/wst lang auto · zhCN zhTW enUS deDE frFR esES ptBR itIT ruRU koKR") end
      end
    elseif command=="" or command=="panel" or command=="watch" then
      openPanel(true)
    elseif (command=="us" or command=="海外") and UIParent then
      if not visible(panel) then openPanel(true,true) end
      if panel.exchange then panel.exchange:Hide() end
      if panel.help then panel.help:Hide() end
      if panel.chat then panel.chat:Hide() end
      panel.input:SetText(I.column<=1 and "海外" or "US")
      runSearch()
    elseif command=="az" or command=="exchange" or command=="交易所" then W.exchange(1)
    elseif command=="sim" or command=="模拟盘" then W.exchange(2)
    elseif command=="travel" then W.exchange(4)
    elseif command=="help" and UIParent then showHelp()
    elseif (command=="chat" or command=="聊天") and UIParent then showChatSettings()
    elseif command=="show" then setOrb(false)
    elseif command=="hide" then
      setOrb(true)
      localNotice(L("浮球和小窗已隐藏。输入 /wst reset 找回，或打开 /wst 点「找回悬浮窗」。"))
    elseif command=="pin" then pin()
    elseif command=="pin on" then pin(true)
    elseif command=="pin off" then pin(false)
    elseif command=="reset" then recover(true)
    elseif verb=="add" or verb=="del" then
      local ticker = resolve(term)
      if not ticker then
        if term~="" and UIParent then
          openPanel(true)
          panel.input:SetText(term)
          runSearch()
        end
        localNotice(L("请指定唯一品种。可用 /wstock 打开面板，在搜索结果中选择。"))
      elseif verb=="add" then W.add(ticker)
      elseif change(ticker,"del") then localNotice(displayName(lookup[ticker]) .. L(" 已移出个人自选。"))
      else localNotice(L("该品种不在自选中。")) end
    else return false end
    return true
  end
end

local events = CreateFrame("Frame")
local announced = false
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent", function(self, eventName, addon, ...)
  if eventName == "PLAYER_ENTERING_WORLD" then
    if announced then Watch.activity(eventName); return end
    announced = true
    if C_Timer and C_Timer.After then C_Timer.After(1, loadedNotice) else loadedNotice() end
    Watch.create()
    Watch.activity(eventName)
    return
  elseif eventName == "MODIFIER_STATE_CHANGED" then
    if addon=="LSHIFT" or addon=="RSHIFT" or addon=="SHIFT" then Watch.modifier() end
    return
  elseif Replies.events[eventName] or eventName=="CHAT_MSG_WHISPER_INFORM" then
    Replies.receive(eventName, addon, select(1, ...), select(11, ...))
    return
  elseif eventName=="GROUP_ROSTER_UPDATE" or eventName=="GROUP_LEFT" or eventName=="GROUP_JOINED" then
    Replies.groupChanged()
    return
  elseif eventName == "PLAYER_REGEN_ENABLED" then
    if ns.onCombatEnd then ns.onCombatEnd() end
    Watch.update()
    return
  elseif eventName == "ADDON_ACTION_BLOCKED" or eventName == "ADDON_ACTION_FORBIDDEN" then
    local action = ...
    if addon == "WoWStockVoice" and type(action) == "string"
      and (action:find("SendChatMessage", 1, true) or action == "UNKNOWN()") then
      Replies.blockedAction()
    end
    return
  end
  if eventName~="ADDON_LOADED" then Watch.activity(eventName,addon); return end
  if addon ~= "WoWStockVoice" then return end
  self:UnregisterEvent("ADDON_LOADED")
  if type(WoWStockVoiceSettings)~="table" then WoWStockVoiceSettings={} end
  I.apply(WoWStockVoiceSettings.language)
  ns.beginQuotes(GetServerTime())
  Watch.init()
  self:RegisterEvent("PLAYER_ENTERING_WORLD")
  self:RegisterEvent("PLAYER_REGEN_ENABLED")
  local filter=ChatFrame_AddMessageEventFilter or (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter)
  for event in pairs(Replies.events) do
    pcall(self.RegisterEvent,self,event)
    if filter then pcall(filter,event,annotate) end
  end
  self:RegisterEvent("CHAT_MSG_WHISPER_INFORM")
  self:RegisterEvent("GROUP_ROSTER_UPDATE")
  if filter then pcall(filter,"CHAT_MSG_CHANNEL",annotate) end
  self:RegisterEvent("MODIFIER_STATE_CHANGED")
  self:RegisterEvent("ADDON_ACTION_BLOCKED")
  self:RegisterEvent("ADDON_ACTION_FORBIDDEN")
  for _,event in ipairs({"GROUP_LEFT","GROUP_JOINED","PLAYER_CONTROL_LOST","PLAYER_CONTROL_GAINED","TAXIMAP_CLOSED",
      "ZONE_CHANGED","ZONE_CHANGED_INDOORS","ZONE_CHANGED_NEW_AREA","UNIT_SPELLCAST_START",
      "UNIT_SPELLCAST_CHANNEL_START","TRADE_SKILL_CLOSE","CRAFT_CLOSE"}) do
    pcall(self.RegisterEvent,self,event)
  end
  local function onQuoteLink(link, _, mouseButton)
    if (issecretvalue and issecretvalue(link)) or type(link) ~= "string" then return end
    local key = link:match("^wowstockvoice:([a-zA-Z]*%d%d%d%d%d%d)$") or link:match("^wowstockvoice:(az%d%d%d)$")
      or link:match("^wowstockvoice:(us[a-z0-9]+)$")
    if not key then return end
    local code = resolve(key)
    if mouseButton == "LeftButton" and IsShiftKeyDown and IsShiftKeyDown() then Watch.add(code)
    else showQuote(code) end
  end
  if hooksecurefunc then
    if ChatFrameUtil and ChatFrameUtil.SetItemRef and not SetItemRef then
      pcall(hooksecurefunc,ChatFrameUtil,"SetItemRef",onQuoteLink)
    else pcall(hooksecurefunc,"SetItemRef",onQuoteLink) end
  end
end)

SLASH_WOWSTOCKVOICE1 = "/wstock"
SLASH_WOWSTOCKVOICE2 = "/wst"
SLASH_WOWSTOCKVOICE3 = "/satloot"
SlashCmdList.WOWSTOCKVOICE = function(input)
  local command = input:match("^%s*(.-)%s*$")
  if Watch.command(command) then return end
  if Replies.command(command) then return end
  local key = resolve(command)
  if command == "on" or command == "off" then
    local enabled = command == "on"
    if not LoggingChat or not pcall(LoggingChat,enabled) then localNotice(L("当前客户端无法访问此聊天功能。")); return end
    print(localPrefix() .. (enabled and L("已开启聊天日志。请启动本机播报助手。") or L("已关闭聊天日志。")))
  elseif command == "groups" then
    WoWStockVoiceSettings.groups = not WoWStockVoiceSettings.groups
    localNotice(WoWStockVoiceSettings.groups and L("已开启小队和团队标记。") or L("已关闭小队和团队标记。"))
    Watch.update()
  elseif command == "public" then
    WoWStockVoiceSettings.public = not WoWStockVoiceSettings.public
    localNotice(WoWStockVoiceSettings.public and L("已标注编号频道。") or L("已关闭编号频道标注。"))
    Watch.update()
  elseif command == "refresh" then
    local note = ns.refreshQuotes and ns.refreshQuotes(GetServerTime())
    Watch.update()
    localNotice((note or "") .. ns.quoteStatus())
    if ns.readSchedule then localNotice(ns.readSchedule(GetServerTime())) end
  elseif command == "reply" or command:match("^reply%s+") then
    Replies.draft(command:match("^reply%s+(.+)$"))
  elseif key then
    -- Slash commands need a lasting local response. Leave the cursor tooltip
    -- to clicks on the chat link, where the user is already pointing at it.
    local ok, text = pcall(quoteText, key, false, GetServerTime())
    if not ok then
      localNotice(L("读取 ") .. command .. L(" 时出错，请用 /wstock status 查看加载状态。"))
    elseif text then
      localNotice(text)
    else
      localNotice(displayName(lookup[key]) .. " " .. lookup[key].code .. L(" 暂无报价。"))
    end
    localNotice(ns.quoteStatus())
  elseif key == false then
    localNotice(L("有多个同名品种，请用六位代码、交易所前缀或完整简称查询。"))
  elseif command == "version" then
    loadedNotice()
  elseif command ~= "help" and command ~= "status" then
    localNotice(L("未识别股票代码或简称。可输入 /wst 510300、/wst NVDA 或 /wst us 查看海外品种。"))
  else
    localNotice("v"..version..L(" · 只私聊提问者 · ")..Replies.summary().." · "..ns.quoteStatus())
    Replies.details()
    if ns.readSchedule then localNotice(ns.readSchedule(GetServerTime())) end
    if command ~= "status" then
      localNotice(L("/wstock 自选面板 · add/del 代码 增删自选 · pin 常驻 · hide/show 浮球 · reset 复位"))
      localNotice(L("/wst chat 私聊设置 · /wst private on 开启三频道私聊 · /wst auto off 全关 · /wst reply 私聊草稿"))
    end
  end
end
