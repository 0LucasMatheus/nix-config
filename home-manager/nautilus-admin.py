import subprocess

from gi.repository import GObject, Nautilus


class AdminMenuProvider(GObject.GObject, Nautilus.MenuProvider):
    def _open_as_root(self, _menu, path):
        subprocess.Popen(["nautilus", f"admin://{path}"])

    def _make_item(self, name, path):
        item = Nautilus.MenuItem(
            name=f"AdminMenuProvider::{name}",
            label="Abrir como administrador",
            tip="Abre este local com o backend admin:// (via polkit)",
        )
        item.connect("activate", self._open_as_root, path)
        return item

    def get_file_items(self, files):
        if len(files) != 1 or files[0].get_uri_scheme() != "file":
            return []
        file = files[0]
        path = file.get_location().get_path()
        if not file.is_directory():
            path = "/".join(path.split("/")[:-1])
        return [self._make_item("File", path)]

    def get_background_items(self, folder):
        if folder.get_uri_scheme() != "file":
            return []
        path = folder.get_location().get_path()
        return [self._make_item("Background", path)]
