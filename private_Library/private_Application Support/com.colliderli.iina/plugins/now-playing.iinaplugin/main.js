// 再生中のファイルの名前と再生位置を、動画の下部に数秒だけ表示する。表示中にもう一度押すと消える。
// キーは input_conf/my.conf と重複すると無効になる（IINA の仕様で my.conf 側が優先される）。
const { core, event, menu, mpv, overlay } = iina;

const KEY = "a";
const SHOW_MS = 3000;
const UPDATE_MS = 250;

let ready = false;
let updateTimer = null;
let hideTimer = null;

function loadOverlay() {
  overlay.loadFile("overlay.html");
  ready = true;
}

function update() {
  overlay.postMessage("update", {
    // IINA は値を JavaScript のテンプレート文字列に埋め込んで渡すので、` や ${ を含む名前で壊れないようにする
    name: encodeURIComponent(mpv.getString("filename") || ""),
    position: mpv.getNumber("time-pos"),
    duration: mpv.getNumber("duration"),
    index: mpv.getNumber("playlist-pos-1"),
    count: mpv.getNumber("playlist-count"),
  });
}

function hide() {
  clearInterval(updateTimer);
  clearTimeout(hideTimer);
  updateTimer = hideTimer = null;
  overlay.hide();
}

function toggle() {
  if (updateTimer) {
    hide();
    return;
  }
  if (!ready || !mpv.getString("path")) return;
  update();
  overlay.show();
  updateTimer = setInterval(update, UPDATE_MS);
  hideTimer = setTimeout(hide, SHOW_MS);
}

// 再生中にプラグインを有効にした場合は、window-loaded がもう来ないのでここで読み込む
if (core.window.loaded) {
  loadOverlay();
} else {
  event.on("iina.window-loaded", loadOverlay);
}

menu.addItem(menu.item("ファイル名と再生位置を表示", toggle, { keyBinding: KEY }));
