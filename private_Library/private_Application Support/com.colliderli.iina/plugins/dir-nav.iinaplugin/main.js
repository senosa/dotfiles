// 再生中のファイルがあるディレクトリと同じ階層の、前後のディレクトリへ移動して再生する。
// キーは input_conf/my.conf と重複すると無効になる（IINA の仕様で my.conf 側が優先される）。
const { core, file, menu, mpv } = iina;

const PREV_KEY = "x";
const NEXT_KEY = "c";

// IINA が動画として扱う拡張子（Utility.swift の supportedFileExt[.video] と同じ）
const VIDEO_EXTS = new Set(
  ("mkv mp4 avi m4v mov 3gp ts mts m2ts wmv flv f4v asf webm rm rmvb qt dv " +
    "mpg mpeg mxf vob gif ogv ogm").split(" "),
);

// Finder と同じく、数字を数値として比べる（2 の次に 10）
const collator = new Intl.Collator("ja", { numeric: true });

function parentOf(path) {
  return path.slice(0, path.lastIndexOf("/")) || "/";
}

function join(dir, name) {
  return dir === "/" ? `/${name}` : `${dir}/${name}`;
}

// 隠しファイルを除いた名前の一覧を並べ替えて返す。読めないディレクトリは空として扱う
function listNames(dir, wantDir) {
  return (file.list(dir, {}) || [])
    .filter((e) => Boolean(e.isDir) === wantDir && !e.filename.startsWith("."))
    .map((e) => e.filename)
    .sort(collator.compare);
}

function firstVideo(dir) {
  return listNames(dir, false).find((name) =>
    VIDEO_EXTS.has(name.slice(name.lastIndexOf(".") + 1).toLowerCase()),
  );
}

function move(step) {
  const path = mpv.getString("path");
  if (!path || !path.startsWith("/")) {
    core.osd("ローカルのファイルを再生していません");
    return;
  }

  const currentDir = parentOf(path);
  const root = parentOf(currentDir);
  const currentName = currentDir.slice(currentDir.lastIndexOf("/") + 1).normalize();
  const dirs = currentDir === "/" ? [] : listNames(root, true);
  const current = dirs.findIndex((name) => name.normalize() === currentName);
  if (current === -1) {
    core.osd("現在のディレクトリの位置が分かりません");
    return;
  }

  // 動画がないディレクトリは飛ばす
  for (let i = current + step; i >= 0 && i < dirs.length; i += step) {
    const dir = join(root, dirs[i]);
    const video = firstVideo(dir);
    if (video) {
      // 同じディレクトリの残りの動画は、IINA が自動でプレイリストに追加する
      core.open(join(dir, video));
      core.osd(dirs[i]);
      return;
    }
  }
  core.osd(step > 0 ? "次のディレクトリはありません" : "前のディレクトリはありません");
}

menu.addItem(menu.item("前のディレクトリを再生", () => move(-1), { keyBinding: PREV_KEY }));
menu.addItem(menu.item("次のディレクトリを再生", () => move(1), { keyBinding: NEXT_KEY }));
