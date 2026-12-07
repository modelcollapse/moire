// Moiré: builds a dated file name for a new recording and sends "open <path>" to sfrecord~.
autowatch = 1;
inlets = 1;
outlets = 1;
include("moire.paths.js");
var folder = moire_home(this.patcher) + "recordings/";
function two(n) { return (n < 10 ? "0" : "") + n; }
function bang() {
    var d = new Date();
    var name = "Moire " + d.getFullYear() + "-" + two(d.getMonth() + 1) + "-" + two(d.getDate()) +
               " " + two(d.getHours()) + two(d.getMinutes()) + two(d.getSeconds()) + ".wav";
    outlet(0, "open", folder + name);
    post("Moiré recording to " + folder + name + "\n");
}
