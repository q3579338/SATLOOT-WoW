"""Standalone SATLOOT Free companion. Starting the app does not enable syncing."""
import argparse
import json
import locale
import os
from pathlib import Path
import queue
import threading
import time
import sys

from public_sync import Session, SyncError

VERSION = "1.10.1"
LANGS = ("简体中文","繁體中文","English","Deutsch","Français","Español","Português","Italiano","Русский","한국어")
CODES = ("zhCN","zhTW","en","de","fr","es","pt","it","ru","ko")
WORDS = {
    "path":"插件目录|插件目錄|AddOns folder|AddOns-Ordner|Dossier AddOns|Carpeta AddOns|Pasta AddOns|Cartella AddOns|Папка AddOns|AddOns 폴더",
    "browse":"浏览|瀏覽|Browse|Auswählen|Parcourir|Examinar|Procurar|Sfoglia|Обзор|찾아보기",
    "list":"证券代码，用空格隔开|證券代碼，以空格分開|Symbols, separated by spaces|Kürzel mit Leerzeichen trennen|Codes séparés par des espaces|Símbolos separados por espacios|Códigos separados por espaços|Simboli separati da spazi|Коды через пробел|종목 코드 (공백으로 구분)",
    "cn":"全部沪深京品种|所有滬深京商品|All mainland China|Alle Titel in Festlandchina|Chine continentale|China continental|China continental|Cina continentale|Материковый Китай|중국 본토 전체",
    "us":"美股与主要指数|美股與主要指數|US stocks & major indices|US-Aktien und Indizes|Actions US et indices|Acciones de EE. UU. e índices|Ações dos EUA e índices|Azioni USA e indici|Акции США и индексы|미국 주식 및 주요 지수",
    "daily":"日度汇率与美债|每日匯率與美債|Daily FX & US yields|Tageskurse und US-Zinsen|Devises et taux US du jour|Divisas y bonos de EE. UU. al día|Câmbio e títulos dos EUA por dia|Cambi e rendimenti USA del giorno|Курсы валют и ставки США за день|일별 환율 및 미국 국채",
    "market":"证券行情源|證券行情來源|Securities feed|Kursquelle|Source des cours|Fuente de cotizaciones|Fonte de cotações|Fonte delle quotazioni|Биржевые данные|증권 시세 출처",
    "fx":"日度汇率源|每日匯率來源|Daily FX source|Tägliche Wechselkurse|Source des devises|Cambio diario|Câmbio diário|Cambio giornaliero|Ежедневные курсы|일별 환율 출처",
    "once":"同步一次|同步一次|Sync once|Einmal abrufen|Actualiser|Actualizar|Atualizar|Aggiorna|Обновить|한 번 동기화",
    "loop":"每 3 分钟同步|每 3 分鐘同步|Sync every 3 min|Alle 3 Min. abrufen|Toutes les 3 min|Cada 3 min|A cada 3 min|Ogni 3 min|Каждые 3 мин|3분마다 동기화",
    "stop":"停止|停止|Stop|Stopp|Arrêter|Detener|Parar|Ferma|Остановить|중지",
    "ready":"选择目录，填写代码或勾选市场。|選擇目錄，輸入代碼或勾選市場。|Select a folder and enter symbols or select a market.|Ordner und Märkte wählen oder Kürzel eingeben.|Choisissez un dossier et des codes ou des marchés.|Elige una carpeta y añade códigos o mercados.|Escolha uma pasta e códigos ou mercados.|Scegli la cartella e inserisci simboli o mercati.|Выберите папку и укажите коды или рынки.|폴더를 선택하고 코드 또는 시장을 지정하세요.",
    "pending":"正在连接|連線中|Connecting|Verbindung wird hergestellt|Connexion|Conectando|Conectando|Connessione|Подключение|연결 중",
    "running":"同步中|同步中|Syncing|Abruf|Synchronisation|Sincronizando|Sincronizando|Sincronizzazione|Загрузка|동기화 중",
    "off":"已停止|已停止|Stopped|Angehalten|Arrêté|Detenido|Parado|Fermato|Остановлено|중지됨",
    "ok":"本次收到|本次收到|Received|Empfangen|Reçus|Recibidos|Recebidos|Ricevuti|Получено|수신",
    "cache":"缓存属于另一助手，已停止，未覆盖。|快取屬於其他助手，已停止覆寫。|Another helper owns this cache. No overwrite.|Fremder Cache bleibt erhalten.|Cache d’un autre outil conservé.|Caché de otro programa protegida.|Cache de outro app preservado.|Cache di un altro programma protetta.|Чужой кэш не перезаписан.|다른 도우미의 캐시를 유지합니다.",
    "folder":"请选装有 1.10.x 主插件及 96 个数据模块的 AddOns 目录。|請選含 1.10.x 主插件及 96 個資料模組的 AddOns 目錄。|Choose the AddOns folder with SATLOOT 1.10.x and all 96 data modules.|AddOns mit SATLOOT 1.10.x und 96 Modulen auswählen.|Choisissez AddOns avec SATLOOT 1.10.x et ses 96 modules.|Selecciona AddOns con SATLOOT 1.10.x y 96 módulos.|Escolha AddOns com SATLOOT 1.10.x e 96 módulos.|Scegli AddOns con SATLOOT 1.10.x e 96 moduli.|Выберите AddOns с SATLOOT 1.10.x и 96 модулями.|SATLOOT 1.10.x 및 데이터 모듈 96개가 설치된 AddOns 폴더를 선택하세요.",
    "network":"无有效报价，保留旧数据|無有效報價，保留舊資料|No valid quotes. Cache retained.|Keine gültigen Kurse. Cache behalten.|Aucun cours valide. Cache conservé.|Sin datos válidos. Caché conservada.|Sem cotações válidas. Cache mantido.|Nessuna quotazione valida. Cache intatta.|Нет данных. Кэш сохранён.|유효한 시세가 없어 캐시를 유지합니다.",
    "older":"只收到更早的行情，已保留缓存。|只收到舊報價，已保留快取。|Older quotes ignored.|Ältere Kurse verworfen.|Anciens cours ignorés.|Se ignoraron datos antiguos.|Dados antigos ignorados.|Dati precedenti ignorati.|Старые котировки пропущены.|이전 시세는 무시했습니다.",
    "busy":"此目录已有助手运行。|此目錄已有助手執行。|A helper is already running here.|Hier läuft bereits eine Instanz.|Un outil est déjà actif ici.|Ya hay una instancia activa.|Já existe uma instância ativa.|App già attiva qui.|Уже запущено для этой папки.|이 폴더에 이미 실행 중입니다.",
    "symbols":"不支持或有重名，请用完整代码|不支援或有重名，請用完整代碼|Unknown or ambiguous symbol|Unbekanntes oder mehrdeutiges Kürzel|Code inconnu ou ambigu|Código desconocido o ambiguo|Código desconhecido ou ambíguo|Codice non valido o ambiguo|Неизвестный или неоднозначный код|지원되지 않거나 모호한 코드",
    "empty":"请输入代码或勾选市场。|請輸入代碼或選擇市場。|Enter symbols or choose a market.|Kürzel oder Markt wählen.|Saisissez un code ou un marché.|Indica un símbolo o mercado.|Digite um código ou mercado.|Indica un simbolo o mercato.|Укажите код или рынок.|코드 또는 시장을 지정하세요.",
    "io":"无法读写，请检查目录和权限。|無法讀寫，請檢查目錄與權限。|Check the folder and write access.|Ordner und Schreibrechte prüfen.|Vérifiez le dossier et les droits.|Comprueba la carpeta y los permisos.|Confira a pasta e as permissões.|Verifica cartella e permessi.|Проверьте папку и права записи.|폴더와 쓰기 권한을 확인하세요.",
    "fine":"箭头表示缺报价时的备用源。美债取自美国财政部。选中代码会发送给行情源，行情可能延迟。|箭頭表示備援來源。美債來自美國財政部。代碼會傳送至資料來源，報價可能延遲。|Arrows show fallback order. US yields from US Treasury. Selected symbols go to providers. Quotes may be delayed.|Pfeile zeigen die Ersatzquelle. US-Zinsen vom US Treasury. Kürzel gehen an Anbieter. Kurse evtl. verzögert.|Les flèches indiquent le basculement. Taux du Trésor américain. Codes transmis aux fournisseurs. Retard possible.|Las flechas indican el orden. Tasas del Tesoro de EE. UU. Los proveedores reciben códigos. Puede haber retrasos.|Setas indicam a fonte alternativa. Juros do Tesouro dos EUA. Códigos enviados às fontes. Pode haver atraso.|Le frecce indicano la riserva. Tassi del Tesoro USA. I fornitori ricevono i simboli. Possibili ritardi.|Стрелки указывают резервный источник. Ставки Казначейства США. Коды передаются поставщикам. Возможны задержки.|화살표는 예비 출처입니다. 미국 국채는 미 재무부 자료입니다. 코드가 제공처에 전송되며 시세가 지연될 수 있습니다.",
}


