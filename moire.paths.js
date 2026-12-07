// Shared source and standalone paths. Max supports ~: as the current user's home.
// The standalone launcher seeds Moire Data before starting its Max runtime.
function moire_home(patcher) {
  if (max.isruntime) return "~:/Documents/Moire Data/";
  var q = patcher && patcher.filepath;
  if (q) return q.replace(/\/[^\/]*$/, "") + "/";
  var f = new File("moire.kits.json"), dir = "";
  if (f.isopen) { dir = f.foldername; f.close(); }
  return dir ? dir.replace(/\/$/, "") + "/" : "";
}
function moire_sample_key(path) {
  path = String(path);
  var at = path.indexOf("media/samples/");
  return at >= 0 ? path.slice(at) : path;
}
function moire_sample_path(path, patcher) {
  var key = moire_sample_key(path);
  return key.indexOf("media/samples/") == 0 ? moire_home(patcher) + key : path;
}