def language():
    code = (locale.getlocale()[0] or "en").lower().replace("-", "_")
    if os.name == "nt":
        import ctypes
        code = locale.windows_locale.get(ctypes.windll.kernel32.GetUserDefaultUILanguage(),code).lower()
    if code.startswith("zh"):
        return int(any(tag in code for tag in ("tw","hk","hant","mo")))
    return next((i for i,c in enumerate(CODES) if code.startswith(c)),2)


def msg(key, index):
    return WORDS[key].split("|")[index]


def gui():
    import tkinter as tk
    from tkinter import filedialog, ttk
    path = Path(os.environ.get("LOCALAPPDATA") or Path.home()) / "SATLOOT" / "Free" / "settings.json"
    try:
        cfg = json.loads(path.read_text("utf8"))
        if not isinstance(cfg,dict):
            cfg = {}
    except (OSError, ValueError):
        cfg = {}
    def pref(key, fallback, size):
        value = cfg.get(key)
        return value if type(value) is int and 0<=value<size else fallback

    root = tk.Tk()
    root.title("SATLOOT Free  ·  " + VERSION)
    root.configure(bg="#17232f")
    root.resizable(True, True)
    root.columnconfigure(0,weight=1)
    base = tk.Frame(root,bg="#17232f",padx=22,pady=18)
    base.grid(sticky="nsew")
    base.columnconfigure(0,weight=1)
    style = ttk.Style()
    style.theme_use("clam")
    style.configure("TButton",padding=(12,8),foreground="#f2f7fc",background="#3a4d5d",borderwidth=0)
    style.map("TButton",background=[("disabled","#263646"),("active","#3f6274")],foreground=[("disabled","#9cabb6")])
    style.configure("Go.TButton",background="#117567")
    style.map("Go.TButton",background=[("disabled","#263646"),("active","#0f907a")])
    style.configure("TEntry",padding=7)
    style.configure("TCombobox",padding=6)
    style.configure("TCheckbutton",background="#17232f",foreground="#e4eff5")
    style.map("TCheckbutton",background=[("active","#293d4b")],foreground=[("disabled","#9cabb6")])
    controls, labels = [], {}
    def caption(row, key):
        w=tk.Label(base,bg="#17232f",fg="#a7c3d2",anchor="w")
        w.grid(row=row,column=0,columnspan=2,sticky="ew",pady=(12,4))
        labels[key]=w
        return w

    tk.Label(base,text="SATLOOT   /   Free",fg="#86ecdb",bg="#17232f",font=("Segoe UI",16,"bold")).grid(row=0,column=0,sticky="w")
    lang=ttk.Combobox(base,values=LANGS,state="readonly",width=15)
    lang.current(pref("lang", language(),10))
    lang.grid(row=0,column=1,sticky="e")
    def tr(key):
        return msg(key,lang.current())

    folder=tk.StringVar(value=cfg.get("folder",""))
    symbols=tk.StringVar(value=cfg.get("text",""))
    def browse():
        selected=filedialog.askdirectory(title=tr("path"),mustexist=True)
        if selected:
            folder.set(selected)
    caption(1,"path")
    entry=ttk.Entry(base,textvariable=folder,width=55)
    entry.grid(row=2,column=0,sticky="ew",padx=(0,8))
    labels["browse"]=ttk.Button(base,command=browse)
    labels["browse"].grid(row=2,column=1,sticky="ew")
    caption(3,"list")
    codeBox=ttk.Entry(base,textvariable=symbols)
    codeBox.grid(row=4,column=0,columnspan=2,sticky="ew")
    tk.Label(base,text="601919   SH000001   510300   NVDA   QQQ   EURUSD   US10Y",bg="#17232f",fg="#95adbd",anchor="w").grid(row=5,column=0,columnspan=2,sticky="ew",pady=(4,6))
    controls.extend((entry,codeBox,labels["browse"]))
    flags={}
    for i,key in enumerate(("cn","us","daily")):
        flags[key]=tk.BooleanVar(value=cfg.get(key) is True)
        labels[key]=ttk.Checkbutton(base,variable=flags[key])
        labels[key].grid(row=i+6,column=0,columnspan=2,sticky="w",pady=2)
        controls.append(labels[key])
    pickers={}
    for offset,(key,opts) in enumerate((("market",("Tencent → Eastmoney","Eastmoney → Tencent","Tencent","Eastmoney")),
                                        ("fx",("ECB → Bank of Canada","Bank of Canada → ECB","ECB","Bank of Canada")))):
        caption(9+offset*2,key)
        box=ttk.Combobox(base,values=opts,state="readonly")
        box.grid(row=10+offset*2,column=0,columnspan=2,sticky="ew")
        box.current(pref(key,0,4))
        pickers[key]=box
    caption(13,"fine").configure(wraplength=540,justify="left")
    bar=tk.Frame(base,bg="#17232f")
    bar.grid(row=14,column=0,columnspan=2,sticky="ew",pady=(10,8))
    for i,key in enumerate(("once","loop","stop")):
        bar.columnconfigure(i,weight=1)
        labels[key]=ttk.Button(bar,style="Go.TButton" if i==1 else "TButton")
        labels[key].grid(column=i,row=0,sticky="ew",padx=(0,5 if i<2 else 0))
    controls.extend((labels["loop"],labels["once"]))
    status=tk.Label(base,bg="#24394a",fg="#9deada",anchor="w",justify="left",wraplength=520,padx=10,pady=8,height=3)
    status.grid(row=15,column=0,columnspan=2,sticky="ew")
    mail=queue.Queue()
    worker=None
    cancel=threading.Event()
    finished=False
    def refresh(*_):
        for key,w in labels.items():
            w.configure(text=tr(key))
        labels["list"].configure(text=tr("list"))
        if not worker and not finished:
            status.configure(text=tr("ready"))
    def enable(active):
        for widget in controls:
            widget.configure(state="disabled" if active else "normal")
        for box in pickers.values():
            box.configure(state="disabled" if active else "readonly")
        labels["stop"].configure(state="normal" if active else "disabled")
    def launch(once):
        nonlocal worker,finished
        if worker:
            return
        params=dict(folder=folder.get().strip(),text=symbols.get().strip(),lang=lang.current(),
                    **{k:v.get() for k,v in flags.items()},**{k:v.current() for k,v in pickers.items()})
        def run():
            try:
                task=Session(params["folder"],params["text"],params["cn"],params["us"],params["daily"],params["market"],params["fx"])
                task.stop=cancel
                path.parent.mkdir(parents=True,exist_ok=True)
                path.write_text(json.dumps(params,ensure_ascii=False),encoding="utf8")
                task.loop(mail.put,lambda a,b:mail.put(("running",a,b)),once)
            except SyncError as exc:
                mail.put(exc)
            except Exception as exc:
                mail.put(SyncError("io",type(exc).__name__))
            finally:
                mail.put("done")
        cancel.clear()
        finished=False
        enable(True)
        status.configure(text=tr("pending"),fg="#9deada")
        worker=threading.Thread(target=run,daemon=False)
        worker.start()
    def drain():
        nonlocal worker,finished
        while not mail.empty():
            item=mail.get()
            if item=="done":
                worker=None
                finished=True
                enable(False)
                if cancel.is_set():
                    status.configure(text=tr("off"))
            elif isinstance(item,SyncError):
                status.configure(text=tr(item.args[0])+" "+" ".join(map(str,item.args[1:])),fg="#ffd293")
            elif isinstance(item,tuple):
                status.configure(text=tr("running")+f"   {item[1]} / {item[2]}",fg="#9deada")
            else:
                report="   ·   ".join(f"{name} {n}" for name,n in item["sources"].items())
                missing=", ".join(item["errors"])
                line=time.strftime("%H:%M:%S",time.localtime(item["written"]))+"    "+tr("ok")+f'   {item["received"]} / {item["requested"]}'
                status.configure(text=line+"\n"+report+("\n⚠ "+missing if missing else ""),
                                 fg="#ffd293" if item["received"]<item["requested"] else "#9deada")
        root.after(175,drain)
    labels["once"].configure(command=lambda:launch(True))
    labels["loop"].configure(command=lambda:launch(False))
    labels["stop"].configure(command=cancel.set)
    lang.bind("<<ComboboxSelected>>",refresh)
    root.protocol("WM_DELETE_WINDOW",lambda:(cancel.set(),root.destroy()))
    refresh()
    enable(False)
    drain()
    root.mainloop()


def main():
    cli=argparse.ArgumentParser()
    cli.add_argument("--addons",type=Path)
    cli.add_argument("--symbols",default="")
    cli.add_argument("--cn",action="store_true")
    cli.add_argument("--us",action="store_true")
    cli.add_argument("--daily",action="store_true")
    cli.add_argument("--once",action="store_true")
    cli.add_argument("--market",type=int,choices=range(4),default=0)
    cli.add_argument("--fx",type=int,choices=range(4),default=0)
    args=cli.parse_args()
    if args.addons is None:
        if len(sys.argv)>1:
            return 2
        gui()
        return 0
    try:
        task=Session(args.addons,args.symbols,args.cn,args.us,args.daily,args.market,args.fx)
        def log(result):
            if sys.stdout:
                print(result,flush=True)
        task.loop(log,lambda *_:None,args.once)
    except Exception as exc:
        if sys.stderr:
            print(str(exc),file=sys.stderr)
        return 1
    return 0


if __name__=="__main__":
    raise SystemExit(main())

